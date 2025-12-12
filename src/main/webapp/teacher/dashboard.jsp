<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%
    String teacherReg = SessionUtil.getUserId(request);
    String userName = SessionUtil.getUserName(request);
    if (teacherReg == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Teacher Dashboard - UniManage Pro</title>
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
            <h2 class="text-3xl font-bold text-white mb-2">Teacher Dashboard</h2>
            <p class="text-gray-400">Manage courses, grades, and attendance</p>
        </div>

        <!-- Stats Cards -->
        <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8">
            <div class="bg-gradient-to-br from-blue-600 to-blue-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Assigned Courses</div>
                <div class="text-3xl font-bold mt-2">5</div>
            </div>
            <div class="bg-gradient-to-br from-green-600 to-green-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Total Students</div>
                <div class="text-3xl font-bold mt-2">120</div>
            </div>
            <div class="bg-gradient-to-br from-purple-600 to-purple-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Pending Grades</div>
                <div class="text-3xl font-bold mt-2">15</div>
            </div>
            <div class="bg-gradient-to-br from-orange-600 to-orange-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Announcements</div>
                <div class="text-3xl font-bold mt-2">3</div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
            <a href="my-courses.jsp" class="bg-gray-800 hover:bg-gray-700 rounded-xl p-6 transition border border-gray-700">
                <div class="text-blue-400 text-2xl mb-2">📚</div>
                <h3 class="text-white font-semibold text-lg mb-1">My Courses</h3>
                <p class="text-gray-400 text-sm">View assigned courses</p>
            </a>
            <a href="mark-attendance.jsp" class="bg-gray-800 hover:bg-gray-700 rounded-xl p-6 transition border border-gray-700">
                <div class="text-green-400 text-2xl mb-2">✓</div>
                <h3 class="text-white font-semibold text-lg mb-1">Mark Attendance</h3>
                <p class="text-gray-400 text-sm">Record student attendance</p>
            </a>
            <a href="submit-grades.jsp" class="bg-gray-800 hover:bg-gray-700 rounded-xl p-6 transition border border-gray-700">
                <div class="text-purple-400 text-2xl mb-2">📊</div>
                <h3 class="text-white font-semibold text-lg mb-1">Submit Grades</h3>
                <p class="text-gray-400 text-sm">Enter student grades</p>
            </a>
        </div>

        <!-- Recent Activity -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Assigned Courses -->
            <div class="bg-gray-800 rounded-xl border border-gray-700 p-6">
                <h3 class="text-xl font-bold text-white mb-4">Assigned Courses</h3>
                <div class="space-y-3">
                    <div class="flex justify-between items-center p-3 bg-gray-700 rounded-lg">
                        <div>
                            <div class="text-white font-semibold">CSE601 - Computer Graphics</div>
                            <div class="text-gray-400 text-sm">30 students enrolled</div>
                        </div>
                    </div>
                    <div class="flex justify-between items-center p-3 bg-gray-700 rounded-lg">
                        <div>
                            <div class="text-white font-semibold">CSE502 - Machine Learning</div>
                            <div class="text-gray-400 text-sm">25 students enrolled</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Recent Announcements -->
            <div class="bg-gray-800 rounded-xl border border-gray-700 p-6">
                <h3 class="text-xl font-bold text-white mb-4">Recent Announcements</h3>
                <div class="space-y-3">
                    <div class="p-3 bg-gray-700 rounded-lg">
                        <div class="text-white font-semibold">Midterm Schedule Released</div>
                        <div class="text-gray-400 text-sm">Posted 2 days ago</div>
                    </div>
                    <div class="p-3 bg-gray-700 rounded-lg">
                        <div class="text-white font-semibold">Project Submission Deadline</div>
                        <div class="text-gray-400 text-sm">Posted 5 days ago</div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
