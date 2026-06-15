package com.tts.controller;

import com.tts.service.SummarizerService;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/summarize")
public class SummarizeServlet extends HttpServlet {
    private SummarizerService summarizer = new SummarizerService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        String originalText = request.getParameter("text");
        String ratioParam = request.getParameter("summaryRatio");

        double summaryRatio = 0.3;
        if (ratioParam != null && !ratioParam.isEmpty()) {
            try {
                summaryRatio = Double.parseDouble(ratioParam);
            } catch (NumberFormatException e) {
                summaryRatio = 0.3;
            }
        }

        if (originalText == null || originalText.trim().isEmpty()) {
            request.setAttribute("error", "Please enter some text to summarize.");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }

        String summary = summarizer.generateSummary(originalText, summaryRatio);

        request.setAttribute("originalText", originalText);
        request.setAttribute("summary", summary);
        request.setAttribute("summaryRatio", summaryRatio);

        request.getRequestDispatcher("/result.jsp").forward(request, response);
    }
}