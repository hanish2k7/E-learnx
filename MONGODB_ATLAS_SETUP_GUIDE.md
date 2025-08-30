# MongoDB Atlas Setup Guide for E-LearnX Backend

## Step 1: Create MongoDB Atlas Account
1. Go to [https://www.mongodb.com/atlas](https://www.mongodb.com/atlas)
2. Click "Try Free" and create an account
3. Verify your email address

## Step 2: Create a Cluster
1. After logging in, click "Create a Cluster"
2. Choose the FREE tier (M0)
3. Select your preferred cloud provider and region (choose one close to you)
4. Click "Create Cluster" (this may take a few minutes)

## Step 3: Set Up Database Access
1. Go to "Database Access" in the left sidebar
2. Click "Add New Database User"
3. Choose "Password" authentication
4. Enter a username and password (save these securely)
5. Set Database User Privileges to "Read and write to any database"
6. Click "Add User"

## Step 4: Set Up Network Access
1. Go to "Network Access" in the left sidebar
2. Click "Add IP Address"
3. Click "Allow Access from Anywhere" (0.0.0.0/0) for development
4. Click "Confirm"

## Step 5: Get Connection String
1. Go back to "Clusters" and click "Connect" on your cluster
2. Choose "Connect your application"
3. Select "Node.js" as the driver
4. Copy the connection string

## Step 6: Update Environment Variable
Replace the connection string with your actual credentials:

```bash
# Format:
MONGODB_URI=mongodb+srv://<username>:<password>@cluster0.xxxxx.mongodb.net/e-learning-db?retryWrites=true&w=majority

# Example:
MONGODB_URI=mongodb+srv://john:password123@cluster0.abc123.mongodb.net/e-learning-db?retryWrites=true&w=majority
```

## Step 7: Test the Connection
1. Restart your backend server
2. The server should now connect to MongoDB Atlas successfully

## Troubleshooting
- Make sure your IP address is allowed in Network Access
- Verify your username and password are correct
- Check that the cluster is fully deployed (green status)
