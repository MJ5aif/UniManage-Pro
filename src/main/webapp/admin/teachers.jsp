<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%@ page import="com.unimanage.dao.TeacherDAO" %>
<%@ page import="com.unimanage.model.Teacher" %>
<%@ page import="java.util.List" %>
<%
    String adminId = SessionUtil.getUserId(request);
    String userName = SessionUtil.getUserName(request);
    if (adminId == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
    
    TeacherDAO teacherDAO = new TeacherDAO();
    List<Teacher> teachers = teacherDAO.findAll();
    String message = request.getParameter("message");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Teachers - UniManage Pro</title>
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
                <h2 class="text-3xl font-bold text-white mb-2">Manage Teachers</h2>
                <p class="text-gray-400">Add, view, and manage teacher records</p>
            </div>
            <button onclick="showAddModal()" class="bg-green-600 hover:bg-green-700 text-white px-6 py-3 rounded-lg text-lg">
                + Add Teacher
            </button>
        </div>

        <% if (message != null) { %>
            <div class="bg-green-600 text-white px-6 py-4 rounded-lg mb-6"><%= message %></div>
        <% } %>

        <div class="bg-gray-800 rounded-xl border border-gray-700 overflow-hidden">
            <table class="min-w-full">
                <thead class="bg-gray-700">
                    <tr>
                        <th class="text-left py-4 px-6 text-gray-300 font-semibold">Teacher ID</th>
                        <th class="text-left py-4 px-6 text-gray-300 font-semibold">Name</th>
                        <th class="text-center py-4 px-6 text-gray-300 font-semibold">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (teachers.isEmpty()) { %>
                        <tr>
                            <td colspan="3" class="py-12 text-center text-gray-400">No teachers found</td>
                        </tr>
                    <% } else {
                        for (Teacher teacher : teachers) { %>
                            <tr class="border-t border-gray-700 hover:bg-gray-750">
                                <td class="py-4 px-6 text-white"><%= teacher.getReg() %></td>
                                <td class="py-4 px-6 text-white"><%= teacher.getName() %></td>
                                <td class="py-4 px-6 text-center">
                                    <button onclick="confirmDelete('<%= teacher.getReg() %>', '<%= teacher.getName() %>')" 
                                            class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg text-sm">
                                        Delete
                                    </button>
                                </td>
                            </tr>
                        <% }
                    } %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Add Teacher Modal -->
    <div id="addModal" class="hidden fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center">
        <div class="bg-gray-800 rounded-xl p-8 max-w-md w-full mx-4">
            <h3 class="text-2xl font-bold text-white mb-6">Add New Teacher</h3>
            <form method="post" action="<%= request.getContextPath() %>/admin/addTeacher">
                <div class="space-y-4">
                    <div>
                        <label class="block text-gray-300 mb-2">Teacher ID</label>
                        <input type="text" name="reg" required 
                               class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-green-500">
                    </div>
                    <div>
                        <label class="block text-gray-300 mb-2">Name</label>
                        <input type="text" name="name" required 
                               class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-green-500">
                    </div>
                    <div>
                        <label class="block text-gray-300 mb-2">Password</label>
                        <input type="password" name="pass" required 
                               class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-green-500">
                    </div>
                </div>
                <div class="flex gap-4 mt-6">
                    <button type="submit" class="flex-1 bg-green-600 hover:bg-green-700 text-white py-2 rounded-lg">Add Teacher</button>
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
            <p class="text-gray-300 mb-6">Are you sure you want to delete <span id="deleteTeacherName" class="text-white font-semibold"></span>?</p>
            <form method="post" action="<%= request.getContextPath() %>/admin/deleteTeacher">
                <input type="hidden" name="reg" id="deleteTeacherReg">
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
        function confirmDelete(reg, name) {
            document.getElementById('deleteTeacherReg').value = reg;
            document.getElementById('deleteTeacherName').textContent = name;
            document.getElementById('deleteModal').classList.remove('hidden');
        }
        function closeDeleteModal() {
            document.getElementById('deleteModal').classList.add('hidden');
        }
    </script>
</body>
</html>
