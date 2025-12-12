<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%@ page import="com.unimanage.dao.CourseRegistrationDAO" %>
<%@ page import="com.unimanage.dao.GradeDAO" %>
<%@ page import="com.unimanage.model.CourseRegistration" %>
<%@ page import="com.unimanage.model.Grade" %>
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

    GradeDAO gradeDAO = new GradeDAO();
    List<Grade> grades = gradeDAO.findByStudentReg(studentReg);
    Map<String, Grade> gradeMap = new HashMap<>();
    
    double totalPoints = 0;
    double totalCredits = 0;

    for (Grade g : grades) {
        gradeMap.put(g.getCourseCode(), g);
    }

    // Calculate CGPA based on registrations that have grades
    for (CourseRegistration reg : registrations) {
        if (gradeMap.containsKey(reg.getCourseCode())) {
            Grade g = gradeMap.get(reg.getCourseCode());
            double points = 0.0;
            String letter = g.getGrade();
            
            if ("A+".equals(letter)) points = 4.00;
            else if ("A".equals(letter)) points = 3.75;
            else if ("A-".equals(letter)) points = 3.50;
            else if ("B+".equals(letter)) points = 3.25;
            else if ("B".equals(letter)) points = 3.00;
            else if ("B-".equals(letter)) points = 2.75;
            else if ("C+".equals(letter)) points = 2.50;
            else if ("C".equals(letter)) points = 2.25;
            else if ("D".equals(letter)) points = 2.00;
            else points = 0.00;

            totalPoints += points * reg.getCourseCredit();
            totalCredits += reg.getCourseCredit();
        }
    }

    double cgpa = totalCredits > 0 ? totalPoints / totalCredits : 0.0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Grades - UniManage Pro</title>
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
            <h2 class="text-3xl font-bold text-white mb-2">My Grades</h2>
            <p class="text-gray-400">View your academic performance</p>
        </div>

        <!-- Summary Cards -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
            <div class="bg-gradient-to-br from-green-600 to-green-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Current CGPA</div>
                <div class="text-3xl font-bold mt-2"><%= String.format("%.2f", cgpa) %></div>
            </div>
            <div class="bg-gradient-to-br from-blue-600 to-blue-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Total Courses</div>
                <div class="text-3xl font-bold mt-2"><%= registrations.size() %></div>
            </div>
            <div class="bg-gradient-to-br from-purple-600 to-purple-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Semester</div>
                <div class="text-3xl font-bold mt-2">Current</div>
            </div>
        </div>

        <!-- Grades Table -->
        <div class="bg-gray-800 rounded-xl border border-gray-700 p-6">
            <h3 class="text-xl font-bold text-white mb-4">Course Grades</h3>
            <div class="overflow-x-auto">
                <table class="min-w-full">
                    <thead>
                        <tr class="border-b border-gray-700">
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Course Code</th>
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Course Name</th>
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Credits</th>
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Semester</th>
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Grade</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        if (registrations.isEmpty()) { 
                        %>
                            <tr>
                                <td colspan="5" class="text-center py-8 text-gray-400">
                                    No grade records found
                                </td>
                            </tr>
                        <% 
                        } else {
                            for (CourseRegistration reg : registrations) { 
                                Grade g = gradeMap.get(reg.getCourseCode());
                                String gradeDisplay = (g != null) ? g.getGrade() : "In Progress";
                                String gradeClass = (g != null) ? "bg-green-600" : "bg-yellow-600";
                        %>
                            <tr class="border-b border-gray-700 hover:bg-gray-700">
                                <td class="py-3 px-4 text-white"><%= reg.getCourseCode() %></td>
                                <td class="py-3 px-4 text-white"><%= reg.getCourseTitle() %></td>
                                <td class="py-3 px-4 text-white"><%= reg.getCourseCredit() %></td>
                                <td class="py-3 px-4 text-white"><%= reg.getSemester() %></td>
                                <td class="py-3 px-4">
                                    <span class="px-3 py-1 <%= gradeClass %> text-white text-xs rounded-full">
                                        <%= gradeDisplay %>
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
