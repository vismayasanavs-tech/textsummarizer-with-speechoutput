package com.tts.service;

import com.tts.model.Sentence;
import java.util.List;

public class SummarizerService {
    private SentenceSplitter splitter = new SentenceSplitter();
    private TextRankSummarizer textRank = new TextRankSummarizer();

    public String generateSummary(String text, double summaryRatio) {
        String cleanedText = cleanText(text);
        List<Sentence> sentences = splitter.splitIntoSentences(cleanedText);
        if (sentences.isEmpty()) return "";

        textRank.computeRankScores(sentences);

        sentences.sort((a, b) -> Double.compare(b.getRankScore(), a.getRankScore()));
        int numSentencesToKeep = Math.max(1, (int)(sentences.size() * summaryRatio));
        List<Sentence> topSentences = sentences.subList(0, numSentencesToKeep);
        topSentences.sort((a, b) -> Integer.compare(a.getOriginalIndex(), b.getOriginalIndex()));

        StringBuilder summary = new StringBuilder();
        for (Sentence s : topSentences) {
            summary.append(s.getText()).append(" ");
        }
        return summary.toString().trim();
    }

    private String cleanText(String text) {
        if (text == null) return "";
        String cleaned = text
            .replace("“", "\"")
            .replace("”", "\"")
            .replace("‘", "'")
            .replace("’", "'")
            .replace("—", "-")
            .replace("–", "-")
            .replace("…", "...");
        cleaned = cleaned.replaceAll("[^\\x00-\\x7F]", "");
        return cleaned;
    }
}