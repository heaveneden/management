package com.lifegarden.dao;

import com.lifegarden.entity.Diary;
import com.lifegarden.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DiaryDao {
    public boolean addDiary(Diary diary) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO diaries (content, mood, image_path, log_date, uid) VALUES (?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, diary.getContent());
            pstmt.setString(2, diary.getMood());
            pstmt.setString(3, diary.getImagePath());
            pstmt.setTimestamp(4, new java.sql.Timestamp(diary.getLogDate().getTime()));
            pstmt.setInt(5, diary.getUid());
            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBUtil.close(conn, pstmt);
        }
    }
    
    public boolean updateDiary(Diary diary) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE diaries SET content = ?, mood = ?, image_path = ?, log_date = ? WHERE did = ? AND uid = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, diary.getContent());
            pstmt.setString(2, diary.getMood());
            pstmt.setString(3, diary.getImagePath());
            pstmt.setTimestamp(4, new java.sql.Timestamp(diary.getLogDate().getTime()));
            pstmt.setInt(5, diary.getDid());
            pstmt.setInt(6, diary.getUid());
            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBUtil.close(conn, pstmt);
        }
    }
    
    public boolean deleteDiary(int did, int uid) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM diaries WHERE did = ? AND uid = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, did);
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
    
    public List<Diary> getDiariesByUser(int uid) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Diary> diaries = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM diaries WHERE uid = ? ORDER BY log_date DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, uid);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                Diary diary = new Diary();
                diary.setDid(rs.getInt("did"));
                diary.setContent(rs.getString("content"));
                diary.setMood(rs.getString("mood"));
                diary.setImagePath(rs.getString("image_path"));
                diary.setLogDate(rs.getTimestamp("log_date"));
                diary.setUid(rs.getInt("uid"));
                diaries.add(diary);
            }
            return diaries;
        } catch (SQLException e) {
            e.printStackTrace();
            return diaries;
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
    }
    
    public List<Diary> getDiariesByMonth(int uid, int year, int month) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Diary> diaries = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM diaries WHERE uid = ? AND YEAR(log_date) = ? AND MONTH(log_date) = ? ORDER BY log_date DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, uid);
            pstmt.setInt(2, year);
            pstmt.setInt(3, month);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                Diary diary = new Diary();
                diary.setDid(rs.getInt("did"));
                diary.setContent(rs.getString("content"));
                diary.setMood(rs.getString("mood"));
                diary.setImagePath(rs.getString("image_path"));
                diary.setLogDate(rs.getTimestamp("log_date"));
                diary.setUid(rs.getInt("uid"));
                diaries.add(diary);
            }
            return diaries;
        } catch (SQLException e) {
            e.printStackTrace();
            return diaries;
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
    }
}