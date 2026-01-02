package com.lifegarden.servlet;

import com.lifegarden.dao.DiaryDao;
import com.lifegarden.entity.Diary;
import com.lifegarden.entity.User;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/diary")
public class DiaryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DiaryDao diaryDao = new DiaryDao();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }
        
        switch (action) {
            case "list":
                showDiaryList(request, response);
                break;
            case "add":
                request.getRequestDispatcher("diary.jsp").forward(request, response);
                break;
            case "delete":
                deleteDiary(request, response);
                break;
            case "garden":
                showEmotionGarden(request, response);
                break;
            default:
                showDiaryList(request, response);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "add";
        }
        
        switch (action) {
            case "add":
                addDiary(request, response);
                break;
            default:
                response.sendRedirect("diary?action=list");
        }
    }
    
    private void showDiaryList(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        request.setAttribute("diaries", diaryDao.getDiariesByUser(user.getUid()));
        request.getRequestDispatcher("diary.jsp").forward(request, response);
    }
    
    private void showEmotionGarden(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // 获取当前年月
        Date now = new Date();
        int year = Integer.parseInt(new SimpleDateFormat("yyyy").format(now));
        int month = Integer.parseInt(new SimpleDateFormat("MM").format(now));
        
        // 获取当月的日记数据
        request.setAttribute("diaries", diaryDao.getDiariesByMonth(user.getUid(), year, month));
        request.setAttribute("currentYear", year);
        request.setAttribute("currentMonth", month);
        
        request.getRequestDispatcher("garden.jsp").forward(request, response);
    }
    
    private void addDiary(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String content = request.getParameter("content");
        String mood = request.getParameter("mood");
        String logDateStr = request.getParameter("logDate");
        // 图片上传功能暂不实现，imagePath设为null
        
        try {
            Date logDate = sdf.parse(logDateStr);
            
            Diary diary = new Diary(content, mood, null, logDate, user.getUid());
            if (diaryDao.addDiary(diary)) {
                request.setAttribute("success", "日记添加成功");
            } else {
                request.setAttribute("error", "日记添加失败");
            }
        } catch (ParseException e) {
            request.setAttribute("error", "无效的日期格式");
        }
        
        showDiaryList(request, response);
    }
    
    private void deleteDiary(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            int did = Integer.parseInt(request.getParameter("did"));
            diaryDao.deleteDiary(did, user.getUid());
        } catch (NumberFormatException e) {
            // 忽略无效的did
        }
        
        response.sendRedirect("diary?action=list");
    }
}