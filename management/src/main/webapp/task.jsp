<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LifeGarden - 任务管理</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="task-page">
    <header class="header">
        <div class="container">
            <div class="header-content">
                <div class="logo">
                    <i class="fas fa-seedling"></i>
                    <h1>LifeGarden</h1>
                </div>
                <nav class="nav">
                    <ul class="nav-list">
                        <li class="nav-item"><a href="index.jsp" class="nav-link"><i class="fas fa-home"></i> 首页</a></li>
                        <li class="nav-item"><a href="garden.jsp" class="nav-link"><i class="fas fa-palette"></i> 情绪花园</a></li>
                        <li class="nav-item"><a href="task.jsp" class="nav-link active"><i class="fas fa-tasks"></i> 任务管理</a></li>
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
            <section class="task-section">
                <div class="task-header">
                    <h2>任务管理</h2>
                    <p>高效管理您的待办事项</p>
                    <button id="addTaskBtn" class="btn btn-primary">
                        <i class="fas fa-plus"></i>
                        添加任务
                    </button>
                </div>
                
                <div class="task-controls">
                    <div class="filter-group">
                        <label for="statusFilter" class="filter-label">状态筛选：</label>
                        <select id="statusFilter" class="select-control">
                            <option value="all">全部</option>
                            <option value="pending">未完成</option>
                            <option value="completed">已完成</option>
                        </select>
                    </div>
                    
                    <div class="filter-group">
                        <label for="priorityFilter" class="filter-label">优先级：</label>
                        <select id="priorityFilter" class="select-control">
                            <option value="all">全部</option>
                            <option value="high">高</option>
                            <option value="medium">中</option>
                            <option value="low">低</option>
                        </select>
                    </div>
                </div>
                
                <div class="task-container">
                    <div class="task-list">
                        <!-- 任务列表将通过JavaScript动态加载 -->
                        <div class="loading">
                            <i class="fas fa-spinner fa-spin"></i>
                            <p>加载任务中...</p>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </main>
    
    <!-- 添加/编辑任务模态框 -->
    <div id="taskModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3 id="modalTitle">添加任务</h3>
                <button class="close-btn" id="closeModal">&times;</button>
            </div>
            <form id="taskForm" action="TaskServlet" method="post">
                <input type="hidden" id="taskId" name="tid">
                <input type="hidden" name="action" id="formAction" value="add">
                
                <div class="form-group">
                    <label for="taskTitle" class="form-label">任务标题</label>
                    <input type="text" id="taskTitle" name="title" class="form-input" placeholder="请输入任务标题" required>
                </div>
                
                <div class="form-group">
                    <label for="taskDeadline" class="form-label">截止时间</label>
                    <input type="datetime-local" id="taskDeadline" name="deadline" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label for="taskPriority" class="form-label">优先级</label>
                    <select id="taskPriority" name="priority" class="select-control" required>
                        <option value="high">高</option>
                        <option value="medium">中</option>
                        <option value="low">低</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="taskStatus" class="form-label">状态</label>
                    <select id="taskStatus" name="status" class="select-control" required>
                        <option value="pending">未完成</option>
                        <option value="completed">已完成</option>
                    </select>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">保存任务</button>
                    <button type="button" class="btn btn-outline" id="cancelBtn">取消</button>
                </div>
            </form>
        </div>
    </div>
    
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <p>&copy; 2026 LifeGarden. 您的个人生活管理花园</p>
            </div>
        </div>
    </footer>
    
    <script src="js/task.js"></script>
</body>
</html>