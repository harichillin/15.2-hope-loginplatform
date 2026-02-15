# Authentication Platform

A complete authentication platform with user registration, login, and protected pages.

## Features

- ✅ User Registration with validation
- ✅ Secure Login with password hashing
- ✅ Protected Dashboard (requires authentication)
- ✅ Session Management
- ✅ Modern, responsive UI
- ✅ User data persistence (JSON file storage)

## Setup Instructions

1. **Install Dependencies**
   ```bash
   npm install
   ```

2. **Start the Server**
   ```bash
   npm start
   ```

3. **Access the Application**
   - Open your browser and navigate to: `http://localhost:3000`
   - You'll be redirected to the login page
   - Click "Register here" to create a new account
   - After registration or login, you'll be redirected to the protected dashboard

## Project Structure

```
proj/
├── server.js           # Express server with authentication logic
├── package.json        # Dependencies and scripts
├── users.json          # User data storage (created automatically)
├── public/
│   ├── login.html      # Login page
│   ├── register.html   # Registration page
│   ├── dashboard.html  # Protected dashboard
│   └── styles.css      # Styling
└── README.md           # This file
```

## Security Features

- Passwords are hashed using bcrypt
- Session-based authentication
- Protected routes require login
- Input validation on both client and server side

## API Endpoints

- `POST /api/register` - Register a new user
- `POST /api/login` - Login with username and password
- `POST /api/logout` - Logout current user
- `GET /api/user` - Get current user information (protected)

## Notes

- User data is stored in `users.json` file
- Sessions expire after 24 hours
- Minimum password length is 6 characters
- The server runs on port 3000 by default
