package com.tts.service;

import com.tts.model.Sentence;
import java.util.*;

public class TextRankSummarizer {
    private static final double DAMPING_FACTOR = 0.85;
    private static final double CONVERGENCE_THRESHOLD = 0.0001;
    private static final int MAX_ITERATIONS = 100;

    public void computeRankScores(List<Sentence> sentences) {
        int n = sentences.size();
        if (n == 0) return;

        double[][] similarityMatrix = calculateSimilarityMatrix(sentences);
        double[] rankScores = new double[n];
        Arrays.fill(rankScores, 1.0);

        for (int iter = 0; iter < MAX_ITERATIONS; iter++) {
            double[] newRankScores = new double[n];
            for (int i = 0; i < n; i++) {
                double sum = 0.0;
                for (int j = 0; j < n; j++) {
                    if (i != j) {
                        sum += similarityMatrix[j][i] * rankScores[j];
                    }
                }
                newRankScores[i] = (1 - DAMPING_FACTOR) + DAMPING_FACTOR * sum;
            }
            double diff = 0.0;
            for (int i = 0; i < n; i++) {
                diff += Math.abs(newRankScores[i] - rankScores[i]);
            }
            rankScores = newRankScores;
            if (diff < CONVERGENCE_THRESHOLD) break;
        }

        for (int i = 0; i < n; i++) {
            sentences.get(i).setRankScore(rankScores[i]);
        }
    }

    private double[][] calculateSimilarityMatrix(List<Sentence> sentences) {
        int n = sentences.size();
        double[][] matrix = new double[n][n];
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (i != j) {
                    matrix[i][j] = calculateSimilarity(sentences.get(i), sentences.get(j));
                }
            }
        }
        // Normalize columns
        for (int j = 0; j < n; j++) {
            double sum = 0.0;
            for (int i = 0; i < n; i++) {
                sum += matrix[i][j];
            }
            if (sum > 0) {
                for (int i = 0; i < n; i++) {
                    matrix[i][j] /= sum;
                }
            }
        }
        return matrix;
    }

    private double calculateSimilarity(Sentence s1, Sentence s2) {
        String text1 = s1.getText().toLowerCase().replaceAll("[^a-z0-9\\s]", "");
        String text2 = s2.getText().toLowerCase().replaceAll("[^a-z0-9\\s]", "");
        String[] words1 = text1.split("\\s+");
        String[] words2 = text2.split("\\s+");
        Set<String> set1 = new HashSet<>(Arrays.asList(words1));
        Set<String> set2 = new HashSet<>(Arrays.asList(words2));
        Set<String> intersection = new HashSet<>(set1);
        intersection.retainAll(set2);
        double denominator = Math.log(set1.size() + 1) + Math.log(set2.size() + 1);
        if (denominator == 0) return 0;
        return intersection.size() / denominator;
    }
}