<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Summary Result</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f2f5;
            margin: 0;
            padding: 40px 20px;
        }
        .container {
            max-width: 900px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        h1 {
            font-size: 24px;
            color: #333;
        }
        .stats {
            display: flex;
            gap: 20px;
            margin: 20px 0;
            flex-wrap: wrap;
        }
        .stat-card {
            background: #f8f9fa;
            padding: 12px 20px;
            border-radius: 6px;
            text-align: center;
            flex: 1;
        }
        .stat-number {
            font-size: 28px;
            font-weight: bold;
            color: #2c3e50;
        }
        .stat-label {
            font-size: 12px;
            color: #666;
        }
        .summary-box {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 6px;
            margin: 20px 0;
            line-height: 1.6;
        }
        button {
            background: #2c3e50;
            color: white;
            border: none;
            padding: 8px 16px;
            font-size: 14px;
            border-radius: 4px;
            cursor: pointer;
            margin: 5px;
        }
        button:hover {
            background: #1a2a3a;
        }
        .button {
            display: inline-block;
            background: #6c757d;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 4px;
            margin: 10px;
        }
        .button:hover {
            background: #5a6268;
        }
        .footer {
            margin-top: 30px;
            font-size: 12px;
            color: #999;
            text-align: center;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Summary Result</h1>

    <div class="stats">
        <div class="stat-card">
            <div class="stat-number">
                <%= ((String)request.getAttribute("originalText")).split("\\s+").length %>
            </div>
            <div class="stat-label">Original words</div>
        </div>
        <div class="stat-card">
            <div class="stat-number">
                <%= ((String)request.getAttribute("summary")).split("\\s+").length %>
            </div>
            <div class="stat-label">Summary words</div>
        </div>
        <div class="stat-card">
            <div class="stat-number">
                <%= Math.round(((Double)request.getAttribute("summaryRatio")) * 100) %>%
            </div>
            <div class="stat-label">Summary ratio</div>
        </div>
    </div>

    <div class="summary-box">
        <h3>Generated Summary</h3>
        <% 
            String summary = (String) request.getAttribute("summary");
            String cleanSummary = summary.replace("\n", " ").replace("\r", " ");
        %>
        <%= cleanSummary %>
    </div>

    <div style="text-align: center; margin: 20px 0;">
        <% 
            String summaryForSpeech = cleanSummary.replace("'", "\\'");
        %>
        <button onclick="speakText('<%= summaryForSpeech %>')">
            Listen to Summary
        </button>
        <br/><br/>
        <a href="index.jsp" class="button">Summarize another text</a>
    </div>

    <div class="footer">
        Click the button above to hear the summary using your browser's speech synthesis.
    </div>
</div>

<script>
    function speakText(text) {
        if (!text || text.trim() === "") {
            alert("No text to speak.");
            return;
        }
        var utterance = new SpeechSynthesisUtterance(text);
        utterance.rate = 0.9;
        window.speechSynthesis.cancel();
        window.speechSynthesis.speak(utterance);
    }
</script>
</body>
</html>