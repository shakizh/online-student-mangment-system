<%@page import="model.Student"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // گرفتن دانشجو بر اساس ID
    String idParam = request.getParameter("id");
    Student student = null;
    
    if (idParam != null && !idParam.isEmpty()) {
        try {
            int id = Integer.parseInt(idParam);
            student = model.StudentDAO.getStudentById(id);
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
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Details - <%= student.getFullname() %></title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #a1c4fd 0%, #c2e9fb 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
        }
        .container {
            max-width: 900px;
            margin: 30px auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.15);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #2196F3 0%, #0D47A1 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        .header h1 {
            margin: 0 0 10px 0;
            font-size: 28px;
        }
        .student-id {
            background: rgba(255,255,255,0.2);
            display: inline-block;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 14px;
            margin-top: 10px;
        }
        .content {
            padding: 40px;
            display: grid;
            grid-template-columns: 1fr 2fr;
            gap: 30px;
        }
        .profile-section {
            text-align: center;
        }
        .avatar {
            width: 180px;
            height: 180px;
            background: linear-gradient(135deg, #2196F3, #0D47A1);
            border-radius: 50%;
            margin: 0 auto 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 60px;
            color: white;
            box-shadow: 0 10px 25px rgba(33, 150, 243, 0.3);
        }
        .info-section {
            background: #f8f9fa;
            padding: 30px;
            border-radius: 15px;
        }
        .info-item {
            margin-bottom: 25px;
            padding-bottom: 25px;
            border-bottom: 1px solid #e9ecef;
        }
        .info-item:last-child {
            margin-bottom: 0;
            padding-bottom: 0;
            border-bottom: none;
        }
        .info-label {
            font-weight: 600;
            color: #495057;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .info-value {
            font-size: 18px;
            color: #212529;
            padding-left: 25px;
        }
        .actions {
            padding: 30px;
            background: #f8f9fa;
            border-top: 1px solid #e9ecef;
            display: flex;
            justify-content: center;
            gap: 15px;
        }
        .btn {
            padding: 12px 25px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: bold;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }
        .btn-edit {
            background: #ff9800;
            color: white;
        }
        .btn-edit:hover {
            background: #f57c00;
            transform: translateY(-3px);
            box-shadow: 0 7px 20px rgba(255, 152, 0, 0.3);
        }
        .btn-list {
            background: #6c757d;
            color: white;
        }
        .btn-list:hover {
            background: #5a6268;
        }
        .btn-delete {
            background: #dc3545;
            color: white;
        }
        .btn-delete:hover {
            background: #c82333;
        }
        .nav-links {
            position: absolute;
            top: 20px;
            right: 20px;
        }
        .nav-links a {
            color: white;
            text-decoration: none;
            margin-left: 15px;
            padding: 8px 16px;
            border-radius: 5px;
            background: rgba(255,255,255,0.2);
            transition: background 0.3s;
        }
        .nav-links a:hover {
            background: rgba(255,255,255,0.3);
        }
        .stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
            margin-top: 30px;
        }
        .stat-card {
            background: white;
            padding: 15px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        .stat-value {
            font-size: 24px;
            font-weight: bold;
            color: #2196F3;
        }
        .stat-label {
            font-size: 14px;
            color: #6c757d;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-user-graduate"></i> Student Details</h1>
            <div class="student-id">ID: <%= student.getId() %></div>
            
            <div class="nav-links">
                <a href="list.jsp"><i class="fas fa-list"></i> All Students</a>
                <a href="../dashboard.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                <a href="../index.jsp"><i class="fas fa-home"></i> Home</a>
            </div>
        </div>
        
        <div class="content">
            <div class="profile-section">
                <div class="avatar">
                    <i class="fas fa-user-graduate"></i>
                </div>
                <h2 style="color: #2196F3; margin-bottom: 5px;"><%= student.getFullname() %></h2>
                <p style="color: #6c757d; margin-bottom: 20px;"><%= student.getCourse() %> Student</p>
                
                <div class="stats">
                    <div class="stat-card">
                        <div class="stat-value">A</div>
                        <div class="stat-label">Grade</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-value">95%</div>
                        <div class="stat-label">Attendance</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-value">12</div>
                        <div class="stat-label">Courses</div>
                    </div>
                </div>
            </div>
            
            <div class="info-section">
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-id-card"></i> Personal Information
                    </div>
                    <div class="info-value">
                        <strong>Full Name:</strong> <%= student.getFullname() %><br>
                        <strong>Student ID:</strong> STU<%= String.format("%03d", student.getId()) %><br>
                        <strong>Email:</strong> <%= student.getEmail() %><br>
                        <strong>Course:</strong> <%= student.getCourse() %>
                    </div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-calendar-alt"></i> Academic Information
                    </div>
                    <div class="info-value">
                        <strong>Enrollment Date:</strong> 2024-09-01<br>
                        <strong>Expected Graduation:</strong> 2028-06-30<br>
                        <strong>Current Semester:</strong> 2nd<br>
                        <strong>Academic Status:</strong> Active
                    </div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-chart-line"></i> Performance
                    </div>
                    <div class="info-value">
                        <strong>Overall GPA:</strong> 3.8/4.0<br>
                        <strong>Completed Credits:</strong> 45/120<br>
                        <strong>Last Semester GPA:</strong> 3.9<br>
                        <strong>Class Rank:</strong> Top 15%
                    </div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-info-circle"></i> Additional Details
                    </div>
                    <div class="info-value">
                        <strong>Contact Number:</strong> +964 XXX XXX XXXX<br>
                        <strong>Emergency Contact:</strong> Parent (+964 XXX XXX XXXX)<br>
                        <strong>Address:</strong> Erbil, Kurdistan Region, Iraq<br>
                        <strong>Registration Status:</strong> Verified
                    </div>
                </div>
            </div>
        </div>
        
        <div class="actions">
            <a href="edit.jsp?id=<%= student.getId() %>" class="btn btn-edit">
                <i class="fas fa-edit"></i> Edit Profile
            </a>
            <a href="list.jsp" class="btn btn-list">
                <i class="fas fa-list"></i> Back to List
            </a>
            <a href="../StudentServlet?action=delete&id=<%= student.getId() %>" 
               class="btn btn-delete"
               onclick="return confirm('Are you sure you want to delete this student? This action cannot be undone.');">
                <i class="fas fa-trash"></i> Delete Student
            </a>
        </div>
    </div>
</body>
</html>