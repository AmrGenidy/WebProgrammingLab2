package com.amr.weblab2.model;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class CheckResult implements Serializable {
    private double x;
    private double y;
    private double r;
    private boolean hit;
    private String timestamp;
    private long executionTime;

    public CheckResult(double x, double y, double r, boolean hit, long executionTime) {
        this.x = x;
        this.y = y;
        this.r = r;
        this.hit = hit;
        this.timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
        this.executionTime = executionTime;
    }

    public double getX() { return x; }
    public double getY() { return y; }
    public double getR() { return r; }
    public boolean isHit() { return hit; }
    public String getTimestamp() { return timestamp; }
    public long getExecutionTime() { return executionTime; }
}