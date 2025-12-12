<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%@ page import="com.unimanage.dao.CourseRegistrationDAO" %>
<%@ page import="com.unimanage.dao.AttendanceDAO" %>
<%@ page import="com.unimanage.model.CourseRegistration" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%
    String studentReg = SessionUtil.getUserId(request);
    String userName = SessionUtil.getUserName(request);
    if (studentReg == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
    
    CourseRegistrationDAO courseRegDAO = new CourseRegistrationDAO();
    List<CourseRegistration> registrations = courseRegDAO.findByStudentReg(studentReg);

    AttendanceDAO attendanceDAO = new AttendanceDAO();
    Map<String, Map<String, Integer>> attendanceMap = new HashMap<>();
    
    int totalClassesHeld = 0;
    int totalClassesAttended = 0;

    for (CourseRegistration reg : registrations) {
        Map<String, Integer> stats = attendanceDAO.getAttendanceStats(studentReg, reg.getCourseCode());
        attendanceMap.put(reg.getCourseCode(), stats);
        
        if (stats.containsKey("total")) {
            totalClassesHeld += stats.get("total");
            totalClassesAttended += stats.get("present");
        }
    }

    double overallPercentage = totalClassesHeld > 0 ? (totalClassesAttended * 100.0) / totalClassesHeld : 0.0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Attendance - UniManage Pro</title>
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
                    <a href="dashboard.jsp" class="text-gray-300 hover:text-white">Dashboard</a>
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
        <div class="mb-8">
            <h2 class="text-3xl font-bold text-white mb-2">Attendance Records</h2>
            <p class="text-gray-400">Track your class attendance</p>
        </div>

        <!-- Overall Attendance -->
        <div class="bg-gradient-to-br from-orange-600 to-orange-800 rounded-xl p-8 text-white mb-8">
            <div class="flex items-center justify-between">
                <div>
                    <div class="text-sm opacity-80">Overall Attendance</div>
                    <div class="text-5xl font-bold mt-2"><%= String.format("%.1f", overallPercentage) %>%</div>
                </div>
                <div class="text-6xl">✓</div>
            </div>
        </div>

        <!-- Attendance by Course -->
        <div class="bg-gray-800 rounded-xl border border-gray-700 p-6">
            <h3 class="text-xl font-bold text-white mb-4">Course-wise Attendance</h3>
            <div class="overflow-x-auto">
                <table class="min-w-full">
                    <thead>
                        <tr class="border-b border-gray-700">
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Course Code</th>
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Course Name</th>
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Classes Held</th>
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Classes Attended</th>
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Percentage</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        if (registrations.isEmpty()) { 
                        %>
                            <tr>
                                <td colspan="5" class="text-center py-8 text-gray-400">
                                    No attendance records found
                                </td>
                            </tr>
                        <% 
                        } else {
                            for (CourseRegistration reg : registrations) { 
                                Map<String, Integer> stats = attendanceMap.get(reg.getCourseCode());
                                int held = (stats != null && stats.containsKey("total")) ? stats.get("total") : 0;
                                int attended = (stats != null && stats.containsKey("present")) ? stats.get("present") : 0;
                                double percentage = held > 0 ? (attended * 100.0) / held : 0.0;
                                String statusClass = percentage >= 75 ? "bg-green-600" : (percentage >= 60 ? "bg-yellow-600" : "bg-red-600");
                        %>
                            <tr class="border-b border-gray-700 hover:bg-gray-700">
                                <td class="py-3 px-4 text-white"><%= reg.getCourseCode() %></td>
                                <td class="py-3 px-4 text-white"><%= reg.getCourseTitle() %></td>
                                <td class="py-3 px-4 text-white"><%= held %></td>
                                <td class="py-3 px-4 text-white"><%= attended %></td>
                                <td class="py-3 px-4">
                                    <span class="px-3 py-1 <%= statusClass %> text-white text-xs rounded-full">
                                        <%= String.format("%.1f%%", percentage) %>
                                    </span>
                                </td>
                            </tr>
                        <% 
                            }
                        } 
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
