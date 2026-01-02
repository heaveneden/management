<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LifeGarden - 日记记录</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="diary-page">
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
                        <li class="nav-item"><a href="sleep.jsp" class="nav-link"><i class="fas fa-moon"></i> 睡眠监测</a></li>
                        <li class="nav-item"><a href="diary.jsp" class="nav-link active"><i class="fas fa-book"></i> 日记记录</a></li>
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
            <section class="diary-section">
                <div class="diary-header">
                    <h2>日记记录</h2>
                    <p>记录生活的美好瞬间</p>
                    <button id="addDiaryBtn" class="btn btn-primary">
                        <i class="fas fa-plus"></i>
                        写日记
                    </button>
                </div>
                
                <div class="diary-controls">
                    <div class="filter-group">
                        <label for="diaryMonth" class="filter-label">选择月份：</label>
                        <select id="diaryMonth" class="select-control">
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
                    </div>
                    
                    <div class="filter-group">
                        <label for="moodFilter" class="filter-label">情绪筛选：</label>
                        <select id="moodFilter" class="select-control">
                            <option value="all">全部情绪</option>
                            <option value="happy">开心</option>
                            <option value="calm">平静</option>
                            <option value="sad">难过</option>
                            <option value="angry">愤怒</option>
                        </select>
                    </div>
                </div>
                
                <div class="diary-container">
                    <div class="diary-calendar">
                        <h3>日记日历</h3>
                        <div id="calendar" class="calendar">
                            <!-- 日历将通过JavaScript动态生成 -->
                            <div class="loading">
                                <i class="fas fa-spinner fa-spin"></i>
                                <p>加载日历中...</p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="diary-list">
                        <h3>日记列表</h3>
                        <div id="diaryRecords">
                            <!-- 日记记录将通过JavaScript动态加载 -->
                            <div class="loading">
                                <i class="fas fa-spinner fa-spin"></i>
                                <p>加载日记中...</p>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </main>
    
    <!-- 添加/编辑日记模态框 -->
    <div id="diaryModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3 id="diaryModalTitle">写日记</h3>
                <button class="close-btn" id="closeDiaryModal">&times;</button>
            </div>
            <form id="diaryForm" action="DiaryServlet" method="post" enctype="multipart/form-data">
                <input type="hidden" id="diaryId" name="did">
                <input type="hidden" name="action" id="diaryFormAction" value="add">
                
                <div class="form-group">
                    <label for="diaryContent" class="form-label">日记内容</label>
                    <textarea id="diaryContent" name="content" class="form-textarea" placeholder="今天发生了什么事？心情如何？" rows="6" required></textarea>
                </div>
                
                <div class="form-group">
                    <label class="form-label">今天的心情</label>
                    <div class="mood-selector">
                        <label class="mood-option">
                            <input type="radio" name="mood" value="happy" checked>
                            <span class="mood-icon happy"><i class="fas fa-smile"></i></span>
                            <span>开心</span>
                        </label>
                        <label class="mood-option">
                            <input type="radio" name="mood" value="calm">
                            <span class="mood-icon calm"><i class="fas fa-smile-beam"></i></span>
                            <span>平静</span>
                        </label>
                        <label class="mood-option">
                            <input type="radio" name="mood" value="sad">
                            <span class="mood-icon sad"><i class="fas fa-frown"></i></span>
                            <span>难过</span>
                        </label>
                        <label class="mood-option">
                            <input type="radio" name="mood" value="angry">
                            <span class="mood-icon angry"><i class="fas fa-angry"></i></span>
                            <span>愤怒</span>
                        </label>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="diaryImage" class="form-label">上传图片（可选）</label>
                    <input type="file" id="diaryImage" name="image" class="form-file" accept="image/*">
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">保存日记</button>
                    <button type="button" class="btn btn-outline" id="cancelDiaryBtn">取消</button>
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
    
    <script src="js/diary.js"></script>
</body>
</html>