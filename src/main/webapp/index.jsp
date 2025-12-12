<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniManage Pro - Login</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-br from-blue-900 via-purple-900 to-pink-900 min-h-screen flex items-center justify-center">
    <div class="container mx-auto px-4">
        <!-- Header -->
        <div class="text-center mb-8">
            <h1 class="text-5xl font-bold text-white mb-2">UniManage Pro</h1>
            <p class="text-xl text-gray-300">Advanced University Management System</p>
        </div>

        <!-- Login Card -->
        <div class="max-w-md mx-auto bg-white/10 backdrop-blur-md rounded-2xl shadow-2xl p-8 border border-white/20">
            <h2 class="text-3xl font-bold text-white mb-6 text-center">Welcome Back</h2>
            
            <!-- Error Message -->
            <% if (request.getAttribute("error") != null) { %>
                <div class="bg-red-500/20 border border-red-500 text-red-100 px-4 py-3 rounded-lg mb-4">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <% if (request.getParameter("logout") != null) { %>
                <div class="bg-green-500/20 border border-green-500 text-green-100 px-4 py-3 rounded-lg mb-4">
                    Logged out successfully
                </div>
            <% } %>

            <!-- Login Form -->
            <form method="POST" action="login" class="space-y-4">
                <!-- User Type Selection -->
                <div>
                    <label class="block text-white font-semibold mb-2">Login As</label>
                    <select name="userType" required
                            class="w-full px-4 py-3 bg-white/20 border border-white/30 rounded-lg text-white focus:outline-none focus:ring-2 focus:ring-blue-400">
                        <option value="student" <%= "student".equals(request.getAttribute("userType")) ? "selected" : "" %>>Student</option>
                        <option value="teacher" <%= "teacher".equals(request.getAttribute("userType")) ? "selected" : "" %>>Teacher</option>
                        <option value="admin" <%= "admin".equals(request.getAttribute("userType")) ? "selected" : "" %>>Admin</option>
                    </select>
                </div>

                <!-- Username -->
                <div>
                    <label class="block text-white font-semibold mb-2">Username / ID</label>
                    <input type="text" name="username" required
                           placeholder="Enter your ID or username"
                           class="w-full px-4 py-3 bg-white/20 border border-white/30 rounded-lg text-white placeholder-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-400">
                </div>

                <!-- Password -->
                <div>
                    <label class="block text-white font-semibold mb-2">Password</label>
                    <input type="password" name="password" required
                           placeholder="Enter your password"
                           class="w-full px-4 py-3 bg-white/20 border border-white/30 rounded-lg text-white placeholder-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-400">
                </div>

                <!-- Submit Button -->
                <button type="submit"
                        class="w-full bg-gradient-to-r from-blue-500 to-purple-600 hover:from-blue-600 hover:to-purple-700 text-white font-bold py-3 rounded-lg transition duration-300 transform hover:scale-105">
                    Login
                </button>
            </form>


        </div>

        <!-- Footer -->
        <div class="text-center mt-8">
            <p class="text-gray-300 text-sm">© 2024 UniManage Pro. All rights reserved.</p>
        </div>
    </div>
</body>
</html>
