package com.lifegarden.listener;

import com.lifegarden.entity.User;
import java.util.HashMap;
import java.util.Map;
import jakarta.servlet.ServletContext;
import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.HttpSessionAttributeListener;
import jakarta.servlet.http.HttpSessionBindingEvent;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;

@WebListener
public class OnlineListener implements HttpSessionListener, HttpSessionAttributeListener {
    private Map<Integer, HttpSession> onlineUsers = new HashMap<>();
    
    public void sessionCreated(HttpSessionEvent se) {
        // 会话创建时不做处理
    }
    
    public void sessionDestroyed(HttpSessionEvent se) {
        HttpSession session = se.getSession();
        User user = (User) session.getAttribute("user");
        if (user != null) {
            onlineUsers.remove(user.getUid());
            updateOnlineCount(session.getServletContext());
        }
    }
    
    public void attributeAdded(HttpSessionBindingEvent event) {
        if ("user".equals(event.getName())) {
            User user = (User) event.getValue();
            HttpSession session = event.getSession();
            ServletContext context = session.getServletContext();
            
            // 防止重复登录
            HttpSession existingSession = onlineUsers.get(user.getUid());
            if (existingSession != null && existingSession != session) {
                existingSession.invalidate();
            }
            
            onlineUsers.put(user.getUid(), session);
            updateOnlineCount(context);
        }
    }
    
    public void attributeRemoved(HttpSessionBindingEvent event) {
        if ("user".equals(event.getName())) {
            User user = (User) event.getValue();
            onlineUsers.remove(user.getUid());
            updateOnlineCount(event.getSession().getServletContext());
        }
    }
    
    public void attributeReplaced(HttpSessionBindingEvent event) {
        // 属性替换时不做处理
    }
    
    private void updateOnlineCount(ServletContext context) {
        context.setAttribute("onlineCount", onlineUsers.size());
    }
}