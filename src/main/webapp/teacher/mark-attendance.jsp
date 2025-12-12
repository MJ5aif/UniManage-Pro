<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%@ page import="com.unimanage.dao.*" %>
<%@ page import="com.unimanage.model.*" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.LocalDate" %>
<%
    String teacherReg = SessionUtil.getUserId(request);
    String userName = SessionUtil.getUserName(request);
    if (teacherReg == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
    
    String selectedCourse = request.getParameter("courseCode");
    String message = request.getParameter("message");
    
    CourseAssignmentDAO assignmentDAO = new CourseAssignmentDAO();
    List<CourseAssignment> assignments = assignmentDAO.findByTeacherReg(teacherReg);
    
    CourseRegistrationDAO registrationDAO = new CourseRegistrationDAO();
    StudentDAO studentDAO = new StudentDAO();
    List<Student> students = null;
    Course course = null;
    
    if (selectedCourse != null && !selectedCourse.isEmpty()) {
        CourseDAO courseDAO = new CourseDAO();
        course = courseDAO.findByCode(selectedCourse);
        List<CourseRegistration> registrations = registrationDAO.findByCourseCode(selectedCourse);
        students = new java.util.ArrayList<>();
        for (CourseRegistration reg : registrations) {
            Student student = studentDAO.findByReg(reg.getStudentReg());
            if (student != null) students.add(student);
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mark Attendance - UniManage Pro</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-900 min-h-screen">
    <nav class="bg-gray-800 border-b border-gray-700">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between h-16">
                <div class="flex items-center space-x-4">
                    <h1 class="text-2xl font-bold text-white">UniManage Pro</h1>
                    <a href="dashboard.jsp" class="text-gray-300 hover:text-white">Dashboard</a>
                    <a href="my-courses.jsp" class="text-gray-300 hover:text-white">My Courses</a>
                </div>
                <div class="flex items-center space-x-4">
                    <span class="text-gray-300">Welcome, <%= userName %></span>
                    <a href="<%= request.getContextPath() %>/logout" 
                       class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg transition">Logout</a>
                </div>
            </div>
        </div>
    </nav>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div class="mb-8">
            <h2 class="text-3xl font-bold text-white mb-2">Mark Attendance</h2>
            <p class="text-gray-400">Record student attendance for your courses</p>
        </div>

        <% if (message != null) { %>
            <div class="bg-green-600 text-white px-6 py-4 rounded-lg mb-6"><%= message %></div>
        <% } %>

        <!-- Course Selection -->
        <div class="bg-gray-800 rounded-xl border border-gray-700 p-6 mb-6">
            <h3 class="text-xl font-bold text-white mb-4">Select Course</h3>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                <% for (CourseAssignment assignment : assignments) { %>
                    <a href="?courseCode=<%= assignment.getCourseCode() %>" 
                       class="p-4 rounded-lg border-2 transition <%= selectedCourse != null && selectedCourse.equals(assignment.getCourseCode()) ? "border-blue-500 bg-gray-700" : "border-gray-600 hover:border-gray-500" %>">
                        <div class="text-white font-semibold"><%= assignment.getCourseCode() %></div>
                        <div class="text-gray-400 text-sm"><%= assignment.getCourseTitle() %></div>
                    </a>
                <% } %>
            </div>
        </div>

        <% if (selectedCourse != null && students != null && !students.isEmpty()) { %>
            <!-- Attendance Form -->
            <div class="bg-gray-800 rounded-xl border border-gray-700 p-6">
                <div class="flex justify-between items-center mb-6">
                    <h3 class="text-xl font-bold text-white">Mark Attendance for <%= course.getTitle() %></h3>
                    <div class="text-gray-400">Date: <%= LocalDate.now() %></div>
                </div>
                
                <form method="post" action="<%= request.getContextPath() %>/teacher/markAttendance">
                    <input type="hidden" name="courseCode" value="<%= selectedCourse %>">
                    <input type="hidden" name="date" value="<%= LocalDate.now() %>">
                    
                    <table class="min-w-full">
                        <thead class="bg-gray-700">
                            <tr>
                                <th class="text-left py-3 px-4 text-gray-300">Student ID</th>
                                <th class="text-left py-3 px-4 text-gray-300">Name</th>
                                <th class="text-center py-3 px-4 text-gray-300">Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Student student : students) { %>
                                <tr class="border-t border-gray-700">
                                    <td class="py-3 px-4 text-white"><%= student.getReg() %></td>
                                    <td class="py-3 px-4 text-white"><%= student.getName() %></td>
                                    <td class="py-3 px-4 text-center">
                                        <input type="hidden" name="studentReg" value="<%= student.getReg() %>">
                                        <select name="status" class="bg-gray-700 text-white px-4 py-2 rounded-lg">
                                            <option value="present" selected>Present</option>
                                            <option value="absent">Absent</option>
                                            <option value="late">Late</option>
                                        </select>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                    
                    <div class="mt-6 flex justify-end">
                        <button type="submit" class="bg-green-600 hover:bg-green-700 text-white px-8 py-3 rounded-lg text-lg">
                            Submit Attendance
                        </button>
                    </div>
                </form>
            </div>
        <% } else if (selectedCourse != null) { %>
            <div class="text-center py-12 text-gray-400">No students enrolled in this course</div>
        <% } %>
    </div>
</body>
</html>
