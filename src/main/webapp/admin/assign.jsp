<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%@ page import="com.unimanage.dao.*" %>
<%@ page import="com.unimanage.model.*" %>
<%@ page import="java.util.List" %>
<%
    String adminId = SessionUtil.getUserId(request);
    String userName = SessionUtil.getUserName(request);
    if (adminId == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
    
    TeacherDAO teacherDAO = new TeacherDAO();
    CourseDAO courseDAO = new CourseDAO();
    CourseAssignmentDAO assignmentDAO = new CourseAssignmentDAO();
    
    List<Teacher> teachers = teacherDAO.findAll();
    List<Course> courses = courseDAO.findAll();
    List<CourseAssignment> assignments = assignmentDAO.findAll();
    String message = request.getParameter("message");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Assign Courses - UniManage Pro</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-900 min-h-screen">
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
                       class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg transition">Logout</a>
                </div>
            </div>
        </div>
    </nav>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div class="mb-8 flex justify-between items-center">
            <div>
                <h2 class="text-3xl font-bold text-white mb-2">Assign Courses</h2>
                <p class="text-gray-400">Assign courses to teachers</p>
            </div>
            <button onclick="showAssignModal()" class="bg-green-600 hover:bg-green-700 text-white px-6 py-3 rounded-lg text-lg">
                + Assign Course
            </button>
        </div>

        <% if (message != null) { %>
            <div class="bg-green-600 text-white px-6 py-4 rounded-lg mb-6"><%= message %></div>
        <% } %>

        <!-- Current Assignments -->
        <div class="bg-gray-800 rounded-xl border border-gray-700 p-6">
            <h3 class="text-xl font-bold text-white mb-6">Current Assignments</h3>
            <table class="min-w-full">
                <thead class="bg-gray-700">
                    <tr>
                        <th class="text-left py-3 px-4 text-gray-300">Course Code</th>
                        <th class="text-left py-3 px-4 text-gray-300">Course Title</th>
                        <th class="text-left py-3 px-4 text-gray-300">Teacher</th>
                        <th class="text-center py-3 px-4 text-gray-300">Credits</th>
                        <th class="text-center py-3 px-4 text-gray-300">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (assignments.isEmpty()) { %>
                        <tr>
                            <td colspan="5" class="py-12 text-center text-gray-400">No course assignments yet</td>
                        </tr>
                    <% } else {
                        for (CourseAssignment assignment : assignments) { %>
                            <tr class="border-t border-gray-700">
                                <td class="py-3 px-4 text-white"><%= assignment.getCourseCode() %></td>
                                <td class="py-3 px-4 text-white"><%= assignment.getCourseTitle() %></td>
                                <td class="py-3 px-4 text-white"><%= assignment.getTeacherName() %> (<%= assignment.getTeacherReg() %>)</td>
                                <td class="py-3 px-4 text-center text-white"><%= assignment.getCourseCredit() %></td>
                                <td class="py-3 px-4 text-center">
                                    <button onclick="confirmDelete('<%= assignment.getCourseCode() %>', '<%= assignment.getTeacherReg() %>')" 
                                            class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg text-sm">
                                        Remove
                                    </button>
                                </td>
                            </tr>
                        <% }
                    } %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Assign Course Modal -->
    <div id="assignModal" class="hidden fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center">
        <div class="bg-gray-800 rounded-xl p-8 max-w-md w-full mx-4">
            <h3 class="text-2xl font-bold text-white mb-6">Assign Course to Teacher</h3>
            <form method="post" action="<%= request.getContextPath() %>/admin/assignCourse">
                <div class="space-y-4">
                    <div>
                        <label class="block text-gray-300 mb-2">Select Teacher</label>
                        <select name="teacherReg" required 
                                class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-green-500">
                            <option value="">Choose a teacher...</option>
                            <% for (Teacher teacher : teachers) { %>
                                <option value="<%= teacher.getReg() %>"><%= teacher.getName() %> (<%= teacher.getReg() %>)</option>
                            <% } %>
                        </select>
                    </div>
                    <div>
                        <label class="block text-gray-300 mb-2">Select Course</label>
                        <select name="courseCode" required 
                                class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-green-500">
                            <option value="">Choose a course...</option>
                            <% for (Course course : courses) { %>
                                <option value="<%= course.getCode() %>"><%= course.getCode() %> - <%= course.getTitle() %></option>
                            <% } %>
                        </select>
                    </div>
                </div>
                <div class="flex gap-4 mt-6">
                    <button type="submit" class="flex-1 bg-green-600 hover:bg-green-700 text-white py-2 rounded-lg">Assign</button>
                    <button type="button" onclick="closeAssignModal()" 
                            class="flex-1 bg-gray-600 hover:bg-gray-700 text-white py-2 rounded-lg">Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div id="deleteModal" class="hidden fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center">
        <div class="bg-gray-800 rounded-xl p-8 max-w-md w-full mx-4">
            <h3 class="text-2xl font-bold text-white mb-4">Confirm Removal</h3>
            <p class="text-gray-300 mb-6">Are you sure you want to remove this assignment?</p>
            <form method="post" action="<%= request.getContextPath() %>/admin/removeAssignment">
                <input type="hidden" name="courseCode" id="deleteCourseCode">
                <input type="hidden" name="teacherReg" id="deleteTeacherReg">
                <div class="flex gap-4">
                    <button type="submit" class="flex-1 bg-red-600 hover:bg-red-700 text-white py-2 rounded-lg">Remove</button>
                    <button type="button" onclick="closeDeleteModal()" 
                            class="flex-1 bg-gray-600 hover:bg-gray-700 text-white py-2 rounded-lg">Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function showAssignModal() {
            document.getElementById('assignModal').classList.remove('hidden');
        }
        function closeAssignModal() {
            document.getElementById('assignModal').classList.add('hidden');
        }
        function confirmDelete(courseCode, teacherReg) {
            document.getElementById('deleteCourseCode').value = courseCode;
            document.getElementById('deleteTeacherReg').value = teacherReg;
            document.getElementById('deleteModal').classList.remove('hidden');
        }
        function closeDeleteModal() {
            document.getElementById('deleteModal').classList.add('hidden');
        }
    </script>
</body>
</html>
