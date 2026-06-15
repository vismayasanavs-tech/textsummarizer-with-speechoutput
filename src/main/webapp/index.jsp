<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Text Summarizer</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f2f5;
            margin: 0;
            padding: 40px 20px;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        h1 {
            font-size: 24px;
            margin-bottom: 10px;
            color: #333;
        }
        .subtitle {
            color: #666;
            margin-bottom: 30px;
            border-bottom: 1px solid #ddd;
            padding-bottom: 10px;
        }
        label {
            font-weight: bold;
            display: block;
            margin: 20px 0 8px 0;
        }
        textarea {
            width: 100%;
            height: 200px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-family: monospace;
        }
        select {
            padding: 8px;
            margin: 10px 0;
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
        .button-group {
            margin: 15px 0;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
            padding: 10px;
            border-radius: 4px;
            margin: 20px 0;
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
    <h1>Text Summarizer with Speech</h1>
    <div class="subtitle">Paste a long article, get a short summary. You can listen to the original text or the summary using the buttons.</div>

    <% if(request.getAttribute("error") != null) { %>
        <div class="error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="summarize" method="post" accept-charset="UTF-8">
        <label>Original text:</label>
        <textarea name="text" id="originalText" placeholder="Paste your article here..."></textarea>

        <div class="button-group">
            <button type="button" onclick="speakText(document.getElementById('originalText').value)">Listen to Original Text</button>
        </div>

        <label>Summary length:</label>
        <select name="summaryRatio">
            <option value="0.2">Very short (20% of original)</option>
            <option value="0.3" selected>Short (30%)</option>
            <option value="0.5">Medium (50%)</option>
        </select>

        <div style="text-align: center;">
            <button type="submit">Generate Summary</button>
        </div>
    </form>

    <div class="footer">
        Speech uses your browser's built-in text-to-speech. Click the button to hear the text.
    </div>
</div>

<script>
    function speakText(text) {
        if (!text || text.trim() === "") {
            alert("There is no text to speak.");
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