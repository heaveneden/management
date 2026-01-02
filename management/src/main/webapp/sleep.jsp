<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LifeGarden - 睡眠监测</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="sleep-page">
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
                        <li class="nav-item"><a href="task.jsp" class="nav-link"><i class="fas fa-tasks"></i> 任务管理</a></li>
                        <li class="nav-item"><a href="sleep.jsp" class="nav-link active"><i class="fas fa-moon"></i> 睡眠监测</a></li>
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
            <section class="sleep-section">
                <div class="sleep-header">
                    <h2>睡眠监测</h2>
                    <p>追踪您的睡眠质量，保持健康生活</p>
                    <button id="addSleepBtn" class="btn btn-primary">
                        <i class="fas fa-plus"></i>
                        记录睡眠
                    </button>
                </div>
                
                <div class="sleep-stats">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <div class="stat-content">
                            <h3>平均睡眠时长</h3>
                            <p class="stat-value" id="avgSleep">0小时</p>
                        </div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-star"></i>
                        </div>
                        <div class="stat-content">
                            <h3>平均睡眠质量</h3>
                            <p class="stat-value" id="avgQuality">0分</p>
                        </div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-calendar-check"></i>
                        </div>
                        <div class="stat-content">
                            <h3>本月记录</h3>
                            <p class="stat-value" id="monthCount">0次</p>
                        </div>
                    </div>
                </div>
                
                <div class="sleep-container">
                    <div class="sleep-chart">
                        <h3>睡眠趋势</h3>
                        <div id="sleepChart" class="chart-container">
                            <!-- 图表将通过JavaScript动态生成 -->
                            <div class="loading">
                                <i class="fas fa-spinner fa-spin"></i>
                                <p>加载数据中...</p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="sleep-list">
                        <h3>睡眠记录</h3>
                        <div id="sleepRecords">
                            <!-- 睡眠记录将通过JavaScript动态加载 -->
                            <div class="loading">
                                <i class="fas fa-spinner fa-spin"></i>
                                <p>加载记录中...</p>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </main>
    
    <!-- 添加睡眠记录模态框 -->
    <div id="sleepModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>记录睡眠</h3>
                <button class="close-btn" id="closeSleepModal">&times;</button>
            </div>
            <form id="sleepForm" action="SleepLogServlet" method="post">
                <input type="hidden" name="action" value="add">
                
                <div class="form-group">
                    <label for="bedTime" class="form-label">入睡时间</label>
                    <input type="datetime-local" id="bedTime" name="bedTime" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label for="wakeTime" class="form-label">起床时间</label>
                    <input type="datetime-local" id="wakeTime" name="wakeTime" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label for="sleepQuality" class="form-label">睡眠质量</label>
                    <select id="sleepQuality" name="quality" class="select-control" required>
                        <option value="1">非常差</option>
                        <option value="2">差</option>
                        <option value="3">一般</option>
                        <option value="4">好</option>
                        <option value="5">非常好</option>
                    </select>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">保存记录</button>
                    <button type="button" class="btn btn-outline" id="cancelSleepBtn">取消</button>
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
    
    <script src="js/sleep.js"></script>
</body>
</html>