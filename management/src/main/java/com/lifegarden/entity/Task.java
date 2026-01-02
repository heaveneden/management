package com.lifegarden.entity;

import java.util.Date;

public class Task {
    private int tid;
    private String title;
    private Date deadline;
    private int priority;
    private int status;
    private int uid;
    
    public Task() {
    }
    
    public Task(String title, Date deadline, int priority, int uid) {
        this.title = title;
        this.deadline = deadline;
        this.priority = priority;
        this.status = 0;
        this.uid = uid;
    }
    
    public int getTid() {
        return tid;
    }
    
    public void setTid(int tid) {
        this.tid = tid;
    }
    
    public String getTitle() {
        return title;
    }
    
    public void setTitle(String title) {
        this.title = title;
    }
    
    public Date getDeadline() {
        return deadline;
    }
    
    public void setDeadline(Date deadline) {
        this.deadline = deadline;
    }
    
    public int getPriority() {
        return priority;
    }
    
    public void setPriority(int priority) {
        this.priority = priority;
    }
    
    public int getStatus() {
        return status;
    }
    
    public void setStatus(int status) {
        this.status = status;
    }
    
    public int getUid() {
        return uid;
    }
    
    public void setUid(int uid) {
        this.uid = uid;
    }
}