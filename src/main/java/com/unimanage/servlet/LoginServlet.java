package com.unimanage.servlet;

import com.unimanage.dao.AdminDAO;
import com.unimanage.dao.StudentDAO;
import com.unimanage.dao.TeacherDAO;
import com.unimanage.model.Admin;
import com.unimanage.model.Student;
import com.unimanage.model.Teacher;
import com.unimanage.util.SessionUtil;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;

public class LoginServlet extends HttpServlet {
    
    private final StudentDAO studentDAO = new StudentDAO();
    private final TeacherDAO teacherDAO = new TeacherDAO();
    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String userType = request.getParameter("userType");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (userType == null || username == null || password == null) {
            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        try {
            boolean loginSuccessful = false;
            String redirectPage = "";

            switch (userType) {
                case "student":
                    Student student = studentDAO.findByReg(username);
                    if (student != null && password.equals(student.getPass())) {
                        SessionUtil.createSession(request, username, SessionUtil.TYPE_STUDENT,
                                                student.getName(), username);
                        redirectPage = "student/dashboard.jsp";
                        loginSuccessful = true;
                    }
                    break;

                case "teacher":
                    Teacher teacher = teacherDAO.findByReg(username);
                    if (teacher != null && password.equals(teacher.getPass())) {
                        SessionUtil.createSession(request, username, SessionUtil.TYPE_TEACHER,
                                                teacher.getName(), username);
                        redirectPage = "teacher/dashboard.jsp";
                        loginSuccessful = true;
                    }
                    break;

                case "admin":
                    Admin admin = adminDAO.findByReg(username);
                    if (admin != null && password.equals(admin.getPass())) {
                        SessionUtil.createSession(request, username, SessionUtil.TYPE_ADMIN,
                                                username, username);
                        redirectPage = "admin/dashboard.jsp";
                        loginSuccessful = true;
                    }
                    break;

                default:
                    request.setAttribute("error", "Invalid user type");
                    request.getRequestDispatcher("index.jsp").forward(request, response);
                    return;
            }

            if (loginSuccessful) {
                response.sendRedirect(request.getContextPath() + "/" + redirectPage);
            } else {
                request.setAttribute("error", "Invalid credentials");
                request.setAttribute("userType", userType);
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred during login. Please try again.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.jsp");
    }
}
