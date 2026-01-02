package com.lifegarden.entity;

import java.util.Date;

public class Diary {
    private int did;
    private String content;
    private String mood;
    private String imagePath;
    private Date logDate;
    private int uid;
    
    public Diary() {
    }
    
    public Diary(String content, String mood, String imagePath, Date logDate, int uid) {
        this.content = content;
        this.mood = mood;
        this.imagePath = imagePath;
        this.logDate = logDate;
        this.uid = uid;
    }
    
    public int getDid() {
        return did;
    }
    
    public void setDid(int did) {
        this.did = did;
    }
    
    public String getContent() {
        return content;
    }
    
    public void setContent(String content) {
        this.content = content;
    }
    
    public String getMood() {
        return mood;
    }
    
    public void setMood(String mood) {
        this.mood = mood;
    }
    
    public String getImagePath() {
        return imagePath;
    }
    
    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }
    
    public Date getLogDate() {
        return logDate;
    }
    
    public void setLogDate(Date logDate) {
        this.logDate = logDate;
    }
    
    public int getUid() {
        return uid;
    }
    
    public void setUid(int uid) {
        this.uid = uid;
    }
}