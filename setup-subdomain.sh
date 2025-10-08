#!/bin/bash

# Subdomain Setup Script for Hostinger VPS
# Usage: ./setup-subdomain.sh todo.yourdomain.com

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if subdomain is provided
if [ -z "$1" ]; then
    echo -e "${RED}Error: Please provide subdomain${NC}"
    echo "Usage: ./setup-subdomain.sh todo.yourdomain.com"
    exit 1
fi

SUBDOMAIN=$1
APP_DIR="/var/www/todolist"
APP_PORT=5000

echo -e "${GREEN}🚀 Setting up subdomain: $SUBDOMAIN${NC}"
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo -e "${YELLOW}⚠️  This script should be run as root or with sudo${NC}"
    exit 1
fi

# Create app directory
echo -e "${YELLOW}📂 Creating application directory...${NC}"
mkdir -p $APP_DIR
cd $APP_DIR

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo -e "${YELLOW}📦 Installing dependencies...${NC}"
    npm install --production
fi

# Check if .env exists
if [ ! -f ".env" ]; then
    echo -e "${YELLOW}⚙️  Creating .env file...${NC}"
    cat > .env << EOL
MONGODB_URI=mongodb://localhost:27017/todolist
JWT_SECRET=$(openssl rand -base64 32)
PORT=$APP_PORT
NODE_ENV=production
EOL
    echo -e "${GREEN}✅ .env created. Please update MONGODB_URI!${NC}"
fi

# Setup PM2
echo -e "${YELLOW}▶️  Setting up PM2...${NC}"
pm2 stop todolist 2>/dev/null || true
pm2 delete todolist 2>/dev/null || true
pm2 start server.js --name todolist
pm2 save

# Create Nginx configuration
echo -e "${YELLOW}⚙️  Creating Nginx configuration...${NC}"
cat > /etc/nginx/sites-available/$SUBDOMAIN << EOL
server {
    listen 80;
    listen [::]:80;
    server_name $SUBDOMAIN;

    location / {
        proxy_pass http://localhost:$APP_PORT;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
        proxy_cache_bypass \$http_upgrade;
    }

    access_log /var/log/nginx/$SUBDOMAIN.access.log;
    error_log /var/log/nginx/$SUBDOMAIN.error.log;
}
EOL

# Enable site
echo -e "${YELLOW}🔗 Enabling Nginx site...${NC}"
ln -sf /etc/nginx/sites-available/$SUBDOMAIN /etc/nginx/sites-enabled/

# Test Nginx configuration
echo -e "${YELLOW}🧪 Testing Nginx configuration...${NC}"
nginx -t

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Nginx configuration is valid${NC}"
    systemctl restart nginx
    echo -e "${GREEN}✅ Nginx restarted${NC}"
else
    echo -e "${RED}❌ Nginx configuration error${NC}"
    exit 1
fi

# Configure firewall
echo -e "${YELLOW}🔒 Configuring firewall...${NC}"
ufw allow 'Nginx Full' 2>/dev/null || true

echo ""
echo -e "${GREEN}✅ Setup complete!${NC}"
echo ""
echo -e "${YELLOW}📝 Next steps:${NC}"
echo "1. Update .env file: nano $APP_DIR/.env"
echo "2. Make sure DNS A record points to this server"
echo "3. Wait 5-15 minutes for DNS propagation"
echo "4. Test: http://$SUBDOMAIN"
echo "5. Setup SSL: sudo certbot --nginx -d $SUBDOMAIN"
echo ""
echo -e "${YELLOW}🔍 Useful commands:${NC}"
echo "  pm2 status              - Check app status"
echo "  pm2 logs todolist       - View logs"
echo "  pm2 restart todolist    - Restart app"
echo "  systemctl status nginx  - Check Nginx"
echo ""
echo -e "${GREEN}🎉 Your app should be accessible at: http://$SUBDOMAIN${NC}"
echo ""
