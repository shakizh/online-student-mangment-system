<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Student</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
        }
        .container {
            max-width: 600px;
            margin: 30px auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #4CAF50 0%, #2E7D32 100%);
            color: white;
            padding: 25px 30px;
        }
        .header h1 {
            margin: 0;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .nav-links {
            margin-top: 15px;
        }
        .nav-links a {
            color: white;
            text-decoration: none;
            margin-right: 20px;
            padding: 8px 16px;
            border-radius: 5px;
            background: rgba(255,255,255,0.2);
            transition: background 0.3s;
        }
        .nav-links a:hover {
            background: rgba(255,255,255,0.3);
        }
        .form-container {
            padding: 40px;
        }
        .form-group {
            margin-bottom: 25px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #444;
        }
        input, select {
            width: 100%;
            padding: 14px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: border 0.3s;
            box-sizing: border-box;
        }
        input:focus, select:focus {
            border-color: #4CAF50;
            outline: none;
            box-shadow: 0 0 8px rgba(76, 175, 80, 0.3);
        }
        .form-row {
            display: flex;
            gap: 20px;
        }
        .form-row .form-group {
            flex: 1;
        }
        .btn {
            padding: 14px 30px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            text-decoration: none;
        }
        .btn-primary {
            background: #4CAF50;
            color: white;
            width: 100%;
        }
        .btn-primary:hover {
            background: #45a049;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.4);
        }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .btn-secondary:hover {
            background: #5a6268;
        }
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        .alert {
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 25px;
        }
        .alert-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .alert-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-user-plus"></i> Register New Student</h1>
            <div class="nav-links">
                <a href="list.jsp"><i class="fas fa-list"></i> View All Students</a>
                <a href="../dashboard.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                <a href="../index.jsp"><i class="fas fa-home"></i> Home</a>
            </div>
        </div>
        
        <div class="form-container">
            <%-- نمایش پیام موفقیت یا خطا --%>
            <%
                String success = request.getParameter("success");
                String error = request.getParameter("error");
                
                if (success != null && success.equals("1")) {
            %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> Student registered successfully!
            </div>
            <%
                } else if (error != null && error.equals("1")) {
            %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> Error registering student. Please try again.
            </div>
            <%
                }
            %>
            
            <form action="../StudentServlet" method="post">
                <div class="form-row">
                    <div class="form-group">
                        <label for="fullname"><i class="fas fa-user"></i> Full Name:</label>
                        <input type="text" id="fullname" name="fullname" required 
                               placeholder="Enter student's full name">
                    </div>
                    
                    <div class="form-group">
                        <label for="email"><i class="fas fa-envelope"></i> Email Address:</label>
                        <input type="email" id="email" name="email" required 
                               placeholder="student@example.com">
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="course"><i class="fas fa-book"></i> Course:</label>
                    <select id="course" name="course" required>
                        <option value="">Select a course</option>
                        <option value="Computer Science">Computer Science</option>
                        <option value="Information Technology">Information Technology</option>
                        <option value="Software Engineering">Software Engineering</option>
                        <option value="Data Science">Data Science</option>
                        <option value="Artificial Intelligence">Artificial Intelligence</option>
                        <option value="Cyber Security">Cyber Security</option>
                        <option value="Business Administration">Business Administration</option>
                        <option value="Accounting">Accounting</option>
                        <option value="Finance">Finance</option>
                    </select>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save"></i> Register Student
                    </button>
                    <a href="list.jsp" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // فرم والیدیشن سمت کلاینت
        document.querySelector('form').addEventListener('submit', function(e) {
            const fullname = document.getElementById('fullname').value.trim();
            const email = document.getElementById('email').value.trim();
            const course = document.getElementById('course').value;
            
            if (fullname.length < 3) {
                alert('Full name must be at least 3 characters long!');
                e.preventDefault();
                return false;
            }
            
            const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                alert('Please enter a valid email address!');
                e.preventDefault();
                return false;
            }
            
            if (!course) {
                alert('Please select a course!');
                e.preventDefault();
                return false;
            }
            
            return true;
        });
    </script>
</body>
</html>