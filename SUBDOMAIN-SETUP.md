# 🌐 Subdomain Deployment on Hostinger

Deploy your Todo List app to a subdomain like `todo.yourdomain.com`

---

## 📋 **Quick Setup Steps**

### **Step 1: Create Subdomain in Hostinger**

1. Log into **Hostinger Control Panel** (hPanel)
2. Go to **Domains** → **Subdomains**
3. Click **Create Subdomain**
4. Enter subdomain name: `todo` (will create `todo.yourdomain.com`)
5. Set document root: `/var/www/todolist` or `/home/username/public_html/todo`
6. Click **Create**

---

### **Step 2: Point Subdomain to VPS (If Using VPS)**

In Hostinger DNS settings:

1. Go to **Domains** → **DNS Zone Editor**
2. Add **A Record**:
   - **Type**: A
   - **Name**: `todo`
   - **Points to**: Your VPS IP address
   - **TTL**: 14400

Wait 5-15 minutes for DNS propagation.

---

### **Step 3: Deploy Application on VPS**

**Connect to your VPS:**
```bash
ssh root@your-vps-ip
```

**Deploy the app:**
```bash
# Create directory
sudo mkdir -p /var/www/todolist
cd /var/www/todolist

# Clone repository
git clone https://github.com/yourusername/todolist.git .

# Install dependencies
npm install --production

# Create .env file
nano .env
```

**Add environment variables:**
```env
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/todolist
JWT_SECRET=your_super_secret_random_string
PORT=5000
NODE_ENV=production
```

**Start with PM2:**
```bash
pm2 start server.js --name todolist
pm2 save
pm2 startup
```

---

### **Step 4: Configure Nginx for Subdomain**

**Create Nginx configuration:**
```bash
sudo nano /etc/nginx/sites-available/todo.yourdomain.com
```

**Add this configuration:**
```nginx
server {
    listen 80;
    server_name todo.yourdomain.com;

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
```

**Enable the site:**
```bash
# Create symbolic link
sudo ln -s /etc/nginx/sites-available/todo.yourdomain.com /etc/nginx/sites-enabled/

# Test configuration
sudo nginx -t

# Restart Nginx
sudo systemctl restart nginx
```

---

### **Step 5: Setup SSL (HTTPS) for Subdomain**

```bash
# Install Certbot (if not already installed)
sudo apt install certbot python3-certbot-nginx -y

# Get SSL certificate for subdomain
sudo certbot --nginx -d todo.yourdomain.com

# Follow the prompts:
# - Enter your email
# - Agree to terms
# - Choose to redirect HTTP to HTTPS (recommended)
```

**Auto-renewal is configured automatically!**

---

### **Step 6: Verify Deployment**

1. Open browser and go to: `https://todo.yourdomain.com`
2. You should see your Todo List login page
3. Register an account and test functionality

---

## 🔧 **Useful Commands**

### **Check Application Status**
```bash
pm2 status
pm2 logs todolist
```

### **Restart Application**
```bash
pm2 restart todolist
```

### **Update Application**
```bash
cd /var/www/todolist
git pull
npm install --production
pm2 restart todolist
```

### **Check Nginx Status**
```bash
sudo systemctl status nginx
sudo nginx -t
```

### **View Nginx Logs**
```bash
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
```

---

## 🎯 **Multiple Subdomains (Optional)**

Want to run multiple apps? Here's how:

### **Example: todo.yourdomain.com and api.yourdomain.com**

**1. Run apps on different ports:**
```bash
# Todo app on port 5000
pm2 start server.js --name todolist -- --port 5000

# Another app on port 5001
pm2 start another-app.js --name another-app -- --port 5001
```

**2. Create separate Nginx configs:**
```bash
# For todo.yourdomain.com
sudo nano /etc/nginx/sites-available/todo.yourdomain.com

# For api.yourdomain.com
sudo nano /etc/nginx/sites-available/api.yourdomain.com
```

**3. Each config points to different port:**
```nginx
# todo.yourdomain.com → localhost:5000
# api.yourdomain.com → localhost:5001
```

---

## 🐛 **Troubleshooting**

### **Subdomain not loading?**
- Check DNS propagation: https://dnschecker.org
- Verify A record points to correct IP
- Check Nginx configuration: `sudo nginx -t`
- Check firewall: `sudo ufw status`

### **502 Bad Gateway?**
- Check if app is running: `pm2 status`
- Check app logs: `pm2 logs todolist`
- Verify port in Nginx config matches app port

### **SSL certificate issues?**
- Make sure DNS is propagated first
- Run: `sudo certbot renew --dry-run`
- Check: `sudo certbot certificates`

### **Can't connect to MongoDB?**
- If using Atlas: Check IP whitelist (allow 0.0.0.0/0 for testing)
- If local: `sudo systemctl status mongod`
- Check connection string in .env

---

## 📱 **Quick Reference**

| What | Where |
|------|-------|
| **Your App URL** | https://todo.yourdomain.com |
| **App Directory** | /var/www/todolist |
| **Nginx Config** | /etc/nginx/sites-available/todo.yourdomain.com |
| **Environment File** | /var/www/todolist/.env |
| **PM2 Logs** | `pm2 logs todolist` |
| **Nginx Logs** | /var/log/nginx/ |

---

## ✅ **Final Checklist**

- [ ] Subdomain created in Hostinger
- [ ] DNS A record pointing to VPS IP
- [ ] Application deployed to /var/www/todolist
- [ ] .env file configured with MongoDB URI
- [ ] PM2 running the application
- [ ] Nginx configured for subdomain
- [ ] SSL certificate installed
- [ ] Firewall allows HTTP/HTTPS
- [ ] Application accessible at https://todo.yourdomain.com

---

**🎉 Your Todo List is now live on your subdomain!**
