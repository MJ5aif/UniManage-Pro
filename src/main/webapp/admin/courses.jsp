<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%@ page import="com.unimanage.dao.CourseDAO" %>
<%@ page import="com.unimanage.model.Course" %>
<%@ page import="java.util.List" %>
<%
    String adminId = SessionUtil.getUserId(request);
    String userName = SessionUtil.getUserName(request);
    if (adminId == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
    
    CourseDAO courseDAO = new CourseDAO();
    List<Course> courses = courseDAO.findAll();
    String message = request.getParameter("message");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Courses - UniManage Pro</title>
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
                <h2 class="text-3xl font-bold text-white mb-2">Manage Courses</h2>
                <p class="text-gray-400">Add, view, and manage course offerings</p>
            </div>
            <button onclick="showAddModal()" class="bg-green-600 hover:bg-green-700 text-white px-6 py-3 rounded-lg text-lg">
                + Add Course
            </button>
        </div>

        <% if (message != null) { %>
            <div class="bg-green-600 text-white px-6 py-4 rounded-lg mb-6"><%= message %></div>
        <% } %>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <% if (courses.isEmpty()) { %>
                <div class="col-span-full text-center py-12">
                    <p class="text-gray-400 text-lg">No courses available</p>
                </div>
            <% } else {
                for (Course course : courses) { %>
                    <div class="bg-gray-800 rounded-xl border border-gray-700 p-6 hover:border-blue-500 transition">
                        <div class="flex items-start justify-between mb-4">
                            <div>
                                <h3 class="text-xl font-bold text-white mb-1"><%= course.getCode() %></h3>
                                <span class="inline-block px-3 py-1 bg-blue-600 text-white text-xs rounded-full">
                                    <%= course.getCredit() %> Credits
                                </span>
                            </div>
                            <div class="text-2xl">📚</div>
                        </div>
                        <p class="text-gray-300 mb-4"><%= course.getTitle() %></p>
                        <div class="flex justify-end">
                            <button onclick="confirmDelete('<%= course.getCode() %>', '<%= course.getTitle() %>')" 
                                    class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg text-sm">
                                Delete
                            </button>
                        </div>
                    </div>
                <% }
            } %>
        </div>
    </div>

    <!-- Add Course Modal -->
    <div id="addModal" class="hidden fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center">
        <div class="bg-gray-800 rounded-xl p-8 max-w-md w-full mx-4">
            <h3 class="text-2xl font-bold text-white mb-6">Add New Course</h3>
            <form method="post" action="<%= request.getContextPath() %>/admin/addCourse">
                <div class="space-y-4">
                    <div>
                        <label class="block text-gray-300 mb-2">Course Code</label>
                        <input type="text" name="code" required 
                               placeholder="e.g., CSE101"
                               class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-green-500">
                    </div>
                    <div>
                        <label class="block text-gray-300 mb-2">Course Title</label>
                        <input type="text" name="title" required 
                               placeholder="e.g., Introduction to Programming"
                               class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-green-500">
                    </div>
                    <div>
                        <label class="block text-gray-300 mb-2">Credits</label>
                        <input type="number" name="credit" min="0" max="12" step="0.5" required 
                               placeholder="e.g., 3.0"
                               class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-green-500">
                    </div>
                </div>
                <div class="flex gap-4 mt-6">
                    <button type="submit" class="flex-1 bg-green-600 hover:bg-green-700 text-white py-2 rounded-lg">Add Course</button>
                    <button type="button" onclick="closeAddModal()" 
                            class="flex-1 bg-gray-600 hover:bg-gray-700 text-white py-2 rounded-lg">Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div id="deleteModal" class="hidden fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center">
        <div class="bg-gray-800 rounded-xl p-8 max-w-md w-full mx-4">
            <h3 class="text-2xl font-bold text-white mb-4">Confirm Delete</h3>
            <p class="text-gray-300 mb-6">Are you sure you want to delete <span id="deleteCourseTitle" class="text-white font-semibold"></span>?</p>
            <form method="post" action="<%= request.getContextPath() %>/admin/deleteCourse">
                <input type="hidden" name="code" id="deleteCourseCode">
                <div class="flex gap-4">
                    <button type="submit" class="flex-1 bg-red-600 hover:bg-red-700 text-white py-2 rounded-lg">Delete</button>
                    <button type="button" onclick="closeDeleteModal()" 
                            class="flex-1 bg-gray-600 hover:bg-gray-700 text-white py-2 rounded-lg">Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function showAddModal() {
            document.getElementById('addModal').classList.remove('hidden');
        }
        function closeAddModal() {
            document.getElementById('addModal').classList.add('hidden');
        }
        function confirmDelete(code, title) {
            document.getElementById('deleteCourseCode').value = code;
            document.getElementById('deleteCourseTitle').textContent = title;
            document.getElementById('deleteModal').classList.remove('hidden');
        }
        function closeDeleteModal() {
            document.getElementById('deleteModal').classList.add('hidden');
        }
    </script>
</body>
</html>
