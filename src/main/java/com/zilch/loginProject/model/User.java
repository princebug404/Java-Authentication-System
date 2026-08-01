package com.zilch.loginProject.model;

public class User {

    private String fullName;
    private String username;
    private String email;
    private String password;
    private String rememberDate;
    private String randomToken;

    public String getFullName() {
        return this.fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getUsername() {
        return this.username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return this.email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return this.password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRememberDate() {
        return this.rememberDate;
    }

    public void setRememberDate(String date) {
        this.rememberDate = date;
    }

    public String getRandomToken() {
        return this.randomToken;
    }

    public void setRandomToken(String token) {
        this.randomToken = token;
    }

}
