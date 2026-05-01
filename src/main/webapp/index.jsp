<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Домашнее задание 16. JSP Часть 1</title>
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
        h1 {
            color: #1e293b;
            margin-bottom: 40px;
        }
        .task-card {
            display: block;
            padding: 24px;
            margin: 20px 0;
            background-color: #f8fafc;
            border-radius: 8px;
            text-decoration: none;
            color: #1e293b;
            transition: all 0.3s ease;
            border-left: 4px solid #2563eb;
        }
        .task-card:hover {
            transform: translateX(8px);
            background-color: #f1f5f9;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
        }
        .task-card h3 {
            margin: 0 0 8px 0;
            color: #1e40af;
        }
        .task-card p {
            margin: 0;
            color: #64748b;
        }
        .task1 { border-color: #2563eb; }
        .task2 { border-color: #16a34a; }
        .task3 { border-color: #7c3aed; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Домашнее задание по JSP</h1>
        <h2>Часть 1</h2>
        
        <a href="task1.jsp" class="task-card task1">
            <h3>Задание 1</h3>
            <p>Веб-приложение, отображающее текущее время и дату</p>
        </a>
        
        <a href="task2.jsp" class="task-card task2">
            <h3>Задание 2</h3>
            <p>Таймер обратного отсчёта по нажатию на кнопку</p>
        </a>
        
        <a href="task3.jsp" class="task-card task3">
            <h3>Задание 3</h3>
            <p>Отображение случайной цитаты при обновлении страницы</p>
        </a>
        
        <br><br>
        <p style="color: #64748b;">Курс: «Программирование с использованием технологии Java»</p>
    </div>
</body>
</html>