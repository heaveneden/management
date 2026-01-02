<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LifeGarden - 3D情绪花园</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="garden-page">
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
                        <li class="nav-item"><a href="garden.jsp" class="nav-link active"><i class="fas fa-palette"></i> 情绪花园</a></li>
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
            <section class="garden-section">
                <div class="garden-header">
                    <h2>3D情绪花园</h2>
                    <p>可视化您的情绪变化轨迹</p>
                    <div class="garden-controls">
                        <select id="monthSelect" class="select-control">
                            <option value="1">一月</option>
                            <option value="2">二月</option>
                            <option value="3">三月</option>
                            <option value="4">四月</option>
                            <option value="5">五月</option>
                            <option value="6">六月</option>
                            <option value="7">七月</option>
                            <option value="8">八月</option>
                            <option value="9">九月</option>
                            <option value="10">十月</option>
                            <option value="11">十一月</option>
                            <option value="12">十二月</option>
                        </select>
                        <button id="refreshBtn" class="btn btn-primary">
                            <i class="fas fa-sync-alt"></i>
                            刷新花园
                        </button>
                    </div>
                </div>
                
                <div class="garden-container">
                    <div id="gardenCanvas" class="garden-canvas"></div>
                    <div class="garden-info">
                        <div class="info-card">
                            <h3>情绪统计</h3>
                            <div class="mood-stats">
                                <div class="mood-item">
                                    <span class="mood-icon happy"><i class="fas fa-smile"></i></span>
                                    <span class="mood-label">开心</span>
                                    <span class="mood-count">0</span>
                                </div>
                                <div class="mood-item">
                                    <span class="mood-icon calm"><i class="fas fa-smile-beam"></i></span>
                                    <span class="mood-label">平静</span>
                                    <span class="mood-count">0</span>
                                </div>
                                <div class="mood-item">
                                    <span class="mood-icon sad"><i class="fas fa-frown"></i></span>
                                    <span class="mood-label">难过</span>
                                    <span class="mood-count">0</span>
                                </div>
                                <div class="mood-item">
                                    <span class="mood-icon angry"><i class="fas fa-angry"></i></span>
                                    <span class="mood-label">愤怒</span>
                                    <span class="mood-count">0</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="info-card">
                            <h3>花园说明</h3>
                            <p>每个花朵代表一篇日记，颜色代表您当天的情绪：</p>
                            <ul class="garden-legend">
                                <li><span class="legend-color happy"></span> 开心 - 黄色花朵</li>
                                <li><span class="legend-color calm"></span> 平静 - 蓝色花朵</li>
                                <li><span class="legend-color sad"></span> 难过 - 紫色花朵</li>
                                <li><span class="legend-color angry"></span> 愤怒 - 红色花朵</li>
                            </ul>
                        </div>
                    </div>
                </div>
                
                <div id="diaryDetail" class="diary-detail" style="display: none;">
                    <div class="diary-content">
                        <h3 id="diaryTitle">日记详情</h3>
                        <p class="diary-date" id="diaryDate"></p>
                        <p class="diary-text" id="diaryText"></p>
                        <button id="closeDetail" class="btn btn-outline">
                            <i class="fas fa-times"></i>
                            关闭
                        </button>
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
    
    <script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>
    <script src="js/garden.js"></script>
</body>
</html>