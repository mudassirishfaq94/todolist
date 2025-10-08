#!/bin/bash

# Hostinger VPS Deployment Script
# Run this script on your Hostinger VPS

echo "🚀 Starting deployment..."

# Update system
echo "📦 Updating system packages..."
sudo apt update && sudo apt upgrade -y

# Install Node.js
echo "📦 Installing Node.js..."
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Install PM2
echo "📦 Installing PM2..."
sudo npm install -g pm2

# Install Nginx
echo "📦 Installing Nginx..."
sudo apt install nginx -y

# Navigate to app directory
APP_DIR="/var/www/todolist"
echo "📂 Setting up application directory..."
sudo mkdir -p $APP_DIR
cd $APP_DIR

# Clone or update repository
if [ -d ".git" ]; then
    echo "🔄 Updating existing repository..."
    git pull
else
    echo "📥 Cloning repository..."
    # Replace with your repository URL
    git clone https://github.com/yourusername/todolist.git .
fi

# Install dependencies
echo "📦 Installing dependencies..."
npm install --production

# Create .env file if it doesn't exist
if [ ! -f ".env" ]; then
    echo "⚙️  Creating .env file..."
    cat > .env << EOL
MONGODB_URI=mongodb://localhost:27017/todolist
JWT_SECRET=$(openssl rand -base64 32)
PORT=5000
NODE_ENV=production
EOL
    echo "✅ .env file created. Please update MONGODB_URI if using MongoDB Atlas."
fi

# Stop existing PM2 process
echo "🛑 Stopping existing process..."
pm2 stop todolist 2>/dev/null || true
pm2 delete todolist 2>/dev/null || true

# Start application with PM2
echo "▶️  Starting application..."
pm2 start server.js --name todolist
pm2 save
pm2 startup

# Configure Nginx
echo "⚙️  Configuring Nginx..."
sudo tee /etc/nginx/sites-available/todolist > /dev/null << 'EOL'
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://localhost:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
EOL

# Enable Nginx site
sudo ln -sf /etc/nginx/sites-available/todolist /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t && sudo systemctl restart nginx

# Configure firewall
echo "🔒 Configuring firewall..."
sudo ufw allow 'Nginx Full' 2>/dev/null || true
sudo ufw allow OpenSSH 2>/dev/null || true
sudo ufw --force enable 2>/dev/null || true

echo ""
echo "✅ Deployment complete!"
echo ""
echo "📝 Next steps:"
echo "1. Update .env file with your MongoDB connection string"
echo "2. Point your domain to this server's IP address"
echo "3. Run: sudo certbot --nginx -d yourdomain.com (for SSL)"
echo ""
echo "🔍 Useful commands:"
echo "  pm2 status          - Check application status"
echo "  pm2 logs todolist   - View application logs"
echo "  pm2 restart todolist - Restart application"
echo "  pm2 stop todolist   - Stop application"
echo ""
