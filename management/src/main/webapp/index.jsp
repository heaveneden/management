<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LifeGarden - 个人生活管理系统</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="main-page">
    <header class="header">
        <div class="container">
            <div class="header-content">
                <div class="logo">
                    <i class="fas fa-seedling"></i>
                    <h1>LifeGarden</h1>
                </div>
                <nav class="nav">
                    <ul class="nav-list">
                        <li class="nav-item"><a href="index.jsp" class="nav-link active"><i class="fas fa-home"></i> 首页</a></li>
                        <li class="nav-item"><a href="garden.jsp" class="nav-link"><i class="fas fa-palette"></i> 情绪花园</a></li>
                        <li class="nav-item"><a href="task.jsp" class="nav-link"><i class="fas fa-tasks"></i> 任务管理</a></li>
                        <li class="nav-item"><a href="sleep.jsp" class="nav-link"><i class="fas fa-moon"></i> 睡眠监测</a></li>
                        <li class="nav-item"><a href="diary.jsp" class="nav-link"><i class="fas fa-book"></i> 日记记录</a></li>
                    </ul>
                </nav>
                <div class="user-info">
                    <span class="welcome">欢迎，${sessionScope.user.username}</span>
                    <a href="LoginServlet?action=logout" class="btn btn-outline"><i class="fas fa-sign-out-alt"></i> 退出</a>
                </div>
            </div>
        </div>
    </header>
    
    <main class="main">
        <div class="container">
            <section class="dashboard">
                <div class="dashboard-header">
                    <h2>我的生活花园</h2>
                    <p>精心照料您生活的每一个角落</p>
                </div>
                
                <div class="dashboard-grid">
                    <div class="card card-garden">
                        <div class="card-content">
                            <div class="card-icon">
                                <i class="fas fa-palette"></i>
                            </div>
                            <div class="card-info">
                                <h3>情绪花园</h3>
                                <p>3D可视化您的情绪变化</p>
                            </div>
                            <a href="garden.jsp" class="card-link">
                                <i class="fas fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>
                    
                    <div class="card card-task">
                        <div class="card-content">
                            <div class="card-icon">
                                <i class="fas fa-tasks"></i>
                            </div>
                            <div class="card-info">
                                <h3>任务管理</h3>
                                <p>高效管理您的待办事项</p>
                            </div>
                            <a href="task.jsp" class="card-link">
                                <i class="fas fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>
                    
                    <div class="card card-sleep">
                        <div class="card-content">
                            <div class="card-icon">
                                <i class="fas fa-moon"></i>
                            </div>
                            <div class="card-info">
                                <h3>睡眠监测</h3>
                                <p>追踪您的睡眠质量</p>
                            </div>
                            <a href="sleep.jsp" class="card-link">
                                <i class="fas fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>
                    
                    <div class="card card-diary">
                        <div class="card-content">
                            <div class="card-icon">
                                <i class="fas fa-book"></i>
                            </div>
                            <div class="card-info">
                                <h3>日记记录</h3>
                                <p>记录生活的美好瞬间</p>
                            </div>
                            <a href="diary.jsp" class="card-link">
                                <i class="fas fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </section>
            
            <section class="stats">
                <div class="stats-grid">
                    <div class="stat-item">
                        <div class="stat-icon">
                            <i class="fas fa-check-circle"></i>
                        </div>
                        <div class="stat-content">
                            <h4>今日完成</h4>
                            <p class="stat-number">0</p>
                        </div>
                    </div>
                    
                    <div class="stat-item">
                        <div class="stat-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <div class="stat-content">
                            <h4>待办任务</h4>
                            <p class="stat-number">0</p>
                        </div>
                    </div>
                    
                    <div class="stat-item">
                        <div class="stat-icon">
                            <i class="fas fa-star"></i>
                        </div>
                        <div class="stat-content">
                            <h4>睡眠质量</h4>
                            <p class="stat-number">0h</p>
                        </div>
                    </div>
                    
                    <div class="stat-item">
                        <div class="stat-icon">
                            <i class="fas fa-smile"></i>
                        </div>
                        <div class="stat-content">
                            <h4>今日心情</h4>
                            <p class="stat-number">未记录</p>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </main>
    
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <p>&copy; 2026 LifeGarden. 您的个人生活管理花园</p>
            </div>
        </div>
    </footer>
</body>
</html>