package model;

public class Student {
    private int id;
    private String fullname;
    private String email;
    private String course;
    
    public Student() {}
    
    public Student(String fullname, String email, String course) {
        this.fullname = fullname;
        this.email = email;
        this.course = course;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getFullname() { return fullname; }
    public void setFullname(String fullname) { this.fullname = fullname; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getCourse() { return course; }
    public void setCourse(String course) { this.course = course; }
}