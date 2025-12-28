<%@page import="model.Student"%>
<%@page import="model.StudentDAO"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Check session first
    HttpSession userSession = request.getSession(false);
    if (userSession == null || userSession.getAttribute("user") == null) {
        response.sendRedirect("../auth/login.jsp");
        return;
    }
    
    // Get students from database
    List<Student> students = StudentDAO.getAllStudents();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student List - Management System</title>
    
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Custom CSS -->
    <style>
        :root {
            --primary-color: #4CAF50;
            --secondary-color: #2196F3;
            --warning-color: #FF9800;
            --danger-color: #F44336;
            --dark-color: #333;
            --light-color: #f8f9fa;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            padding-top: 20px;
            padding-bottom: 50px;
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
            margin: 0 5px;
            padding: 8px 15px !important;
            border-radius: 5px;
            transition: all 0.3s;
        }
        
        .nav-link:hover {
            background: rgba(255, 255, 255, 0.2);
            color: white !important;
        }
        
        .page-header {
            background: white;
            padding: 25px;
            border-radius: 15px;
            margin-bottom: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            border-left: 5px solid var(--primary-color);
        }
        
        .page-title {
            color: var(--dark-color);
            font-weight: 600;
            margin-bottom: 10px;
        }
        
        .page-subtitle {
            color: #666;
            font-size: 1.1rem;
        }
        
        .action-buttons {
            background: white;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }
        
        .btn-custom {
            padding: 10px 25px;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-custom-primary {
            background: var(--primary-color);
            color: white;
            border: none;
        }
        
        .btn-custom-primary:hover {
            background: #45a049;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.3);
            color: white;
        }
        
        .btn-custom-secondary {
            background: var(--secondary-color);
            color: white;
            border: none;
        }
        
        .btn-custom-secondary:hover {
            background: #0b7dda;
            color: white;
        }
        
        .card-custom {
            border: none;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s;
            margin-bottom: 25px;
            overflow: hidden;
        }
        
        .card-custom:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12);
        }
        
        .card-header-custom {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            padding: 20px;
            border-bottom: none;
        }
        
        .table-custom {
            margin-bottom: 0;
        }
        
        .table-custom thead th {
            background-color: var(--light-color);
            border-bottom: 2px solid #dee2e6;
            font-weight: 600;
            color: var(--dark-color);
            padding: 15px;
        }
        
        .table-custom tbody td {
            padding: 15px;
            vertical-align: middle;
            border-color: #eee;
        }
        
        .table-custom tbody tr:hover {
            background-color: rgba(33, 150, 243, 0.05);
        }
        
        .student-avatar {
            width: 45px;
            height: 45px;
            background: linear-gradient(135deg, var(--secondary-color), var(--primary-color));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 18px;
            margin-right: 10px;
        }
        
        .course-badge {
            background: #e3f2fd;
            color: var(--secondary-color);
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
            display: inline-block;
        }
        
        .action-buttons-small {
            display: flex;
            gap: 8px;
        }
        
        .btn-action {
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            text-decoration: none;
        }
        
        .btn-view {
            background: #17a2b8;
            color: white;
        }
        
        .btn-view:hover {
            background: #138496;
            color: white;
        }
        
        .btn-edit {
            background: var(--warning-color);
            color: #212529;
        }
        
        .btn-edit:hover {
            background: #e0a800;
            color: #212529;
        }
        
        .btn-delete {
            background: var(--danger-color);
            color: white;
        }
        
        .btn-delete:hover {
            background: #c82333;
            color: white;
        }
        
        .empty-state {
            text-align: center;
            padding: 50px 20px;
            color: #6c757d;
        }
        
        .empty-state-icon {
            font-size: 70px;
            color: #dee2e6;
            margin-bottom: 20px;
        }
        
        .stats-card {
            background: white;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            margin-bottom: 20px;
        }
        
        .stats-value {
            font-size: 32px;
            font-weight: bold;
            color: var(--primary-color);
            margin: 10px 0;
        }
        
        .stats-label {
            color: #666;
            font-size: 14px;
        }
        
        .search-box {
            max-width: 300px;
        }
        
        .footer {
            text-align: center;
            margin-top: 40px;
            color: #666;
            padding: 20px;
            font-size: 14px;
        }
        
        @media (max-width: 768px) {
            .action-buttons-small {
                flex-direction: column;
                gap: 5px;
            }
            
            .btn-action {
                width: 100%;
                justify-content: center;
            }
            
            .search-box {
                margin-top: 15px;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-custom">
        <div class="container">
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
                        <a class="nav-link active" href="list.jsp">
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

    <div class="container">
        <!-- Page Header -->
        <div class="page-header">
            <div class="row align-items-center">
                <div class="col-md-6">
                    <h1 class="page-title">
                        <i class="fas fa-user-graduate me-2"></i>Student Management
                    </h1>
                    <p class="page-subtitle">
                        Manage all student records, view details, edit information, and more.
                    </p>
                </div>
                <div class="col-md-6">
                    <div class="row g-3">
                        <div class="col-md-4">
                            <div class="stats-card">
                                <div class="stats-value"><%= students.size() %></div>
                                <div class="stats-label">Total Students</div>
                            </div>
                        </div>
                        <div class="col-md-8">
                            <input type="text" class="form-control search-box" placeholder="Search students...">
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="action-buttons">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <a href="create.jsp" class="btn btn-custom-primary me-2">
                        <i class="fas fa-user-plus"></i> Add New Student
                    </a>
                    <a href="../dashboard.jsp" class="btn btn-custom-secondary">
                        <i class="fas fa-arrow-left"></i> Back to Dashboard
                    </a>
                </div>
                <div class="col-md-4 text-md-end">
                    <button class="btn btn-outline-primary" onclick="window.print()">
                        <i class="fas fa-print"></i> Print List
                    </button>
                </div>
            </div>
        </div>

        <!-- Students Table -->
        <div class="card-custom">
            <div class="card-header-custom">
                <h5 class="mb-0">
                    <i class="fas fa-list me-2"></i>All Students
                    <span class="badge bg-light text-dark ms-2"><%= students.size() %> records</span>
                </h5>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-custom table-hover">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Student</th>
                                <th>Contact</th>
                                <th>Course</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (students.isEmpty()) {
                            %>
                            <tr>
                                <td colspan="5">
                                    <div class="empty-state">
                                        <div class="empty-state-icon">
                                            <i class="fas fa-user-slash"></i>
                                        </div>
                                        <h4>No Students Found</h4>
                                        <p class="mb-4">There are no students in the database yet.</p>
                                        <a href="create.jsp" class="btn btn-custom-primary">
                                            <i class="fas fa-user-plus me-2"></i> Add Your First Student
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <%
                                } else {
                                    for (Student student : students) {
                                        String initials = "";
                                        if (student.getFullname() != null && !student.getFullname().isEmpty()) {
                                            String[] names = student.getFullname().split(" ");
                                            if (names.length > 0) {
                                                initials = names[0].substring(0, 1).toUpperCase();
                                                if (names.length > 1) {
                                                    initials += names[names.length - 1].substring(0, 1).toUpperCase();
                                                }
                                            }
                                        }
                            %>
                            <tr>
                                <td>
                                    <span class="badge bg-secondary">#<%= student.getId() %></span>
                                </td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="student-avatar">
                                            <%= initials %>
                                        </div>
                                        <div>
                                            <strong><%= student.getFullname() %></strong><br>
                                            <small class="text-muted">Student ID: STU<%= String.format("%03d", student.getId()) %></small>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div>
                                        <i class="fas fa-envelope me-1 text-primary"></i>
                                        <a href="mailto:<%= student.getEmail() %>" class="text-decoration-none">
                                            <%= student.getEmail() %>
                                        </a>
                                    </div>
                                </td>
                                <td>
                                    <span class="course-badge">
                                        <i class="fas fa-book me-1"></i><%= student.getCourse() %>
                                    </span>
                                </td>
                                <td>
                                    <div class="action-buttons-small">
                                        <a href="details.jsp?id=<%= student.getId() %>" class="btn-action btn-view">
                                            <i class="fas fa-eye"></i> View
                                        </a>
                                        <a href="edit.jsp?id=<%= student.getId() %>" class="btn-action btn-edit">
                                            <i class="fas fa-edit"></i> Edit
                                        </a>
                                        <a href="../StudentServlet?action=delete&id=<%= student.getId() %>" 
                                           class="btn-action btn-delete"
                                           onclick="return confirm('Are you sure you want to delete <%= student.getFullname() %>?')">
                                            <i class="fas fa-trash"></i> Delete
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <%
                                    }
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
            
            <%
                if (!students.isEmpty()) {
            %>
            <div class="card-footer text-muted">
                <div class="row">
                    <div class="col-md-6">
                        Showing <strong><%= students.size() %></strong> student(s)
                    </div>
                    <div class="col-md-6 text-md-end">
                        <small>Last updated: <%= new java.util.Date() %></small>
                    </div>
                </div>
            </div>
            <%
                }
            %>
        </div>

        <!-- Quick Stats -->
        <div class="row mt-4">
            <div class="col-md-3">
                <div class="stats-card">
                    <div class="stats-value" id="computerScienceCount">0</div>
                    <div class="stats-label">Computer Science</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card">
                    <div class="stats-value" id="itCount">0</div>
                    <div class="stats-label">Information Technology</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card">
                    <div class="stats-value" id="engineeringCount">0</div>
                    <div class="stats-label">Engineering</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card">
                    <div class="stats-value" id="businessCount">0</div>
                    <div class="stats-label">Business</div>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <div class="footer">
            <p>
                &copy; 2025 Student Management System | 
                <a href="../index.jsp" class="text-decoration-none">Home</a> | 
                <a href="../dashboard.jsp" class="text-decoration-none">Dashboard</a>
            </p>
            <p class="text-muted">
                <i class="fas fa-database me-1"></i> Database: online_student_mangment_system_db
            </p>
        </div>
    </div>

    <!-- Bootstrap 5 JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Custom JavaScript -->
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            console.log('Student List page loaded');
            
            // Search functionality
            const searchInput = document.querySelector('.search-box');
            if (searchInput) {
                searchInput.addEventListener('keyup', function() {
                    const searchTerm = this.value.toLowerCase();
                    const rows = document.querySelectorAll('tbody tr');
                    
                    let visibleCount = 0;
                    rows.forEach(row => {
                        const text = row.textContent.toLowerCase();
                        const isVisible = text.includes(searchTerm);
                        row.style.display = isVisible ? '' : 'none';
                        if (isVisible) visibleCount++;
                    });
                    
                    // Update counter
                    const counter = document.querySelector('.badge.bg-light');
                    if (counter) {
                        counter.textContent = visibleCount + ' records';
                    }
                });
            }
            
            // Calculate course statistics
            function calculateCourseStats() {
                const rows = document.querySelectorAll('tbody tr');
                let csCount = 0, itCount = 0, engCount = 0, busCount = 0;
                
                rows.forEach(row => {
                    if (row.style.display !== 'none') {
                        const courseCell = row.cells[3];
                        if (courseCell) {
                            const courseText = courseCell.textContent.toLowerCase();
                            if (courseText.includes('computer science') || courseText.includes('cs')) {
                                csCount++;
                            } else if (courseText.includes('information technology') || courseText.includes('it')) {
                                itCount++;
                            } else if (courseText.includes('engineering') || courseText.includes('software')) {
                                engCount++;
                            } else if (courseText.includes('business') || courseText.includes('administration') || 
                                       courseText.includes('accounting') || courseText.includes('finance')) {
                                busCount++;
                            }
                        }
                    }
                });
                
                document.getElementById('computerScienceCount').textContent = csCount;
                document.getElementById('itCount').textContent = itCount;
                document.getElementById('engineeringCount').textContent = engCount;
                document.getElementById('businessCount').textContent = busCount;
            }
            
            // Initial calculation
            calculateCourseStats();
            
            // Recalculate when searching
            if (searchInput) {
                searchInput.addEventListener('keyup', calculateCourseStats);
            }
            
            // Auto-refresh page every 60 seconds (optional)
            // setTimeout(() => {
            //     window.location.reload();
            // }, 60000);
            
            // Print functionality
            document.querySelector('[onclick="window.print()"]').addEventListener('click', function() {
                window.print();
            });
        });
        
        // Confirmation for delete
        document.querySelectorAll('.btn-delete').forEach(button => {
            button.addEventListener('click', function(e) {
                const studentName = this.closest('tr').querySelector('strong').textContent;
                if (!confirm(`Are you sure you want to delete "${studentName}"? This action cannot be undone.`)) {
                    e.preventDefault();
                }
            });
        });
    </script>
</body>
</html>