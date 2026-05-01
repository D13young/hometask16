<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Random" %>
<html>
<head>
    <title>Задание 3: Случайные цитаты</title>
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
            padding: 60px 40px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .quote {
            font-size: 28px;
            font-style: italic;
            color: #1e293b;
            line-height: 1.6;
            margin: 30px 0;
            padding: 20px;
            border-left: 4px solid #7c3aed;
        }
        .author {
            font-size: 20px;
            color: #64748b;
            text-align: right;
            margin-top: 20px;
        }
        .btn {
            display: inline-block;
            padding: 12px 24px;
            background-color: #7c3aed;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            margin: 10px;
        }
        .btn:hover {
            background-color: #6d28d9;
        }
        .hint {
            color: #64748b;
            margin-top: 40px;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Случайная цитата</h1>
        
        <%
            String[][] quotes = {
                {"Программирование это искусство, а не наука.", "Дональд Кнут"},
                {"Любой глупый код может написать компьютер, который поймёт. Хороший код пишут люди, которые поймут.", "Мартин Фаулер"},
                {"Сначала решай проблему, потом пиши код.", "Джон Джонсон"},
                {"Лучший способ предсказать будущее — его создать.", "Алан Кэй"},
                {"Программы должны быть написаны так, чтобы люди могли их читать, и только случайно, чтобы машины могли их выполнять.", "Гарольд Абельсон"},
                {"Простота это главное условие надёжности.", "Эдсгер Дейкстра"},
                {"На ошибках учатся. А на критике — становятся мастерами.", "Стив Макконнелл"},
                {"Время, потраченное на отладку, всегда больше времени, которое потратишь на правильный код.", "Кент Бек"},
                {"Хорошие программисты строят системы, которые можно легко изменить.", "Роберт Мартин"},
                {"Код это наш общий язык. Пишите его так, чтобы другие могли с вами общаться.", "Вадим Садовский"}
            };
            
            Random random = new Random();
            int index = random.nextInt(quotes.length);
            String quoteText = quotes[index][0];
            String author = quotes[index][1];
        %>
        
        <div class="quote">
            "<%= quoteText %>"
        </div>
        
        <div class="author">
            — <%= author %>
        </div>
        
        <p class="hint">Обновите страницу чтобы увидеть другую цитату</p>
        
        <br>
        <a href="index.jsp" class="btn">На главную</a>
    </div>
</body>
</html>