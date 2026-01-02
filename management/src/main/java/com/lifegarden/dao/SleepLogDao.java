package com.lifegarden.dao;

import com.lifegarden.entity.SleepLog;
import com.lifegarden.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SleepLogDao {
    public boolean addSleepLog(SleepLog sleepLog) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO sleep_logs (bed_time, wake_time, duration, quality, uid) VALUES (?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setTimestamp(1, new java.sql.Timestamp(sleepLog.getBedTime().getTime()));
            pstmt.setTimestamp(2, new java.sql.Timestamp(sleepLog.getWakeTime().getTime()));
            pstmt.setInt(3, sleepLog.getDuration());
            pstmt.setInt(4, sleepLog.getQuality());
            pstmt.setInt(5, sleepLog.getUid());
            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBUtil.close(conn, pstmt);
        }
    }
    
    public boolean updateSleepLog(SleepLog sleepLog) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE sleep_logs SET bed_time = ?, wake_time = ?, duration = ?, quality = ? WHERE sid = ? AND uid = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setTimestamp(1, new java.sql.Timestamp(sleepLog.getBedTime().getTime()));
            pstmt.setTimestamp(2, new java.sql.Timestamp(sleepLog.getWakeTime().getTime()));
            pstmt.setInt(3, sleepLog.getDuration());
            pstmt.setInt(4, sleepLog.getQuality());
            pstmt.setInt(5, sleepLog.getSid());
            pstmt.setInt(6, sleepLog.getUid());
            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBUtil.close(conn, pstmt);
        }
    }
    
    public boolean deleteSleepLog(int sid, int uid) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM sleep_logs WHERE sid = ? AND uid = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, sid);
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
    
    public List<SleepLog> getSleepLogsByUser(int uid) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<SleepLog> sleepLogs = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM sleep_logs WHERE uid = ? ORDER BY bed_time DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, uid);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                SleepLog sleepLog = new SleepLog();
                sleepLog.setSid(rs.getInt("sid"));
                sleepLog.setBedTime(rs.getTimestamp("bed_time"));
                sleepLog.setWakeTime(rs.getTimestamp("wake_time"));
                sleepLog.setDuration(rs.getInt("duration"));
                sleepLog.setQuality(rs.getInt("quality"));
                sleepLog.setUid(rs.getInt("uid"));
                sleepLogs.add(sleepLog);
            }
            return sleepLogs;
        } catch (SQLException e) {
            e.printStackTrace();
            return sleepLogs;
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
    }
    
    public List<SleepLog> getSleepLogsByMonth(int uid, int year, int month) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<SleepLog> sleepLogs = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM sleep_logs WHERE uid = ? AND YEAR(bed_time) = ? AND MONTH(bed_time) = ? ORDER BY bed_time DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, uid);
            pstmt.setInt(2, year);
            pstmt.setInt(3, month);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                SleepLog sleepLog = new SleepLog();
                sleepLog.setSid(rs.getInt("sid"));
                sleepLog.setBedTime(rs.getTimestamp("bed_time"));
                sleepLog.setWakeTime(rs.getTimestamp("wake_time"));
                sleepLog.setDuration(rs.getInt("duration"));
                sleepLog.setQuality(rs.getInt("quality"));
                sleepLog.setUid(rs.getInt("uid"));
                sleepLogs.add(sleepLog);
            }
            return sleepLogs;
        } catch (SQLException e) {
            e.printStackTrace();
            return sleepLogs;
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
    }
}