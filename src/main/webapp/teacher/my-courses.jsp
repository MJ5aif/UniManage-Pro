<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%@ page import="com.unimanage.dao.CourseAssignmentDAO" %>
<%@ page import="com.unimanage.dao.CourseRegistrationDAO" %>
<%@ page import="com.unimanage.model.CourseAssignment" %>
<%@ page import="java.util.List" %>
<%
    String teacherReg = SessionUtil.getUserId(request);
    String userName = SessionUtil.getUserName(request);
    if (teacherReg == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
    
    CourseAssignmentDAO assignmentDAO = new CourseAssignmentDAO();
    CourseRegistrationDAO registrationDAO = new CourseRegistrationDAO();
    List<CourseAssignment> assignments = assignmentDAO.findByTeacherReg(teacherReg);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Courses - UniManage Pro</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-900 min-h-screen">
    <!-- Navigation -->
    <nav class="bg-gray-800 border-b border-gray-700">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between h-16">
                <div class="flex items-center space-x-4">
                    <h1 class="text-2xl font-bold text-white">UniManage Pro</h1>
                    <a href="dashboard.jsp" class="text-gray-300 hover:text-white">Dashboard</a>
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
        <div class="mb-8">
            <h2 class="text-3xl font-bold text-white mb-2">My Courses</h2>
            <p class="text-gray-400">Courses assigned to you</p>
        </div>

        <!-- Courses Grid -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <% 
            if (assignments.isEmpty()) { 
            %>
                <div class="col-span-full text-center py-12">
                    <p class="text-gray-400 text-lg">No courses assigned yet</p>
                </div>
            <% 
            } else {
                for (CourseAssignment assignment : assignments) {
                    int studentCount = registrationDAO.countByCourseCode(assignment.getCourseCode());
            %>
                <div class="bg-gray-800 rounded-xl border border-gray-700 p-6 hover:border-blue-500 transition">
                    <div class="flex items-start justify-between mb-4">
                        <div>
                            <h3 class="text-xl font-bold text-white mb-1"><%= assignment.getCourseCode() %></h3>
                            <span class="inline-block px-3 py-1 bg-blue-600 text-white text-xs rounded-full">
                                <%= assignment.getCourseCredit() %> Credits
                            </span>
                        </div>
                        <div class="text-2xl">📚</div>
                    </div>
                    <p class="text-gray-300 mb-4"><%= assignment.getCourseTitle() %></p>
                    <div class="flex items-center justify-between text-sm border-t border-gray-700 pt-4">
                        <span class="text-gray-400"><%= studentCount %> Students</span>
                        <div class="flex gap-2">
                            <a href="mark-attendance.jsp?courseCode=<%= assignment.getCourseCode() %>" 
                               class="text-green-400 hover:text-green-300">✓ Attendance</a>
                            <a href="submit-grades.jsp?courseCode=<%= assignment.getCourseCode() %>" 
                               class="text-purple-400 hover:text-purple-300">📊 Grades</a>
                        </div>
                    </div>
                </div>
            <% 
                }
            } 
            %>
        </div>
    </div>
</body>
</html>
