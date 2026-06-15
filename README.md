# Text Summarizer with Speech Output

## Overview

Text Summarizer with Speech Output is a Java-based web application that automatically generates concise summaries from lengthy text documents and reads the generated summary aloud using browser-based speech synthesis.

The application is built using Java Servlets, JSP, Apache Tomcat 9, and the TextRank algorithm for extractive text summarization.

## Features

- Automatic text summarization using TextRank
- Configurable summary lengths (20%, 30%, 50%)
- Browser-based Text-to-Speech output
- UTF-8 character encoding support
- No external APIs or paid services required
- Lightweight and privacy-friendly solution

## Technologies Used

- Java SE 11+
- Java Servlets
- JSP (Java Server Pages)
- Apache Tomcat 9
- HTML5
- CSS3
- JavaScript
- Web Speech API

## System Architecture

The project follows the MVC (Model-View-Controller) architecture.

### Components

#### Model
- Sentence.java

#### Controller
- SummarizeServlet.java

#### Services
- SummarizerService.java
- TextRankSummarizer.java
- SentenceSplitter.java

#### View
- index.jsp
- result.jsp

## Project Structure

```text
TextSummarizerTTS/
│
├── src/main/java/com/tts/
│   ├── controller/
│   │   └── SummarizeServlet.java
│   │
│   ├── service/
│   │   ├── SummarizerService.java
│   │   ├── TextRankSummarizer.java
│   │   └── SentenceSplitter.java
│   │
│   └── model/
│       └── Sentence.java
│
├── src/main/webapp/
│   ├── index.jsp
│   ├── result.jsp
│   └── WEB-INF/
│       └── web.xml
│
└── README.md
```

## How It Works

1. User enters text.
2. User selects summary ratio.
3. Text is processed using the TextRank algorithm.
4. Important sentences are ranked and extracted.
5. Summary is displayed.
6. Browser Speech Synthesis reads the summary aloud.

## Installation and Setup

### Prerequisites

- JDK 11 or higher
- Apache Tomcat 9
- Eclipse IDE for Enterprise Java Developers

### Steps

1. Clone the repository:

```bash
git clone https://github.com/your-username/TEXT-SUMMARIZER-WITH-SPEECH-OUTPUT.git
```

2. Import the project into Eclipse.

3. Configure Apache Tomcat 9.

4. Run the project on the Tomcat server.

5. Open:

```text
http://localhost:8080/TextSummarizerTTS/index.jsp
```

## Sample Output

| Parameter | Value |
|------------|---------|
| Input Text | 450-word article |
| Summary Ratio | 30% |
| Original Words | 450 |
| Summary Words | ~135 |
| Processing Time | < 50 ms |

## Future Enhancements

- Multi-language support
- PDF and DOCX upload
- Voice customization
- AI-based abstractive summarization
- Summary quality metrics

## Author

**Vismaya A**

MCA Project

## License

This project is developed for educational and academic purposes.