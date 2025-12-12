package com.unimanage.model;

public class Admin {
    private String reg;
    private String pass;

    public Admin() {}

    public Admin(String reg, String pass) {
        this.reg = reg;
        this.pass = pass;
    }

    public String getReg() {
        return reg;
    }

    public void setReg(String reg) {
        this.reg = reg;
    }

    public String getPass() {
        return pass;
    }

    public void setPass(String pass) {
        this.pass = pass;
    }

    @Override
    public String toString() {
        return "Admin{reg='" + reg + "'}";
    }
}
