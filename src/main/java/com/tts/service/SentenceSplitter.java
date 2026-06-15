package com.tts.service;

import com.tts.model.Sentence;
import java.util.ArrayList;
import java.util.List;

public class SentenceSplitter {

    public List<Sentence> splitIntoSentences(String text) {
        List<Sentence> sentences = new ArrayList<>();
        String[] raw = text.split("(?<=[.!?])\\s+");
        for (int i = 0; i < raw.length; i++) {
            sentences.add(new Sentence(raw[i].trim(), i));
        }
        return sentences;
    }
}