# 🔐 Admin Login Credentials

## Default Admin Account

Your SportsMatch Manager app now has a **default admin account** that will be automatically created when needed.

### **Admin Credentials:**
```
Email: admin@sportsmatch.com
Password: admin123456
```

## 🚀 How to Login as Admin

### **Method 1: Quick Admin Login (Recommended)**
1. Go to the Profile screen
2. Tap **"Login"** 
3. On the login screen, you'll see an **"Admin Credentials"** box
4. Click **"Quick Admin Login"** button
5. ✅ Automatically logs in as admin!

### **Method 2: Manual Login**
1. Go to login screen
2. Enter:
   - **Email**: `admin@sportsmatch.com`
   - **Password**: `admin123456`
3. Tap **"Sign In"**

## 🔧 Admin Features Access

Once logged in as admin, you can access:

- ✅ **Admin Dashboard** (from Profile screen)
- ✅ **Create Matches** 
- ✅ **Create Posts**
- ✅ **Manage Users**
- ✅ **View Analytics**
- ✅ **All admin-only features**

## 🛡️ Security Notes

### **Default Password Security:**
- The default password `admin123456` is for **development/demo purposes**
- In production, you should change this to a secure password
- Consider implementing proper admin user management

### **Changing Admin Password:**
1. Login as admin
2. Go to Firebase Console → Authentication
3. Find the admin user (`admin@sportsmatch.com`)
4. Reset password to something secure

### **Creating Additional Admins:**
1. Register a new user normally
2. Go to Firebase Console → Firestore
3. Find the user document in `users` collection  
4. Change the `role` field from `"user"` to `"admin"`

## 🔄 Auto-Setup Feature

The app automatically:
- ✅ Creates the admin account if it doesn't exist
- ✅ Sets proper admin role in Firestore
- ✅ Handles authentication errors gracefully
- ✅ Shows helpful login prompts

## 🎯 Testing Admin Features

1. **Login as admin** using the credentials above
2. **Go to Profile screen** → Should show "System Administrator"
3. **Access Admin Dashboard** → Should show admin panel
4. **Create content** → Should have full permissions
5. **Logout and browse as guest** → Should show limited features

## 🚨 Troubleshooting

**If admin login fails:**
1. Check your internet connection
2. Verify Firebase is properly configured
3. Check Firestore security rules allow admin creation
4. Try the "Quick Admin Login" button (it auto-creates the account)

**If admin features don't show:**
1. Make sure you're logged in with the admin account
2. Check the role in Firestore users collection
3. Refresh the app

Your admin system is now ready to use! 🎉