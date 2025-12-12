package com.unimanage.model;

public class CourseAssignment {
    private int id;
    private String courseCode;
    private String teacherReg;
    
    // For joined data
    private String courseTitle;
    private float courseCredit;
    private String teacherName;

    public CourseAssignment() {}

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getCourseCode() {
        return courseCode;
    }

    public void setCourseCode(String courseCode) {
        this.courseCode = courseCode;
    }

    public String getTeacherReg() {
        return teacherReg;
    }

    public void setTeacherReg(String teacherReg) {
        this.teacherReg = teacherReg;
    }

    public String getCourseTitle() {
        return courseTitle;
    }

    public void setCourseTitle(String courseTitle) {
        this.courseTitle = courseTitle;
    }

    public float getCourseCredit() {
        return courseCredit;
    }

    public void setCourseCredit(float courseCredit) {
        this.courseCredit = courseCredit;
    }

    public String getTeacherName() {
        return teacherName;
    }

    public void setTeacherName(String teacherName) {
        this.teacherName = teacherName;
    }
}
