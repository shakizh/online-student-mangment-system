<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Student Management System</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            margin: 0;
            padding: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            color: white;
        }
        
        .container {
            max-width: 1200px;
            width: 90%;
            background-color: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.3);
            margin: 30px auto;
            color: #333;
        }
        
        .header {
            text-align: center;
            margin-bottom: 40px;
        }
        
        .header h1 {
            color: #2575fc;
            font-size: 2.8em;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
        }
        
        .header p {
            color: #666;
            font-size: 1.2em;
            max-width: 800px;
            margin: 0 auto;
            line-height: 1.6;
        }
        
        .modules-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-top: 30px;
        }
        
        .module-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            border-left: 5px solid #4CAF50;
        }
        
        .module-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }
        
        .module-card h3 {
            color: #2575fc;
            margin-top: 0;
            font-size: 1.5em;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .module-card ul {
            list-style: none;
            padding-left: 0;
            margin: 20px 0;
        }
        
        .module-card li {
            padding: 8px 0;
            border-bottom: 1px solid #eee;
        }
        
        .module-card li:last-child {
            border-bottom: none;
        }
        
        .module-card a {
            color: #4CAF50;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }
        
        .module-card a:hover {
            color: #2575fc;
            text-decoration: underline;
        }
        
        .auth-section {
            background: #f8f9fa;
            padding: 30px;
            border-radius: 15px;
            margin-top: 40px;
            text-align: center;
            border-top: 3px solid #4CAF50;
        }
        
        .auth-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 20px;
        }
        
        .btn {
            padding: 14px 32px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: bold;
            font-size: 1.1em;
            transition: all 0.3s ease;
            display: inline-block;
        }
        
        .btn-login {
            background: #4CAF50;
            color: white;
        }
        
        .btn-login:hover {
            background: #45a049;
            transform: scale(1.05);
        }
        
        .btn-register {
            background: #2575fc;
            color: white;
        }
        
        .btn-register:hover {
            background: #1c6ae4;
            transform: scale(1.05);
        }
        
        .btn-dashboard {
            background: #ff9800;
            color: white;
            margin-top: 15px;
        }
        
        .btn-dashboard:hover {
            background: #e68900;
        }
        
        .footer {
            text-align: center;
            margin-top: 50px;
            color: rgba(255, 255, 255, 0.8);
            font-size: 0.9em;
        }
        
        .system-info {
            background: linear-gradient(135deg, #4CAF50, #2575fc);
            color: white;
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
            text-align: center;
        }
        
        .info-item {
            display: inline-block;
            margin: 0 20px;
            font-size: 1.1em;
        }
        
        .info-item i {
            margin-right: 8px;
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 20px;
                width: 95%;
            }
            
            .auth-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .btn {
                width: 100%;
                text-align: center;
            }
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-graduation-cap"></i> Online Student Management System</h1>
            <p>Centralized platform for managing student records, academic progress, attendance, and administrative operations efficiently and securely.</p>
        </div>
        
        <div class="system-info">
            <div class="info-item">
                <i class="fas fa-users"></i> Multi-User System
            </div>
            <div class="info-item">
                <i class="fas fa-database"></i> Secure Database
            </div>
            <div class="info-item">
                <i class="fas fa-chart-line"></i> Real-Time Analytics
            </div>
            <div class="info-item">
                <i class="fas fa-mobile-alt"></i> Responsive Design
            </div>
        </div>
        
        <div class="auth-section">
            <h2 style="color: #2575fc; margin-top: 0;">Get Started</h2>
            <p>Login to access the full system or register for a new account</p>
            <div class="auth-buttons">
                <a href="auth/login.jsp" class="btn btn-login">
                    <i class="fas fa-sign-in-alt"></i> Login
                </a>
                <a href="auth/register.jsp" class="btn btn-register">
                    <i class="fas fa-user-plus"></i> Register
                </a>
            </div>
            <a href="dashboard.jsp" class="btn btn-dashboard">
                <i class="fas fa-tachometer-alt"></i> Go to Dashboard
            </a>
        </div>
        
        <div class="modules-grid">
            <!-- Authentication Module -->
            <div class="module-card">
                <h3><i class="fas fa-key"></i> Authentication Module</h3>
                <ul>
                    <li><a href="auth/login.jsp"><i class="fas fa-sign-in-alt"></i> User Login</a></li>
                    <li><a href="auth/register.jsp"><i class="fas fa-user-plus"></i> New Registration</a></li>
                    <li><a href="dashboard.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard Access</a></li>
                    <li><a href="#"><i class="fas fa-user-cog"></i> Profile Management</a></li>
                </ul>
            </div>
            
            <!-- Students Module -->
            <div class="module-card">
                <h3><i class="fas fa-user-graduate"></i> Students Module (CRUD)</h3>
                <ul>
                    <li><a href="student/list.jsp"><i class="fas fa-list"></i> View All Students</a></li>
                    <li><a href="student/create.jsp"><i class="fas fa-user-plus"></i> Register New Student</a></li>
                    <li><a href="student/details.jsp?id=1"><i class="fas fa-info-circle"></i> Student Details</a></li>
                    <li><a href="student/edit.jsp?id=1"><i class="fas fa-edit"></i> Edit Student Profile</a></li>
                </ul>
            </div>
            
            <!-- Courses Module -->
            <div class="module-card">
                <h3><i class="fas fa-book-open"></i> Courses Module</h3>
                <ul>
                    <li><a href="#"><i class="fas fa-list"></i> View All Courses</a></li>
                    <li><a href="#"><i class="fas fa-plus-circle"></i> Create New Course</a></li>
                    <li><a href="#"><i class="fas fa-link"></i> Course-Student Matching</a></li>
                    <li><a href="#"><i class="fas fa-calendar-alt"></i> Course Schedule</a></li>
                </ul>
            </div>
            
            <!-- Grades Module -->
            <div class="module-card">
                <h3><i class="fas fa-chart-bar"></i> Grades Module</h3>
                <ul>
                    <li><a href="#"><i class="fas fa-eye"></i> View All Grades</a></li>
                    <li><a href="#"><i class="fas fa-edit"></i> Enter/Edit Grades</a></li>
                    <li><a href="#"><i class="fas fa-print"></i> Grade Reports</a></li>
                    <li><a href="#"><i class="fas fa-chart-pie"></i> Grade Analytics</a></li>
                </ul>
            </div>
            
            <!-- Attendance Module -->
            <div class="module-card">
                <h3><i class="fas fa-clipboard-check"></i> Attendance Module</h3>
                <ul>
                    <li><a href="#"><i class="fas fa-calendar-check"></i> View Attendance</a></li>
                    <li><a href="#"><i class="fas fa-user-check"></i> Record Attendance</a></li>
                    <li><a href="#"><i class="fas fa-chart-line"></i> Attendance Reports</a></li>
                    <li><a href="#"><i class="fas fa-bell"></i> Notifications</a></li>
                </ul>
            </div>
            
            <!-- Administrative Module -->
            <div class="module-card">
                <h3><i class="fas fa-cogs"></i> Administrative Tools</h3>
                <ul>
                    <li><a href="#"><i class="fas fa-database"></i> Database Management</a></li>
                    <li><a href="#"><i class="fas fa-file-export"></i> Data Export/Import</a></li>
                    <li><a href="#"><i class="fas fa-user-shield"></i> User Permissions</a></li>
                    <li><a href="#"><i class="fas fa-history"></i> System Logs</a></li>
                </ul>
            </div>
        </div>
        
        <div style="margin-top: 40px; text-align: center; padding: 20px; background: #f8f9fa; border-radius: 10px;">
            <h3 style="color: #2575fc;">Quick Stats</h3>
            <div style="display: flex; justify-content: center; gap: 30px; flex-wrap: wrap; margin-top: 20px;">
                <div style="text-align: center;">
                    <div style="font-size: 2em; color: #4CAF50; font-weight: bold;">150+</div>
                    <div>Students</div>
                </div>
                <div style="text-align: center;">
                    <div style="font-size: 2em; color: #2575fc; font-weight: bold;">25+</div>
                    <div>Courses</div>
                </div>
                <div style="text-align: center;">
                    <div style="font-size: 2em; color: #ff9800; font-weight: bold;">98%</div>
                    <div>System Uptime</div>
                </div>
                <div style="text-align: center;">
                    <div style="font-size: 2em; color: #9c27b0; font-weight: bold;">24/7</div>
                    <div>Support</div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="footer">
        <p>© 2025 Student Management System | Built with Java MVC | Enterprise Programming Project</p>
        <p>For technical support: support@studentmanagement.edu | Contact: +964 XXX XXX XXXX</p>
    </div>
    
    <script>
        // Add hover effect to cards
        document.querySelectorAll('.module-card').forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.borderLeftColor = '#ff9800';
            });
            
            card.addEventListener('mouseleave', function() {
                this.style.borderLeftColor = '#4CAF50';
            });
        });
        
        // Simple greeting based on time of day
        window.onload = function() {
            const hour = new Date().getHours();
            let greeting;
            
            if (hour < 12) greeting = "Good Morning!";
            else if (hour < 18) greeting = "Good Afternoon!";
            else greeting = "Good Evening!";
            
            // You can use this greeting later if needed
            console.log(greeting + " Welcome to Student Management System");
        };
    </script>
</body>
</html>