<%@page import="model.Student"%>
<%@page import="model.StudentDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // گرفتن دانشجو بر اساس ID
    String idParam = request.getParameter("id");
    Student student = null;
    
    if (idParam != null && !idParam.isEmpty()) {
        try {
            int id = Integer.parseInt(idParam);
            student = StudentDAO.getStudentById(id);
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }
    }
    
    if (student == null) {
        response.sendRedirect("list.jsp?error=1");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Student - <%= student.getFullname() %></title>
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Custom CSS -->
    <style>
        :root {
            --primary-color: #4CAF50;
            --secondary-color: #2196F3;
            --warning-color: #FF9800;
            --dark-color: #333;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .navbar-custom {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }
        
        .navbar-brand {
            font-weight: bold;
            font-size: 1.5rem;
            color: white !important;
        }
        
        .nav-link {
            color: rgba(255, 255, 255, 0.9) !important;
            font-weight: 500;
            padding: 8px 15px !important;
            border-radius: 5px;
            transition: all 0.3s;
        }
        
        .nav-link:hover {
            background: rgba(255, 255, 255, 0.2);
            color: white !important;
        }
        
        .main-container {
            max-width: 900px;
            margin: 0 auto;
        }
        
        .page-header {
            background: white;
            padding: 25px;
            border-radius: 15px;
            margin-bottom: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            border-left: 5px solid var(--warning-color);
        }
        
        .page-title {
            color: var(--dark-color);
            font-weight: 600;
            margin-bottom: 10px;
        }
        
        .student-info-card {
            background: white;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .student-id-badge {
            background: var(--warning-color);
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
            font-weight: bold;
        }
        
        .form-card {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }
        
        .form-label {
            font-weight: 600;
            color: #444;
            margin-bottom: 8px;
            display: block;
        }
        
        .form-control-custom {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s;
            margin-bottom: 20px;
        }
        
        .form-control-custom:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
            outline: none;
        }
        
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            justify-content: center;
        }
        
        .btn-custom {
            padding: 12px 30px;
            border-radius: 10px;
            font-weight: 500;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            border: none;
            text-decoration: none;
        }
        
        .btn-primary-custom {
            background: var(--primary-color);
            color: white;
        }
        
        .btn-primary-custom:hover {
            background: #45a049;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.3);
            color: white;
        }
        
        .btn-secondary-custom {
            background: #6c757d;
            color: white;
        }
        
        .btn-secondary-custom:hover {
            background: #5a6268;
            color: white;
        }
        
        .btn-warning-custom {
            background: var(--warning-color);
            color: #212529;
        }
        
        .alert-message {
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .alert-error {
            background: #ffeaea;
            color: #d32f2f;
            border-left: 4px solid #f44336;
        }
        
        .alert-success {
            background: #edf7ed;
            color: #2e7d32;
            border-left: 4px solid #4CAF50;
        }
        
        .footer {
            text-align: center;
            margin-top: 40px;
            color: #666;
            padding: 20px;
            font-size: 14px;
        }
        
        @media (max-width: 768px) {
            .form-actions {
                flex-direction: column;
            }
            
            .btn-custom {
                width: 100%;
                justify-content: center;
            }
            
            .student-info-card {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-custom">
        <div class="container-fluid">
            <a class="navbar-brand" href="../dashboard.jsp">
                <i class="fas fa-graduation-cap me-2"></i>Student System
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="../dashboard.jsp">
                            <i class="fas fa-tachometer-alt me-1"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="list.jsp">
                            <i class="fas fa-user-graduate me-1"></i> Students
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../index.jsp">
                            <i class="fas fa-home me-1"></i> Home
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="../auth/logout.jsp">
                            <i class="fas fa-sign-out-alt me-1"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="main-container">
        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title">
                <i class="fas fa-edit me-2"></i>Edit Student Profile
            </h1>
            <p class="text-muted">Update student information in the system</p>
        </div>

        <!-- Student Information -->
        <div class="student-info-card">
            <div>
                <h5 style="margin-bottom: 5px;">Editing: <strong><%= student.getFullname() %></strong></h5>
                <p class="text-muted mb-0">ID: <%= student.getId() %> | Email: <%= student.getEmail() %></p>
            </div>
            <div class="student-id-badge">
                <i class="fas fa-id-card me-1"></i>Student ID
            </div>
        </div>

        <!-- Error/Success Messages -->
        <%
            String error = request.getParameter("error");
            String success = request.getParameter("success");
            
            if (error != null && error.equals("1")) {
        %>
        <div class="alert-message alert-error">
            <i class="fas fa-exclamation-circle"></i>
            <div>Error updating student. Please try again.</div>
        </div>
        <%
            } else if (success != null && success.equals("1")) {
        %>
        <div class="alert-message alert-success">
            <i class="fas fa-check-circle"></i>
            <div>Student updated successfully!</div>
        </div>
        <% } %>

        <!-- Edit Form -->
        <div class="form-card">
            <form action="../StudentServlet" method="post" id="editForm">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="<%= student.getId() %>">
                
                <!-- Full Name Field -->
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-user me-1"></i>Full Name
                    </label>
                    <input type="text" 
                           class="form-control-custom" 
                           name="fullname" 
                           value="<%= student.getFullname() %>" 
                           required
                           placeholder="Enter student's full name">
                </div>
                
                <!-- Email Field -->
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-envelope me-1"></i>Email Address
                    </label>
                    <input type="email" 
                           class="form-control-custom" 
                           name="email" 
                           value="<%= student.getEmail() %>" 
                           required
                           placeholder="student@example.com">
                </div>
                
                <!-- Course Field -->
                <div class="form-group">
                    <label class="form-label">
                        <i class="fas fa-book me-1"></i>Course
                    </label>
                    <select class="form-control-custom" name="course" required>
                        <option value="">Select a course</option>
                        <option value="Computer Science" <%= student.getCourse().equals("Computer Science") ? "selected" : "" %>>Computer Science</option>
                        <option value="Information Technology" <%= student.getCourse().equals("Information Technology") ? "selected" : "" %>>Information Technology</option>
                        <option value="Software Engineering" <%= student.getCourse().equals("Software Engineering") ? "selected" : "" %>>Software Engineering</option>
                        <option value="Data Science" <%= student.getCourse().equals("Data Science") ? "selected" : "" %>>Data Science</option>
                        <option value="Artificial Intelligence" <%= student.getCourse().equals("Artificial Intelligence") ? "selected" : "" %>>Artificial Intelligence</option>
                        <option value="Cyber Security" <%= student.getCourse().equals("Cyber Security") ? "selected" : "" %>>Cyber Security</option>
                        <option value="Business Administration" <%= student.getCourse().equals("Business Administration") ? "selected" : "" %>>Business Administration</option>
                        <option value="Accounting" <%= student.getCourse().equals("Accounting") ? "selected" : "" %>>Accounting</option>
                        <option value="Finance" <%= student.getCourse().equals("Finance") ? "selected" : "" %>>Finance</option>
                    </select>
                </div>
                
                <!-- Form Actions -->
                <div class="form-actions">
                    <button type="submit" class="btn-custom btn-primary-custom">
                        <i class="fas fa-save"></i> Save Changes
                    </button>
                    <a href="list.jsp" class="btn-custom btn-secondary-custom">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                    <a href="details.jsp?id=<%= student.getId() %>" class="btn-custom btn-warning-custom">
                        <i class="fas fa-eye"></i> View Details
                    </a>
                </div>
            </form>
        </div>

        <!-- Quick Links -->
        <div class="text-center mt-4">
            <p class="text-muted">
                <a href="list.jsp" class="text-decoration-none me-3">
                    <i class="fas fa-arrow-left me-1"></i>Back to Students List
                </a>
                <a href="../dashboard.jsp" class="text-decoration-none">
                    <i class="fas fa-tachometer-alt me-1"></i>Go to Dashboard
                </a>
            </p>
        </div>

        <!-- Footer -->
        <div class="footer">
            <p>
                &copy; 2025 Student Management System | 
                <a href="../index.jsp" class="text-decoration-none">Home</a> | 
                <a href="../dashboard.jsp" class="text-decoration-none">Dashboard</a>
            </p>
            <p class="text-muted">
                <i class="fas fa-clock me-1"></i> Last updated: <%= new java.util.Date() %>
            </p>
        </div>
    </div>

    <!-- Bootstrap 5 JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Custom JavaScript -->
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            console.log('Edit Student page loaded');
            
            // Form validation
            const editForm = document.getElementById('editForm');
            if (editForm) {
                editForm.addEventListener('submit', function(e) {
                    const fullname = this.querySelector('[name="fullname"]').value.trim();
                    const email = this.querySelector('[name="email"]').value.trim();
                    const course = this.querySelector('[name="course"]').value;
                    
                    // Basic validation
                    if (!fullname || !email || !course) {
                        e.preventDefault();
                        alert('Please fill in all required fields.');
                        return false;
                    }
                    
                    // Name validation
                    if (fullname.length < 3) {
                        e.preventDefault();
                        alert('Full name must be at least 3 characters long.');
                        return false;
                    }
                    
                    // Email validation
                    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (!emailPattern.test(email)) {
                        e.preventDefault();
                        alert('Please enter a valid email address.');
                        return false;
                    }
                    
                    // Show loading state
                    const submitBtn = this.querySelector('button[type="submit"]');
                    if (submitBtn) {
                        submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';
                        submitBtn.disabled = true;
                    }
                    
                    // Confirmation
                    if (!confirm('Are you sure you want to update this student?')) {
                        e.preventDefault();
                        if (submitBtn) {
                            submitBtn.innerHTML = '<i class="fas fa-save"></i> Save Changes';
                            submitBtn.disabled = false;
                        }
                        return false;
                    }
                    
                    return true;
                });
            }
            
            // Auto-focus on first field
            const firstField = document.querySelector('.form-control-custom');
            if (firstField) {
                firstField.focus();
            }
            
            // Highlight current course
            const courseSelect = document.querySelector('[name="course"]');
            if (courseSelect) {
                courseSelect.addEventListener('change', function() {
                    this.style.borderColor = '#FF9800';
                    setTimeout(() => {
                        this.style.borderColor = '';
                    }, 1000);
                });
            }
            
            // Keyboard shortcuts
            document.addEventListener('keydown', function(e) {
                // Ctrl+S to save
                if (e.ctrlKey && e.key === 's') {
                    e.preventDefault();
                    if (editForm) {
                        editForm.submit();
                    }
                }
                
                // Escape to cancel
                if (e.key === 'Escape') {
                    window.location.href = 'list.jsp';
                }
            });
            
            // Form field tracking
            let isFormChanged = false;
            const formFields = editForm.querySelectorAll('input, select');
            formFields.forEach(field => {
                field.addEventListener('change', function() {
                    isFormChanged = true;
                });
            });
            
            // Warn before leaving if changes were made
            window.addEventListener('beforeunload', function(e) {
                if (isFormChanged) {
                    e.preventDefault();
                    e.returnValue = 'You have unsaved changes. Are you sure you want to leave?';
                }
            });
            
            // Save changes message
            editForm.addEventListener('submit', function() {
                isFormChanged = false;
            });
        });
    </script>
</body>
</html>