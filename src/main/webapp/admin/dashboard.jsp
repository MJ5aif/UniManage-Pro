<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%
    String adminReg = SessionUtil.getUserId(request);
    String userName = SessionUtil.getUserName(request);
    if (adminReg == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - UniManage Pro</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-900 min-h-screen">
    <!-- Navigation -->
    <nav class="bg-gray-800 border-b border-gray-700">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between h-16">
                <div class="flex items-center">
                    <h1 class="text-2xl font-bold text-white">UniManage Pro</h1>
                </div>
                <div class="flex items-center space-x-4">
                    <span class="text-gray-300">Welcome, <%= userName %></span>
                    <a href="<%= request.getContextPath() %>/logout" 
                       class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg transition">
                        Logout
                    </a>
                </div>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <!-- Dashboard Header -->
        <div class="mb-8">
            <h2 class="text-3xl font-bold text-white mb-2">Admin Dashboard</h2>
            <p class="text-gray-400">System administration and management</p>
        </div>

        <!-- Stats Cards -->
        <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8">
            <div class="bg-gradient-to-br from-blue-600 to-blue-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Total Students</div>
                <div class="text-3xl font-bold mt-2">850</div>
            </div>
            <div class="bg-gradient-to-br from-green-600 to-green-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Total Teachers</div>
                <div class="text-3xl font-bold mt-2">45</div>
            </div>
            <div class="bg-gradient-to-br from-purple-600 to-purple-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Total Courses</div>
                <div class="text-3xl font-bold mt-2">120</div>
            </div>
            <div class="bg-gradient-to-br from-orange-600 to-orange-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Active Enrollments</div>
                <div class="text-3xl font-bold mt-2">3,200</div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8">
            <a href="students.jsp" class="bg-gray-800 hover:bg-gray-700 rounded-xl p-6 transition border border-gray-700">
                <div class="text-blue-400 text-2xl mb-2">👥</div>
                <h3 class="text-white font-semibold text-lg mb-1">Manage Students</h3>
                <p class="text-gray-400 text-sm">Add, edit, or remove students</p>
            </a>
            <a href="teachers.jsp" class="bg-gray-800 hover:bg-gray-700 rounded-xl p-6 transition border border-gray-700">
                <div class="text-green-400 text-2xl mb-2">👨‍🏫</div>
                <h3 class="text-white font-semibold text-lg mb-1">Manage Teachers</h3>
                <p class="text-gray-400 text-sm">Add, edit, or remove teachers</p>
            </a>
            <a href="courses.jsp" class="bg-gray-800 hover:bg-gray-700 rounded-xl p-6 transition border border-gray-700">
                <div class="text-purple-400 text-2xl mb-2">📚</div>
                <h3 class="text-white font-semibold text-lg mb-1">Manage Courses</h3>
                <p class="text-gray-400 text-sm">Add, edit, or remove courses</p>
            </a>
            <a href="assign.jsp" class="bg-gray-800 hover:bg-gray-700 rounded-xl p-6 transition border border-gray-700">
                <div class="text-orange-400 text-2xl mb-2">🔗</div>
                <h3 class="text-white font-semibold text-lg mb-1">Assign Courses</h3>
                <p class="text-gray-400 text-sm">Assign teachers to courses</p>
            </a>
        </div>

        <!-- Recent Activity -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Recent Registrations -->
            <div class="bg-gray-800 rounded-xl border border-gray-700 p-6">
                <h3 class="text-xl font-bold text-white mb-4">Recent Student Registrations</h3>
                <div class="space-y-3">
                    <div class="flex justify-between items-center p-3 bg-gray-700 rounded-lg">
                        <div>
                            <div class="text-white font-semibold">Robin Dey Rudro</div>
                            <div class="text-gray-400 text-sm">2022331003</div>
                        </div>
                        <span class="text-green-400 text-sm">New</span>
                    </div>
                    <div class="flex justify-between items-center p-3 bg-gray-700 rounded-lg">
                        <div>
                            <div class="text-white font-semibold">Mehedi Hasan Emon</div>
                            <div class="text-gray-400 text-sm">2022331004</div>
                        </div>
                        <span class="text-green-400 text-sm">New</span>
                    </div>
                </div>
            </div>

            <!-- System Overview -->
            <div class="bg-gray-800 rounded-xl border border-gray-700 p-6">
                <h3 class="text-xl font-bold text-white mb-4">System Overview</h3>
                <div class="space-y-3">
                    <div class="flex justify-between items-center p-3 bg-gray-700 rounded-lg">
                        <span class="text-white">Database Status</span>
                        <span class="px-3 py-1 bg-green-600 text-white text-xs rounded-full">Active</span>
                    </div>
                    <div class="flex justify-between items-center p-3 bg-gray-700 rounded-lg">
                        <span class="text-white">Server Status</span>
                        <span class="px-3 py-1 bg-green-600 text-white text-xs rounded-full">Running</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
