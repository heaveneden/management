<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LifeGarden - 登录</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="login-page">
    <div class="login-container">
        <div class="login-content">
            <div class="login-header">
                <div class="logo">
                    <i class="fas fa-seedling"></i>
                    <h1>LifeGarden</h1>
                </div>
                <p class="tagline">您的个人生活管理花园</p>
            </div>
            
            <form action="LoginServlet" method="post" class="login-form">
                <input type="hidden" name="action" value="login">
                
                <div class="form-group">
                    <label for="username" class="form-label">
                        <i class="fas fa-user"></i>
                        <span>用户名</span>
                    </label>
                    <input type="text" id="username" name="username" class="form-input" placeholder="请输入用户名" required>
                </div>
                
                <div class="form-group">
                    <label for="password" class="form-label">
                        <i class="fas fa-lock"></i>
                        <span>密码</span>
                    </label>
                    <input type="password" id="password" name="password" class="form-input" placeholder="请输入密码" required>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-sign-in-alt"></i>
                        登录
                    </button>
                </div>
            </form>
            
            <div class="register-section">
                <p>还没有账号？<a href="javascript:void(0)" onclick="showRegisterForm()">立即注册</a></p>
            </div>
        </div>
        
        <div class="register-content" style="display: none;">
            <div class="login-header">
                <div class="logo">
                    <i class="fas fa-seedling"></i>
                    <h1>LifeGarden</h1>
                </div>
                <p class="tagline">创建您的个人生活管理花园</p>
            </div>
            
            <form action="LoginServlet" method="post" class="login-form">
                <input type="hidden" name="action" value="register">
                
                <div class="form-group">
                    <label for="reg-username" class="form-label">
                        <i class="fas fa-user-plus"></i>
                        <span>用户名</span>
                    </label>
                    <input type="text" id="reg-username" name="username" class="form-input" placeholder="请输入用户名" required>
                </div>
                
                <div class="form-group">
                    <label for="reg-password" class="form-label">
                        <i class="fas fa-lock"></i>
                        <span>密码</span>
                    </label>
                    <input type="password" id="reg-password" name="password" class="form-input" placeholder="请输入密码" required>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-user-check"></i>
                        注册
                    </button>
                </div>
            </form>
            
            <div class="register-section">
                <p>已有账号？<a href="javascript:void(0)" onclick="showLoginForm()">返回登录</a></p>
            </div>
        </div>
    </div>
    
    <script>
        function showRegisterForm() {
            document.querySelector('.login-content').style.display = 'none';
            document.querySelector('.register-content').style.display = 'block';
        }
        
        function showLoginForm() {
            document.querySelector('.register-content').style.display = 'none';
            document.querySelector('.login-content').style.display = 'block';
        }
    </script>
</body>
</html>