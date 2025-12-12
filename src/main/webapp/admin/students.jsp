<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%@ page import="com.unimanage.dao.StudentDAO" %>
<%@ page import="com.unimanage.model.Student" %>
<%@ page import="java.util.List" %>
<%
    String adminReg = SessionUtil.getUserId(request);
    if (adminReg == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
    
    StudentDAO studentDAO = new StudentDAO();
    List<Student> students = studentDAO.findAll();
    
    String message = request.getParameter("message");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Students</title>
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
                    <a href="<%= request.getContextPath() %>/logout" class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg">Logout</a>
                </div>
            </div>
        </div>
    </nav>

    <div class="max-w-7xl mx-auto px-4 py-8">
        <div class="flex justify-between items-center mb-8">
            <div>
                <h2 class="text-3xl font-bold text-white">Manage Students</h2>
                <p class="text-gray-400">Add, view, and manage student records</p>
            </div>
            <button onclick="document.getElementById('addModal').classList.remove('hidden')" 
                    class="bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded-lg">
                + Add Student
            </button>
        </div>

        <% if (message != null) { %>
            <div class="bg-green-600 text-white px-6 py-4 rounded-lg mb-6"><%= message %></div>
        <% } %>
        <% if (error != null) { %>
            <div class="bg-red-600 text-white px-6 py-4 rounded-lg mb-6"><%= error %></div>
        <% } %>

        <div class="bg-gray-800 rounded-xl border border-gray-700 overflow-hidden">
            <table class="min-w-full">
                <thead class="bg-gray-700">
                    <tr>
                        <th class="text-left py-4 px-6 text-gray-300">Student ID</th>
                        <th class="text-left py-4 px-6 text-gray-300">Name</th>
                        <th class="text-left py-4 px-6 text-gray-300">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Student student : students) { %>
                        <tr class="border-t border-gray-700 hover:bg-gray-700">
                            <td class="py-4 px-6 text-white"><%= student.getReg() %></td>
                            <td class="py-4 px-6 text-white"><%= student.getName() %></td>
                            <td class="py-4 px-6">
                                <form method="post" action="<%= request.getContextPath() %>/admin/deleteStudent" class="inline" 
                                      onsubmit="return confirm('Delete student <%= student.getReg() %>?')">
                                    <input type="hidden" name="studentReg" value="<%= student.getReg() %>">
                                    <button type="submit" class="text-red-400 hover:text-red-300">Delete</button>
                                </form>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Add Student Modal -->
    <div id="addModal" class="hidden fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center">
        <div class="bg-gray-800 rounded-xl p-8 max-w-md w-full mx-4">
            <h3 class="text-2xl font-bold text-white mb-6">Add New Student</h3>
            <form method="post" action="<%= request.getContextPath() %>/admin/addStudent">
                <div class="space-y-4">
                    <div>
                        <label class="block text-gray-300 mb-2">Student ID</label>
                        <input type="text" name="studentReg" required 
                               class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-blue-500">
                    </div>
                    <div>
                        <label class="block text-gray-300 mb-2">Name</label>
                        <input type="text" name="name" required 
                               class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-blue-500">
                    </div>
                    <div>
                        <label class="block text-gray-300 mb-2">Password</label>
                        <input type="text" name="password" required 
                               class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-blue-500">
                    </div>
                </div>
                <div class="flex gap-4 mt-6">
                    <button type="submit" class="flex-1 bg-blue-600 hover:bg-blue-700 text-white py-2 rounded-lg">Add</button>
                    <button type="button" onclick="document.getElementById('addModal').classList.add('hidden')" 
                            class="flex-1 bg-gray-600 hover:bg-gray-700 text-white py-2 rounded-lg">Cancel</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
