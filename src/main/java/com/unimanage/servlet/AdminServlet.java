package com.unimanage.servlet;

import com.unimanage.dao.*;
import com.unimanage.model.*;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class AdminServlet extends HttpServlet {
    // DAO instances
    private final StudentDAO studentDAO = new StudentDAO();
    private final TeacherDAO teacherDAO = new TeacherDAO();
    private final CourseDAO courseDAO = new CourseDAO();
    private final CourseAssignmentDAO assignmentDAO = new CourseAssignmentDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String path = request.getServletPath();
        
        try {
            if (path.contains("addStudent")) {
                addStudent(request, response);
            } else if (path.contains("deleteStudent")) {
                deleteStudent(request, response);
            } else if (path.contains("addTeacher")) {
                addTeacher(request, response);
            } else if (path.contains("deleteTeacher")) {
                deleteTeacher(request, response);
            } else if (path.contains("addCourse")) {
                addCourse(request, response);
            } else if (path.contains("deleteCourse")) {
                deleteCourse(request, response);
            } else if (path.contains("assignCourse")) {
                assignCourse(request, response);
            } else if (path.contains("removeAssignment")) {
                removeAssignment(request, response);
            } else {
                response.sendRedirect("dashboard.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=" + e.getMessage());
        }
    }
    
    private void addStudent(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String reg = request.getParameter("studentReg");
        String name = request.getParameter("name");
        String password = request.getParameter("pass");
        
        Student student = new Student(reg, name, password);
        studentDAO.insert(student);
        
        response.sendRedirect("students.jsp?message=Student added successfully");
    }
    
    private void deleteStudent(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String reg = request.getParameter("studentReg");
        studentDAO.delete(reg);
        response.sendRedirect("students.jsp?message=Student deleted successfully");
    }
    
    private void addTeacher(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String reg = request.getParameter("reg");
        String name = request.getParameter("name");
        String password = request.getParameter("pass");
        
        Teacher teacher = new Teacher(reg, name, password);
        teacherDAO.insert(teacher);
        
        response.sendRedirect("teachers.jsp?message=Teacher added successfully");
    }
    
    private void deleteTeacher(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String reg = request.getParameter("reg");
        teacherDAO.delete(reg);
        response.sendRedirect("teachers.jsp?message=Teacher deleted successfully");
    }
    
    private void addCourse(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String code = request.getParameter("code");
        String title = request.getParameter("title");
        float credit = Float.parseFloat(request.getParameter("credit"));
        
        Course course = new Course(code, title, credit, 0);
        courseDAO.insert(course);
        
        response.sendRedirect("courses.jsp?message=Course added successfully");
    }
    
    private void deleteCourse(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String code = request.getParameter("code");
        courseDAO.delete(code);
        response.sendRedirect("courses.jsp?message=Course deleted successfully");
    }
    
    private void assignCourse(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String courseCode = request.getParameter("courseCode");
        String teacherReg = request.getParameter("teacherReg");
        
        assignmentDAO.insert(courseCode, teacherReg);
        
        response.sendRedirect("assign.jsp?message=Course assigned successfully");
    }
    
    private void removeAssignment(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String courseCode = request.getParameter("courseCode");
        String teacherReg = request.getParameter("teacherReg");
        
        assignmentDAO.delete(courseCode, teacherReg);
        
        response.sendRedirect("assign.jsp?message=Assignment removed successfully");
    }
}
