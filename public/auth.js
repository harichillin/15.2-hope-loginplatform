// Authentication System - Client Side Only
// Uses LocalStorage for user data storage

// Password hashing using Web Crypto API
async function hashPassword(password) {
    const encoder = new TextEncoder();
    const data = encoder.encode(password);
    const hash = await crypto.subtle.digest('SHA-256', data);
    return Array.from(new Uint8Array(hash))
        .map(b => b.toString(16).padStart(2, '0'))
        .join('');
}

// Get users from LocalStorage
function getUsers() {
    const usersJson = localStorage.getItem('users');
    return usersJson ? JSON.parse(usersJson) : [];
}

// Save users to LocalStorage
function saveUsers(users) {
    localStorage.setItem('users', JSON.stringify(users));
}

// Check if user is logged in
function isLoggedIn() {
    return localStorage.getItem('currentUser') !== null;
}

// Get current user
function getCurrentUser() {
    const userJson = localStorage.getItem('currentUser');
    return userJson ? JSON.parse(userJson) : null;
}

// Login function
async function login(username, password) {
    const users = getUsers();
    const hashedPassword = await hashPassword(password);
    
    const user = users.find(u => u.username === username && u.password === hashedPassword);
    
    if (user) {
        // Store current user (without password)
        const userSession = {
            id: user.id,
            username: user.username,
            email: user.email,
            createdAt: user.createdAt
        };
        localStorage.setItem('currentUser', JSON.stringify(userSession));
        return { success: true, user: userSession };
    } else {
        return { success: false, message: 'Invalid username or password' };
    }
}

// Register function
async function register(username, email, password) {
    // Validation
    if (!username || !email || !password) {
        return { success: false, message: 'All fields are required' };
    }
    
    if (password.length < 6) {
        return { success: false, message: 'Password must be at least 6 characters' };
    }
    
    // Email validation
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(email)) {
        return { success: false, message: 'Invalid email format' };
    }
    
    const users = getUsers();
    
    // Check if user already exists
    if (users.find(u => u.username === username)) {
        return { success: false, message: 'Username already exists' };
    }
    
    if (users.find(u => u.email === email)) {
        return { success: false, message: 'Email already registered' };
    }
    
    // Hash password
    const hashedPassword = await hashPassword(password);
    
    // Create new user
    const newUser = {
        id: Date.now().toString(),
        username,
        email,
        password: hashedPassword,
        createdAt: new Date().toISOString()
    };
    
    users.push(newUser);
    saveUsers(users);
    
    // Auto-login after registration
    const userSession = {
        id: newUser.id,
        username: newUser.username,
        email: newUser.email,
        createdAt: newUser.createdAt
    };
    localStorage.setItem('currentUser', JSON.stringify(userSession));
    
    return { success: true, user: userSession };
}

// Logout function
function logout() {
    localStorage.removeItem('currentUser');
    return { success: true };
}

// Protect page - redirect to login if not authenticated
function requireAuth() {
    if (!isLoggedIn()) {
        window.location.href = 'login.html';
        return false;
    }
    return true;
}
