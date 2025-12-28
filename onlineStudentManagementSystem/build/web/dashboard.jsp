<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // چێکی session
    HttpSession userSession = request.getSession(false);
    if (userSession == null || userSession.getAttribute("user") == null) {
        response.sendRedirect("auth/login.jsp");
        return;
    }
    
    String userEmail = (String) userSession.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Student Management System</title>
    <style>
        :root {
            --primary: #4CAF50;
            --secondary: #2196F3;
            --warning: #FF9800;
            --danger: #F44336;
            --dark: #333;
            --light: #f8f9fa;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fa;
            display: flex;
            min-height: 100vh;
        }
        
        /* Sidebar */
        .sidebar {
            width: 250px;
            background: white;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
            padding: 20px 0;
            position: fixed;
            height: 100vh;
        }
        
        .sidebar-header {
            text-align: center;
            padding: 20px;
            border-bottom: 1px solid #eee;
        }
        
        .sidebar-header h2 {
            color: var(--primary);
            margin-bottom: 10px;
        }
        
        .sidebar-menu {
            list-style: none;
            padding: 20px 0;
        }
        
        .sidebar-menu li {
            padding: 0;
        }
        
        .sidebar-menu a {
            display: flex;
            align-items: center;
            padding: 15px 25px;
            color: #555;
            text-decoration: none;
            transition: all 0.3s;
            border-left: 4px solid transparent;
        }
        
        .sidebar-menu a:hover {
            background: #f0f7ff;
            color: var(--secondary);
            border-left-color: var(--secondary);
        }
        
        .sidebar-menu i {
            width: 25px;
            margin-right: 10px;
        }
        
        /* Main Content */
        .main-content {
            flex: 1;
            margin-left: 250px;
            padding: 20px;
        }
        
        .topbar {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        .welcome-message h1 {
            color: var(--dark);
            font-size: 24px;
            margin-bottom: 5px;
        }
        
        .welcome-message p {
            color: #666;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .user-avatar {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, var(--secondary), var(--primary));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 20px;
        }
        
        /* Stats Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }
        
        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            transition: transform 0.3s;
            border-top: 5px solid;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
        }
        
        .stat-card.students { border-top-color: var(--primary); }
        .stat-card.courses { border-top-color: var(--secondary); }
        .stat-card.users { border-top-color: var(--warning); }
        .stat-card.grades { border-top-color: var(--danger); }
        
        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: white;
            margin-bottom: 15px;
        }
        
        .stat-card.students .stat-icon { background: var(--primary); }
        .stat-card.courses .stat-icon { background: var(--secondary); }
        .stat-card.users .stat-icon { background: var(--warning); }
        .stat-card.grades .stat-icon { background: var(--danger); }
        
        .stat-value {
            font-size: 32px;
            font-weight: bold;
            margin: 10px 0;
            color: var(--dark);
        }
        
        .stat-label {
            color: #666;
            font-size: 16px;
        }
        
        /* Quick Actions */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-top: 30px;
        }
        
        .action-btn {
            background: white;
            padding: 25px 20px;
            border-radius: 10px;
            text-decoration: none;
            color: var(--dark);
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: all 0.3s;
            border: 2px solid transparent;
        }
        
        .action-btn:hover {
            transform: translateY(-3px);
            border-color: var(--secondary);
            box-shadow: 0 8px 25px rgba(33, 150, 243, 0.15);
        }
        
        .action-btn i {
            font-size: 32px;
            color: var(--secondary);
            margin-bottom: 15px;
            display: block;
        }
        
        /* Recent Activity */
        .recent-activity {
            background: white;
            padding: 25px;
            border-radius: 10px;
            margin-top: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }
        
        .activity-list {
            list-style: none;
            margin-top: 20px;
        }
        
        .activity-item {
            padding: 15px 0;
            border-bottom: 1px solid #eee;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .activity-item:last-child {
            border-bottom: none;
        }
        
        .activity-icon {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }
        
        .activity-content {
            flex: 1;
        }
        
        .activity-time {
            color: #999;
            font-size: 14px;
            margin-top: 5px;
        }
        
        /* Logout Button */
        .logout-btn {
            display: inline-block;
            padding: 10px 20px;
            background: var(--danger);
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: background 0.3s;
        }
        
        .logout-btn:hover {
            background: #d32f2f;
        }
        
        /* Responsive */
        @media (max-width: 1024px) {
            .sidebar {
                width: 70px;
            }
            .sidebar-header h2, .sidebar-menu span {
                display: none;
            }
            .main-content {
                margin-left: 70px;
            }
            .sidebar-menu a {
                justify-content: center;
                padding: 15px;
            }
            .sidebar-menu i {
                margin-right: 0;
            }
        }
        
        @media (max-width: 768px) {
            .stats-grid {
                grid-template-columns: 1fr;
            }
            .quick-actions {
                grid-template-columns: 1fr;
            }
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <div class="sidebar-header">
            <h2><i class="fas fa-graduation-cap"></i> SMS</h2>
            <div style="font-size: 12px; color: #666;">Student Management</div>
        </div>
        
        <ul class="sidebar-menu">
            <li><a href="dashboard.jsp" class="active"><i class="fas fa-tachometer-alt"></i> <span>Dashboard</span></a></li>
            <li><a href="student/list.jsp"><i class="fas fa-user-graduate"></i> <span>Students</span></a></li>
            <li><a href="#"><i class="fas fa-book-open"></i> <span>Courses</span></a></li>
            <li><a href="#"><i class="fas fa-chart-bar"></i> <span>Grades</span></a></li>
            <li><a href="#"><i class="fas fa-clipboard-check"></i> <span>Attendance</span></a></li>
            <li><a href="#"><i class="fas fa-cog"></i> <span>Settings</span></a></li>
        </ul>
        
        <div style="padding: 20px; position: absolute; bottom: 20px; width: 100%;">
            <div style="background: #f8f9fa; padding: 15px; border-radius: 8px; text-align: center;">
                <div class="user-avatar" style="margin: 0 auto 10px; width: 40px; height: 40px; font-size: 16px;">
                    <%= userEmail.substring(0, 1).toUpperCase() %>
                </div>
                <div style="font-size: 14px; color: #666;"><%= userEmail %></div>
                <a href="auth/logout.jsp" class="logout-btn" style="display: block; margin-top: 10px; padding: 8px; font-size: 14px;">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </div>
    
    <!-- Main Content -->
    <div class="main-content">
        <!-- Topbar -->
        <div class="topbar">
            <div class="welcome-message">
                <h1>Welcome back, <%= userEmail %>!</h1>
                <p>Here's what's happening with your system today.</p>
            </div>
            <div class="user-info">
                <div style="text-align: right;">
                    <div style="font-weight: bold;"><%= userEmail %></div>
                    <div style="font-size: 14px; color: #666;">Administrator</div>
                </div>
                <div class="user-avatar">
                    <%= userEmail.substring(0, 1).toUpperCase() %>
                </div>
            </div>
        </div>
        
        <!-- Stats Cards -->
        <div class="stats-grid">
            <div class="stat-card students">
                <div class="stat-icon">
                    <i class="fas fa-user-graduate"></i>
                </div>
                <div class="stat-value">45</div>
                <div class="stat-label">Total Students</div>
                <div style="color: var(--primary); font-size: 14px; margin-top: 10px;">
                    <i class="fas fa-arrow-up"></i> 12% from last month
                </div>
            </div>
            
            <div class="stat-card courses">
                <div class="stat-icon">
                    <i class="fas fa-book-open"></i>
                </div>
                <div class="stat-value">15</div>
                <div class="stat-label">Active Courses</div>
                <div style="color: var(--secondary); font-size: 14px; margin-top: 10px;">
                    <i class="fas fa-plus"></i> 3 new this month
                </div>
            </div>
            
            <div class="stat-card users">
                <div class="stat-icon">
                    <i class="fas fa-users"></i>
                </div>
                <div class="stat-value">8</div>
                <div class="stat-label">System Users</div>
                <div style="color: var(--warning); font-size: 14px; margin-top: 10px;">
                    <i class="fas fa-user-plus"></i> 1 new user
                </div>
            </div>
            
            <div class="stat-card grades">
                <div class="stat-icon">
                    <i class="fas fa-chart-bar"></i>
                </div>
                <div class="stat-value">92%</div>
                <div class="stat-label">Average Grade</div>
                <div style="color: var(--danger); font-size: 14px; margin-top: 10px;">
                    <i class="fas fa-arrow-up"></i> 5% improvement
                </div>
            </div>
        </div>
        
        <!-- Quick Actions -->
        <h2 style="color: var(--dark); margin: 30px 0 20px 0;">Quick Actions</h2>
        <div class="quick-actions">
            <a href="student/create.jsp" class="action-btn">
                <i class="fas fa-user-plus"></i>
                <div>Add New Student</div>
            </a>
            <a href="student/list.jsp" class="action-btn">
                <i class="fas fa-list"></i>
                <div>View All Students</div>
            </a>
            <a href="#" class="action-btn">
                <i class="fas fa-file-export"></i>
                <div>Generate Report</div>
            </a>
            <a href="#" class="action-btn">
                <i class="fas fa-chart-pie"></i>
                <div>View Analytics</div>
            </a>
        </div>
        
        <!-- Recent Activity -->
        <div class="recent-activity">
            <h2 style="color: var(--dark); margin-bottom: 20px;">
                <i class="fas fa-history"></i> Recent Activities
            </h2>
            <ul class="activity-list">
                <li class="activity-item">
                    <div class="activity-icon" style="background: var(--primary);">
                        <i class="fas fa-user-plus"></i>
                    </div>
                    <div class="activity-content">
                        <strong>New student registered</strong>
                        <div>Ahmed Mohammed enrolled in Computer Science</div>
                        <div class="activity-time">2 hours ago</div>
                    </div>
                </li>
                <li class="activity-item">
                    <div class="activity-icon" style="background: var(--secondary);">
                        <i class="fas fa-edit"></i>
                    </div>
                    <div class="activity-content">
                        <strong>Student profile updated</strong>
                        <div>Sarah Ali's information was modified</div>
                        <div class="activity-time">5 hours ago</div>
                    </div>
                </li>
                <li class="activity-item">
                    <div class="activity-icon" style="background: var(--warning);">
                        <i class="fas fa-chart-bar"></i>
                    </div>
                    <div class="activity-content">
                        <strong>Grades updated</strong>
                        <div>Midterm grades for Software Engineering course</div>
                        <div class="activity-time">Yesterday</div>
                    </div>
                </li>
                <li class="activity-item">
                    <div class="activity-icon" style="background: var(--danger);">
                        <i class="fas fa-user-times"></i>
                    </div>
                    <div class="activity-content">
                        <strong>Student deleted</strong>
                        <div>Omar Hassan was removed from the system</div>
                        <div class="activity-time">2 days ago</div>
                    </div>
                </li>
            </ul>
        </div>
    </div>
    
    <script>
        // Update time every minute
        function updateTime() {
            const now = new Date();
            document.querySelectorAll('.activity-time').forEach(el => {
                if (el.textContent.includes('hours ago')) {
                    // Just for demo - in real app, calculate actual time
                }
            });
        }
        
        // Auto-refresh dashboard every 30 seconds
        setInterval(() => {
            console.log('Dashboard auto-refresh at ' + new Date().toLocaleTimeString());
        }, 30000);
        
        // Welcome message based on time
        window.onload = function() {
            const hour = new Date().getHours();
            let greeting;
            
            if (hour < 12) greeting = "Good Morning";
            else if (hour < 18) greeting = "Good Afternoon";
            else greeting = "Good Evening";
            
            const welcome = document.querySelector('.welcome-message h1');
            if (welcome) {
                welcome.innerHTML = greeting + ", " + "<%= userEmail %>!";
            }
        };
    </script>
</body>
</html>