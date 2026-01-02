package com.lifegarden.servlet;

import com.lifegarden.dao.SleepLogDao;
import com.lifegarden.entity.SleepLog;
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

@WebServlet("/sleep")
public class SleepLogServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private SleepLogDao sleepLogDao = new SleepLogDao();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }
        
        switch (action) {
            case "list":
                showSleepLogList(request, response);
                break;
            case "add":
                request.getRequestDispatcher("sleep.jsp").forward(request, response);
                break;
            case "delete":
                deleteSleepLog(request, response);
                break;
            default:
                showSleepLogList(request, response);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "add";
        }
        
        switch (action) {
            case "add":
                addSleepLog(request, response);
                break;
            default:
                response.sendRedirect("sleep?action=list");
        }
    }
    
    private void showSleepLogList(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        request.setAttribute("sleepLogs", sleepLogDao.getSleepLogsByUser(user.getUid()));
        request.getRequestDispatcher("sleep.jsp").forward(request, response);
    }
    
    private void addSleepLog(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String bedTimeStr = request.getParameter("bedTime");
        String wakeTimeStr = request.getParameter("wakeTime");
        String qualityStr = request.getParameter("quality");
        
        try {
            Date bedTime = sdf.parse(bedTimeStr);
            Date wakeTime = sdf.parse(wakeTimeStr);
            int quality = Integer.parseInt(qualityStr);
            
            SleepLog sleepLog = new SleepLog(bedTime, wakeTime, quality, user.getUid());
            if (sleepLogDao.addSleepLog(sleepLog)) {
                request.setAttribute("success", "睡眠记录添加成功");
            } else {
                request.setAttribute("error", "睡眠记录添加失败");
            }
        } catch (ParseException | NumberFormatException e) {
            request.setAttribute("error", "无效的日期或评分格式");
        }
        
        showSleepLogList(request, response);
    }
    
    private void deleteSleepLog(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            int sid = Integer.parseInt(request.getParameter("sid"));
            sleepLogDao.deleteSleepLog(sid, user.getUid());
        } catch (NumberFormatException e) {
            // 忽略无效的sid
        }
        
        response.sendRedirect("sleep?action=list");
    }
}