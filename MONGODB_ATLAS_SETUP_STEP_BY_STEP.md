# MongoDB Atlas Setup - Step by Step Guide

## Step 1: Create MongoDB Atlas Account

1. **Open your web browser** and go to: https://www.mongodb.com/atlas
2. **Click the "Try Free" button** in the top right corner
3. **Fill out the registration form**:
   - Enter your email address
   - Create a password
   - Fill in your first and last name
   - Click "Create Account"

4. **Verify your email**:
   - Check your email inbox for a verification email from MongoDB
   - Click the verification link

## Step 2: Create Your First Cluster

1. **After logging in**, you'll see the Atlas dashboard
2. **Click "Create a Cluster"** button
3. **Choose the FREE tier**:
   - Select "M0" (Free Tier)
   - This gives you 512MB storage - perfect for development

4. **Select Cloud Provider & Region**:
   - Choose any cloud provider (AWS, Google Cloud, or Azure)
   - Select a region close to your location for better performance
   - Click "Create Cluster"

5. **Wait for cluster creation** (takes 5-10 minutes)
   - You'll see a spinning icon while it's being created
   - When ready, it will show a green "Status"

## Step 3: Set Up Database User

1. **Go to "Database Access"** in the left sidebar
2. **Click "Add New Database User"**
3. **Configure user details**:
   - Authentication Method: "Password"
   - Username: `e-learning-user` (or any name you prefer)
   - Password: Create a strong password (save this securely!)
   - Database User Privileges: "Read and write to any database"
   - Click "Add User"

## Step 4: Configure Network Access

1. **Go to "Network Access"** in the left sidebar
2. **Click "Add IP Address"**
3. **Allow access from anywhere** (for development):
   - Click "Allow Access from Anywhere"
   - This sets the IP address to 0.0.0.0/0
   - Click "Confirm"

## Step 5: Get Your Connection String

1. **Go back to "Clusters"** and click "Connect" on your cluster
2. **Choose "Connect your application"**
3. **Select "Node.js"** as the driver
4. **Select version** (choose the latest, probably 5.0 or later)
5. **Copy the connection string** - it will look like:
   ```
   mongodb+srv://e-learning-user:yourpassword@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
   ```

## Step 6: Update Your Backend Configuration

1. **Edit the connection string** you copied:
   - Add your database name at the end: `/e-learning-db`
   - Final format should be:
   ```
   mongodb+srv://e-learning-user:yourpassword@cluster0.xxxxx.mongodb.net/e-learning-db?retryWrites=true&w=majority
   ```

2. **Set the environment variable**:
   - Open your terminal/command prompt
   - Run this command (replace with your actual connection string):
   ```bash
   set MONGODB_URI=mongodb+srv://e-learning-user:yourpassword@cluster0.xxxxx.mongodb.net/e-learning-db?retryWrites=true&w=majority
   ```

## Step 7: Test Your Connection

1. **Start your backend server**:
   ```bash
   node backend/server.js
   ```

2. **You should see success messages**:
   - "Server running on port 5000"
   - "MongoDB Connected: [your cluster name]"

## Troubleshooting Tips

- **If connection fails**: Double-check your username and password
- **Make sure your cluster is fully deployed** (green status)
- **Wait a few minutes** after creating the cluster before connecting
- **Check that your IP is allowed** in Network Access

## Security Note for Production

For production deployment, you should:
1. Use specific IP addresses instead of 0.0.0.0/0
2. Use environment variables securely (not hardcoded)
3. Consider using MongoDB Atlas VPC peering for better security

Your backend is now ready to use with MongoDB Atlas!
