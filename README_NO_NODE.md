# Authentication Platform - No Node.js Required!

This version works completely in your browser - **no server or Node.js needed!**

## 🚀 How to Use

### Option 1: Open Directly in Browser
1. Simply open `public/login.html` in your web browser
2. That's it! No installation needed.

### Option 2: Use a Simple HTTP Server (Recommended)
If you want to test it properly, you can use Python's built-in server:

**Windows:**
```powershell
cd public
python -m http.server 8000
```
Then open: http://localhost:8000/login.html

**Or use any other simple HTTP server**

## ✨ Features

- ✅ **User Registration** - Create new accounts
- ✅ **Login System** - Secure authentication
- ✅ **Protected Dashboard** - Only accessible after login
- ✅ **Password Hashing** - Passwords are hashed using SHA-256
- ✅ **LocalStorage** - User data stored in browser
- ✅ **No Backend Required** - Everything runs client-side

## 📁 File Structure

```
proj/
├── public/
│   ├── login.html      # Login page
│   ├── register.html   # Registration page
│   ├── dashboard.html  # Protected dashboard
│   ├── auth.js         # Authentication logic
│   └── styles.css      # Styling
├── index.html          # Entry point (redirects)
└── README_NO_NODE.md   # This file
```

## 🔐 How It Works

- User data is stored in browser's **LocalStorage**
- Passwords are hashed using **Web Crypto API** (SHA-256)
- Authentication is handled entirely in JavaScript
- No server communication needed

## ⚠️ Important Notes

- Data is stored locally in your browser
- Clearing browser data will delete all users
- This is a client-side only solution - suitable for learning/demos
- For production use, consider a server-side solution

## 🎯 Quick Start

1. Open `public/login.html` in your browser
2. Click "Register here" to create an account
3. Fill in your details and register
4. You'll be automatically logged in and redirected to the dashboard
5. Logout and login again to test the full flow

Enjoy! 🎉
