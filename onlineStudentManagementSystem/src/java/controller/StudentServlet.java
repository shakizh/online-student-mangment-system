package controller;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Student;
import model.StudentDAO;

public class StudentServlet extends HttpServlet {
    
    // ========== GET METHOD (برای نمایش صفحات) ==========
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("📢 StudentServlet.doGet() called");
        
        // چێکی session
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            System.out.println("❌ No session, redirecting to login");
            response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        System.out.println("Action parameter: " + action);
        
        if (action == null) {
            // نمایش لیست دانشجویان
            handleListStudents(request, response);
            
        } else if (action.equals("delete")) {
            // حذف دانشجو
            handleDeleteStudent(request, response);
            
        } else if (action.equals("edit")) {
            // نمایش صفحه ویرایش
            handleEditPage(request, response);
            
        } else if (action.equals("details")) {
            // نمایش صفحه جزئیات
            handleDetailsPage(request, response);
        }
    }
    
    // ========== POST METHOD (برای فرم‌ها) ==========
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("📢 StudentServlet.doPost() called");
        
        // چێکی session
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            System.out.println("❌ No session in POST, redirecting to login");
            response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        System.out.println("POST Action parameter: " + action);
        
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/student/list.jsp");
            return;
        }
        
        switch (action) {
            case "create":
                handleCreateStudent(request, response);
                break;
            case "update":
                handleUpdateStudent(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/student/list.jsp");
        }
    }
    
    // ========== HANDLER METHODS ==========
    
    // نمایش لیست دانشجویان
    private void handleListStudents(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("📋 Loading all students from database...");
        List<Student> students = StudentDAO.getAllStudents();
        System.out.println("📊 Number of students loaded: " + students.size());
        
        request.setAttribute("students", students);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/student/list.jsp");
        dispatcher.forward(request, response);
    }
    
    // حذف دانشجو
    private void handleDeleteStudent(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        
        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                System.out.println("🗑️ Deleting student with ID: " + id);
                int result = StudentDAO.deleteStudent(id);
                
                if (result > 0) {
                    System.out.println("✅ Student deleted successfully");
                } else {
                    System.out.println("❌ Failed to delete student");
                }
            } catch (NumberFormatException e) {
                System.out.println("❌ Invalid student ID: " + idParam);
                e.printStackTrace();
            }
        }
        // چاککراو: بەکارهێنانی context path
        response.sendRedirect(request.getContextPath() + "/student/list.jsp");
    }
    
    // نمایش صفحه ویرایش
    private void handleEditPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                Student student = StudentDAO.getStudentById(id);
                
                if (student != null) {
                    request.setAttribute("student", student);
                    RequestDispatcher dispatcher = request.getRequestDispatcher("/student/edit.jsp");
                    dispatcher.forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        response.sendRedirect(request.getContextPath() + "/student/list.jsp");
    }
    
    // نمایش صفحه جزئیات
    private void handleDetailsPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                Student student = StudentDAO.getStudentById(id);
                
                if (student != null) {
                    request.setAttribute("student", student);
                    RequestDispatcher dispatcher = request.getRequestDispatcher("/student/details.jsp");
                    dispatcher.forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        response.sendRedirect(request.getContextPath() + "/student/list.jsp");
    }
    
    // ایجاد دانشجوی جدید
    private void handleCreateStudent(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        
        System.out.println("➕ Creating new student...");
        
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String course = request.getParameter("course");
        
        System.out.println("Student data - Name: " + fullname + ", Email: " + email + ", Course: " + course);
        
        if (fullname == null || email == null || course == null ||
            fullname.trim().isEmpty() || email.trim().isEmpty() || course.trim().isEmpty()) {
            
            System.out.println("❌ Invalid student data");
            response.sendRedirect(request.getContextPath() + "/student/create.jsp?error=1");
            return;
        }
        
        Student student = new Student(fullname.trim(), email.trim(), course.trim());
        int result = StudentDAO.addStudent(student);
        
        if (result > 0) {
            System.out.println("✅ Student created successfully");
            response.sendRedirect(request.getContextPath() + "/student/create.jsp?success=1");
        } else {
            System.out.println("❌ Failed to create student");
            response.sendRedirect(request.getContextPath() + "/student/create.jsp?error=1");
        }
    }
    
    // بروزرسانی دانشجو - ئەمە گرنگترین بەشە!
    private void handleUpdateStudent(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        
        System.out.println("✏️ Updating student...");
        
        String idParam = request.getParameter("id");
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String course = request.getParameter("course");
        
        if (idParam == null || idParam.isEmpty()) {
            System.out.println("❌ Student ID is missing");
            response.sendRedirect(request.getContextPath() + "/student/list.jsp");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            System.out.println("Updating student ID: " + id);
            System.out.println("New data - Name: " + fullname + ", Email: " + email + ", Course: " + course);
            
            Student student = new Student(fullname, email, course);
            student.setId(id);
            
            int result = StudentDAO.updateStudent(student);
            
            if (result > 0) {
                System.out.println("✅ Student updated successfully");
                // چاککراو: بەکارهێنانی context path تەواو
                response.sendRedirect(request.getContextPath() + "/student/list.jsp?update=success");
            } else {
                System.out.println("❌ Failed to update student");
                response.sendRedirect(request.getContextPath() + "/student/edit.jsp?id=" + id + "&error=1");
            }
            
        } catch (NumberFormatException e) {
            System.out.println("❌ Invalid student ID format: " + idParam);
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/student/list.jsp");
        }
    }
}