package com.lifegarden.servlet;

import com.lifegarden.dao.TaskDao;
import com.lifegarden.entity.Task;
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

@WebServlet("/task")
public class TaskServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private TaskDao taskDao = new TaskDao();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }
        
        switch (action) {
            case "list":
                showTaskList(request, response);
                break;
            case "add":
                request.getRequestDispatcher("task.jsp").forward(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteTask(request, response);
                break;
            default:
                showTaskList(request, response);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "add";
        }
        
        switch (action) {
            case "add":
                addTask(request, response);
                break;
            case "update":
                updateTask(request, response);
                break;
            default:
                response.sendRedirect("task?action=list");
        }
    }
    
    private void showTaskList(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        request.setAttribute("tasks", taskDao.getTasksByUser(user.getUid()));
        request.getRequestDispatcher("task.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            int tid = Integer.parseInt(request.getParameter("tid"));
            Task task = taskDao.getTaskById(tid, user.getUid());
            if (task != null) {
                request.setAttribute("task", task);
                request.getRequestDispatcher("task.jsp").forward(request, response);
            } else {
                response.sendRedirect("task?action=list");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("task?action=list");
        }
    }
    
    private void addTask(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String title = request.getParameter("title");
        String deadlineStr = request.getParameter("deadline");
        String priorityStr = request.getParameter("priority");
        
        try {
            Date deadline = sdf.parse(deadlineStr);
            int priority = Integer.parseInt(priorityStr);
            
            Task task = new Task(title, deadline, priority, user.getUid());
            if (taskDao.addTask(task)) {
                request.setAttribute("success", "任务添加成功");
            } else {
                request.setAttribute("error", "任务添加失败");
            }
        } catch (ParseException | NumberFormatException e) {
            request.setAttribute("error", "无效的日期或优先级格式");
        }
        
        showTaskList(request, response);
    }
    
    private void updateTask(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            int tid = Integer.parseInt(request.getParameter("tid"));
            String title = request.getParameter("title");
            String deadlineStr = request.getParameter("deadline");
            String priorityStr = request.getParameter("priority");
            String statusStr = request.getParameter("status");
            
            Date deadline = sdf.parse(deadlineStr);
            int priority = Integer.parseInt(priorityStr);
            int status = Integer.parseInt(statusStr);
            
            Task task = new Task();
            task.setTid(tid);
            task.setTitle(title);
            task.setDeadline(deadline);
            task.setPriority(priority);
            task.setStatus(status);
            task.setUid(user.getUid());
            
            if (taskDao.updateTask(task)) {
                request.setAttribute("success", "任务更新成功");
            } else {
                request.setAttribute("error", "任务更新失败");
            }
        } catch (ParseException | NumberFormatException e) {
            request.setAttribute("error", "无效的参数格式");
        }
        
        showTaskList(request, response);
    }
    
    private void deleteTask(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            int tid = Integer.parseInt(request.getParameter("tid"));
            taskDao.deleteTask(tid, user.getUid());
        } catch (NumberFormatException e) {
            // 忽略无效的tid
        }
        
        response.sendRedirect("task?action=list");
    }
}