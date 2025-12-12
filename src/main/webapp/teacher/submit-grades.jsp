<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%@ page import="com.unimanage.dao.*" %>
<%@ page import="com.unimanage.model.*" %>
<%@ page import="java.util.List" %>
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
    GradeDAO gradeDAO = new GradeDAO();
    List<Student> students = null;
    Course course = null;
    java.util.Map<String, Grade> existingGrades = new java.util.HashMap<>();
    
    if (selectedCourse != null && !selectedCourse.isEmpty()) {
        CourseDAO courseDAO = new CourseDAO();
        course = courseDAO.findByCode(selectedCourse);
        List<CourseRegistration> registrations = registrationDAO.findByCourseCode(selectedCourse);
        students = new java.util.ArrayList<>();
        for (CourseRegistration reg : registrations) {
            Student student = studentDAO.findByReg(reg.getStudentReg());
            if (student != null) {
                students.add(student);
                Grade grade = gradeDAO.findByStudentAndCourse(student.getReg(), selectedCourse);
                if (grade != null) {
                    existingGrades.put(student.getReg(), grade);
                }
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit Grades - UniManage Pro</title>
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
            <h2 class="text-3xl font-bold text-white mb-2">Submit Grades</h2>
            <p class="text-gray-400">Enter and submit student grades</p>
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
            <!-- Grades Table -->
            <div class="bg-gray-800 rounded-xl border border-gray-700 p-6">
                <h3 class="text-xl font-bold text-white mb-6">Submit Grades for <%= course.getTitle() %></h3>
                
                <table class="min-w-full">
                    <thead class="bg-gray-700">
                        <tr>
                            <th class="text-left py-3 px-4 text-gray-300">Student ID</th>
                            <th class="text-left py-3 px-4 text-gray-300">Name</th>
                            <th class="text-center py-3 px-4 text-gray-300">Current Grade</th>
                            <th class="text-center py-3 px-4 text-gray-300">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Student student : students) { 
                            Grade existingGrade = existingGrades.get(student.getReg());
                        %>
                            <tr class="border-t border-gray-700">
                                <td class="py-3 px-4 text-white"><%= student.getReg() %></td>
                                <td class="py-3 px-4 text-white"><%= student.getName() %></td>
                                <td class="py-3 px-4 text-center">
                                    <% if (existingGrade != null) { %>
                                        <span class="px-3 py-1 bg-blue-600 text-white text-sm rounded-full">
                                            <%= existingGrade.getGrade() %> (<%= existingGrade.getMarks() %>%)
                                        </span>
                                    <% } else { %>
                                        <span class="text-gray-500">Not graded</span>
                                    <% } %>
                                </td>
                                <td class="py-3 px-4 text-center">
                                    <button type="button"
                                            data-student-reg="<%= student.getReg() %>"
                                            data-student-name="<%= student.getName() %>"
                                            data-course-code="<%= selectedCourse %>"
                                            data-current-grade="<%= existingGrade != null ? existingGrade.getGrade() : "" %>"
                                            data-current-marks="<%= existingGrade != null ? existingGrade.getMarks() : "" %>"
                                            class="grade-btn bg-purple-600 hover:bg-purple-700 text-white px-4 py-2 rounded-lg text-sm">
                                        <%= existingGrade != null ? "Update" : "Submit" %> Grade
                                    </button>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } else if (selectedCourse != null) { %>
            <div class="text-center py-12 text-gray-400">No students enrolled in this course</div>
        <% } %>
    </div>

    <!-- Grade Modal -->
    <div id="gradeModal" class="hidden fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center">
        <div class="bg-gray-800 rounded-xl p-8 max-w-md w-full mx-4">
            <h3 class="text-2xl font-bold text-white mb-6">Submit Grade</h3>
            <form method="post" action="<%= request.getContextPath() %>/teacher/submitGrade">
                <input type="hidden" name="courseCode" id="modal_courseCode">
                <input type="hidden" name="studentReg" id="modal_studentReg">
                
                <div class="mb-4">
                    <div class="text-gray-300 mb-2">Student: <span id="modal_studentName" class="text-white font-semibold"></span></div>
                </div>
                
                <div class="space-y-4">
                    <div>
                        <label class="block text-gray-300 mb-2">Marks (0-100)</label>
                        <input type="number" name="marks" id="modal_marks" min="0" max="100" step="0.01" required 
                               class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-purple-500">
                    </div>
                    <div>
                        <label class="block text-gray-300 mb-2">Grade</label>
                        <select name="grade" id="modal_grade" required 
                                class="w-full px-4 py-2 bg-gray-700 text-white rounded-lg focus:ring-2 focus:ring-purple-500">
                            <option value="">Select Grade</option>
                            <option value="A+">A+ (90-100)</option>
                            <option value="A">A (85-89)</option>
                            <option value="A-">A- (80-84)</option>
                            <option value="B+">B+ (75-79)</option>
                            <option value="B">B (70-74)</option>
                            <option value="B-">B- (65-69)</option>
                            <option value="C+">C+ (60-64)</option>
                            <option value="C">C (55-59)</option>
                            <option value="D">D (50-54)</option>
                            <option value="F">F (0-49)</option>
                        </select>
                    </div>
                </div>
                
                <div class="flex gap-4 mt-6">
                    <button type="submit" class="flex-1 bg-purple-600 hover:bg-purple-700 text-white py-2 rounded-lg">Submit</button>
                    <button type="button" onclick="closeGradeModal()" 
                            class="flex-1 bg-gray-600 hover:bg-gray-700 text-white py-2 rounded-lg">Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Add event listeners to grade buttons
        document.addEventListener('DOMContentLoaded', function() {
            document.querySelectorAll('.grade-btn').forEach(function(btn) {
                btn.addEventListener('click', function() {
                    var studentReg = this.getAttribute('data-student-reg');
                    var studentName = this.getAttribute('data-student-name');
                    var courseCode = this.getAttribute('data-course-code');
                    var currentGrade = this.getAttribute('data-current-grade');
                    var currentMarks = this.getAttribute('data-current-marks');
                    
                    document.getElementById('modal_studentReg').value = studentReg;
                    document.getElementById('modal_studentName').textContent = studentName;
                    document.getElementById('modal_courseCode').value = courseCode;
                    document.getElementById('modal_grade').value = currentGrade;
                    document.getElementById('modal_marks').value = currentMarks;
                    document.getElementById('gradeModal').classList.remove('hidden');
                });
            });
        });
        
        function closeGradeModal() {
            document.getElementById('gradeModal').classList.add('hidden');
        }
    </script>
</body>
</html>
