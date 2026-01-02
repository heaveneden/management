package com.lifegarden.dao;

import com.lifegarden.entity.Task;
import com.lifegarden.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class TaskDao {
    public boolean addTask(Task task) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO tasks (title, deadline, priority, status, uid) VALUES (?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, task.getTitle());
            pstmt.setTimestamp(2, new java.sql.Timestamp(task.getDeadline().getTime()));
            pstmt.setInt(3, task.getPriority());
            pstmt.setInt(4, task.getStatus());
            pstmt.setInt(5, task.getUid());
            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBUtil.close(conn, pstmt);
        }
    }
    
    public boolean updateTask(Task task) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE tasks SET title = ?, deadline = ?, priority = ?, status = ? WHERE tid = ? AND uid = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, task.getTitle());
            pstmt.setTimestamp(2, new java.sql.Timestamp(task.getDeadline().getTime()));
            pstmt.setInt(3, task.getPriority());
            pstmt.setInt(4, task.getStatus());
            pstmt.setInt(5, task.getTid());
            pstmt.setInt(6, task.getUid());
            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBUtil.close(conn, pstmt);
        }
    }
    
    public boolean deleteTask(int tid, int uid) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM tasks WHERE tid = ? AND uid = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, tid);
            pstmt.setInt(2, uid);
            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBUtil.close(conn, pstmt);
        }
    }
    
    public List<Task> getTasksByUser(int uid) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Task> tasks = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM tasks WHERE uid = ? ORDER BY deadline ASC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, uid);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                Task task = new Task();
                task.setTid(rs.getInt("tid"));
                task.setTitle(rs.getString("title"));
                task.setDeadline(rs.getTimestamp("deadline"));
                task.setPriority(rs.getInt("priority"));
                task.setStatus(rs.getInt("status"));
                task.setUid(rs.getInt("uid"));
                tasks.add(task);
            }
            return tasks;
        } catch (SQLException e) {
            e.printStackTrace();
            return tasks;
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
    }
    
    public Task getTaskById(int tid, int uid) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM tasks WHERE tid = ? AND uid = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, tid);
            pstmt.setInt(2, uid);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                Task task = new Task();
                task.setTid(rs.getInt("tid"));
                task.setTitle(rs.getString("title"));
                task.setDeadline(rs.getTimestamp("deadline"));
                task.setPriority(rs.getInt("priority"));
                task.setStatus(rs.getInt("status"));
                task.setUid(rs.getInt("uid"));
                return task;
            }
            return null;
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
    }
}