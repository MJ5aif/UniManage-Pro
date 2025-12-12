package com.unimanage.model;

public class Course {
    private String code;
    private String title;
    private float credit;
    private int semester;

    public Course() {}

    public Course(String code, String title, float credit, int semester) {
        this.code = code;
        this.title = title;
        this.credit = credit;
        this.semester = semester;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public float getCredit() {
        return credit;
    }

    public void setCredit(float credit) {
        this.credit = credit;
    }

    public int getSemester() {
        return semester;
    }

    public void setSemester(int semester) {
        this.semester = semester;
    }

    @Override
    public String toString() {
        return "Course{code='" + code + "', title='" + title + "', credit=" + credit + "}";
    }
}
