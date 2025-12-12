package com.unimanage.model;

public class Student {
    private String reg;
    private String name;
    private String pass;

    public Student() {}

    public Student(String reg, String name, String pass) {
        this.reg = reg;
        this.name = name;
        this.pass = pass;
    }

    public String getReg() {
        return reg;
    }

    public void setReg(String reg) {
        this.reg = reg;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getPass() {
        return pass;
    }

    public void setPass(String pass) {
        this.pass = pass;
    }

    @Override
    public String toString() {
        return "Student{reg='" + reg + "', name='" + name + "'}";
    }
}
