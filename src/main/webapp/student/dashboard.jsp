<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.unimanage.util.SessionUtil" %>
<%@ page import="com.unimanage.dao.CourseRegistrationDAO" %>
<%@ page import="com.unimanage.model.CourseRegistration" %>
<%@ page import="java.util.List" %>
<%
    String studentReg = SessionUtil.getUserId(request);
    String userName = SessionUtil.getUserName(request);
    if (studentReg == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
    
    CourseRegistrationDAO courseRegDAO = new CourseRegistrationDAO();
    List<CourseRegistration> registrations = courseRegDAO.findByStudentReg(studentReg);
    int totalCourses = courseRegDAO.countByStudentReg(studentReg);
    
    float totalCredits = 0;
    for (CourseRegistration reg : registrations) {
        totalCredits += reg.getCourseCredit();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard - UniManage Pro</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        #matrix-bg {
            position: fixed;
            top: 0;
            left: 0;
            z-index: -1;
        }
        /* Ensure content is readable over the matrix background */
        .content-wrapper {
            position: relative;
            z-index: 1;
            background-color: rgba(17, 24, 39, 0.85); /* Semi-transparent gray-900 */
            min-height: 100vh;
        }
    </style>
</head>
<body class="bg-black min-h-screen">
    <canvas id="matrix-bg"></canvas>
    <div class="content-wrapper">
    <!-- Navigation -->
    <nav class="bg-gray-800 border-b border-gray-700 bg-opacity-90">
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
            <h2 class="text-3xl font-bold text-white mb-2">Student Dashboard</h2>
            <p class="text-gray-400">Manage your academic information</p>
        </div>

        <!-- Stats Cards -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
            <div class="bg-gradient-to-br from-blue-600 to-blue-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Enrolled Courses</div>
                <div class="text-3xl font-bold mt-2"><%= totalCourses %></div>
            </div>
            <div class="bg-gradient-to-br from-purple-600 to-purple-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Total Credits</div>
                <div class="text-3xl font-bold mt-2"><%= String.format("%.1f", totalCredits) %></div>
            </div>
            <div class="bg-gradient-to-br from-green-600 to-green-800 rounded-xl p-6 text-white">
                <div class="text-sm opacity-80">Student ID</div>
                <div class="text-2xl font-bold mt-2"><%= studentReg %></div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
            <a href="courses.jsp" class="bg-gray-800 hover:bg-gray-700 rounded-xl p-6 transition border border-gray-700">
                <div class="text-blue-400 text-2xl mb-2">📚</div>
                <h3 class="text-white font-semibold text-lg mb-1">My Courses</h3>
                <p class="text-gray-400 text-sm">View enrolled courses</p>
            </a>
            <a href="grades.jsp" class="bg-gray-800 hover:bg-gray-700 rounded-xl p-6 transition border border-gray-700">
                <div class="text-green-400 text-2xl mb-2">📊</div>
                <h3 class="text-white font-semibold text-lg mb-1">Grades</h3>
                <p class="text-gray-400 text-sm">Check your grades</p>
            </a>
            <a href="attendance.jsp" class="bg-gray-800 hover:bg-gray-700 rounded-xl p-6 transition border border-gray-700">
                <div class="text-purple-400 text-2xl mb-2">✓</div>
                <h3 class="text-white font-semibold text-lg mb-1">Attendance</h3>
                <p class="text-gray-400 text-sm">View attendance records</p>
            </a>
        </div>

        <!-- Enrolled Courses -->
        <div class="bg-gray-800 rounded-xl border border-gray-700 p-6">
            <h3 class="text-xl font-bold text-white mb-4">Enrolled Courses</h3>
            <div class="overflow-x-auto">
                <table class="min-w-full">
                    <thead>
                        <tr class="border-b border-gray-700">
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Course Code</th>
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Course Name</th>
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Credits</th>
                            <th class="text-left py-3 px-4 text-gray-300 font-semibold">Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (registrations.isEmpty()) { %>
                            <tr>
                                <td colspan="4" class="text-center py-8 text-gray-400">
                                    No enrolled courses found
                                </td>
                            </tr>
                        <% } else {
                            for (CourseRegistration registration : registrations) { %>
                            <tr class="border-b border-gray-700 hover:bg-gray-700">
                                <td class="py-3 px-4 text-white"><%= registration.getCourseCode() %></td>
                                <td class="py-3 px-4 text-white"><%= registration.getCourseTitle() %></td>
                                <td class="py-3 px-4 text-white"><%= registration.getCourseCredit() %></td>
                                <td class="py-3 px-4">
                                    <span class="px-3 py-1 bg-blue-600 text-white text-xs rounded-full">
                                        Semester <%= registration.getSemester() %>
                                    </span>
                                </td>
                            </tr>
                        <% }
                        } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    </div> <!-- End content-wrapper -->

    <script>
      // Matrix rain animation by Boujjou Achraf
      var c = document.getElementById("matrix-bg");
      var ctx = c.getContext("2d");

      // making the canvas full screen
      c.height = window.innerHeight;
      c.width = window.innerWidth;

      // characters for the rain
      var matrix = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ123456789@#$%^&*()*&^%+-/~{[|`]}";
      matrix = matrix.split("");

      var font_size = 10;
      var columns = c.width/font_size;
      var drops = [];
      
      for(var x = 0; x < columns; x++)
        drops[x] = 1; 

      function draw() {
        ctx.fillStyle = "rgba(0, 0, 0, 0.05)";
        ctx.fillRect(0, 0, c.width, c.height);

        // Array of green colors to cycle through
        var colors = ["#00ff41", "#00cc33", "#00ff66", "#00dd44", "#00ee55", "#00ff33"];
        
        for(var i = 0; i < drops.length; i++) {
          // Use different color for each column
          ctx.fillStyle = colors[i % colors.length];
          ctx.font = font_size + "px arial";
          
          var text = matrix[Math.floor(Math.random()*matrix.length)];
          ctx.fillText(text, i*font_size, drops[i]*font_size);

          if(drops[i]*font_size > c.height && Math.random() > 0.975)
            drops[i] = 0;

          drops[i]++;
        }
      }

      setInterval(draw, 35);
      
      // Resize canvas on window resize
      window.addEventListener('resize', function() {
        c.height = window.innerHeight;
        c.width = window.innerWidth;
        columns = c.width/font_size;
        drops = [];
        for(var x = 0; x < columns; x++)
          drops[x] = 1;
      });
    </script>
</body>
</html>
