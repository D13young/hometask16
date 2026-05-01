<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.time.LocalDateTime" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<html>
<head>
    <title>Задание 1: Текущее время и дата</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 50px auto;
            text-align: center;
            background-color: #f0f2f5;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .datetime {
            font-size: 48px;
            color: #2563eb;
            font-weight: bold;
            margin: 30px 0;
        }
        .btn {
            display: inline-block;
            padding: 12px 24px;
            background-color: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            margin: 10px;
        }
        .btn:hover {
            background-color: #1d4ed8;
        }
    </style>
    <meta http-equiv="refresh" content="1">
</head>
<body>
    <div class="container">
        <h1>Текущее время и дата</h1>
        
        <div class="datetime">
            <% 
                LocalDateTime now = LocalDateTime.now();
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd.MM.yyyy HH:mm:ss");
                out.print(now.format(formatter));
            %>
        </div>
        
        <p>Страница автоматически обновляется каждую секунду</p>
        
        <br>
        <a href="index.jsp" class="btn">На главную</a>
    </div>
</body>
</html>