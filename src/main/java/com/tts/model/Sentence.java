package com.tts.model;

public class Sentence {
    private String text;
    private double rankScore = 1.0;
    private int originalIndex;

    public Sentence(String text, int index) {
        this.text = text;
        this.originalIndex = index;
    }

    public String getText() {
        return text;
    }

    public void setText(String text) {
        this.text = text;
    }

    public double getRankScore() {
        return rankScore;
    }

    public void setRankScore(double rankScore) {
        this.rankScore = rankScore;
    }

    public int getOriginalIndex() {
        return originalIndex;
    }
}