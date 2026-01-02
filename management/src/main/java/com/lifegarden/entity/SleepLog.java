package com.lifegarden.entity;

import java.util.Date;

public class SleepLog {
    private int sid;
    private Date bedTime;
    private Date wakeTime;
    private int duration;
    private int quality;
    private int uid;
    
    public SleepLog() {
    }
    
    public SleepLog(Date bedTime, Date wakeTime, int quality, int uid) {
        this.bedTime = bedTime;
        this.wakeTime = wakeTime;
        this.duration = calculateDuration(bedTime, wakeTime);
        this.quality = quality;
        this.uid = uid;
    }
    
    private int calculateDuration(Date bedTime, Date wakeTime) {
        if (bedTime == null || wakeTime == null) {
            return 0;
        }
        long diff = wakeTime.getTime() - bedTime.getTime();
        return (int) (diff / (60 * 60 * 1000));
    }
    
    public int getSid() {
        return sid;
    }
    
    public void setSid(int sid) {
        this.sid = sid;
    }
    
    public Date getBedTime() {
        return bedTime;
    }
    
    public void setBedTime(Date bedTime) {
        this.bedTime = bedTime;
        this.duration = calculateDuration(bedTime, wakeTime);
    }
    
    public Date getWakeTime() {
        return wakeTime;
    }
    
    public void setWakeTime(Date wakeTime) {
        this.wakeTime = wakeTime;
        this.duration = calculateDuration(bedTime, wakeTime);
    }
    
    public int getDuration() {
        return duration;
    }
    
    public void setDuration(int duration) {
        this.duration = duration;
    }
    
    public int getQuality() {
        return quality;
    }
    
    public void setQuality(int quality) {
        this.quality = quality;
    }
    
    public int getUid() {
        return uid;
    }
    
    public void setUid(int uid) {
        this.uid = uid;
    }
}