<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Задание 2: Таймер обратного отсчёта</title>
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
        .timer-display {
            font-size: 72px;
            color: #dc2626;
            font-weight: bold;
            margin: 30px 0;
        }
        input {
            padding: 12px;
            font-size: 18px;
            width: 150px;
            text-align: center;
            border: 2px solid #ddd;
            border-radius: 6px;
            margin: 10px;
        }
        .btn {
            display: inline-block;
            padding: 12px 24px;
            background-color: #16a34a;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            margin: 10px;
        }
        .btn:hover {
            background-color: #15803d;
        }
        .btn-home {
            background-color: #2563eb;
            text-decoration: none;
        }
        .btn-home:hover {
            background-color: #1d4ed8;
        }
        .finished {
            color: #16a34a;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Таймер обратного отсчёта</h1>
        
        <form method="post">
            <label>Введите количество секунд:</label><br>
            <input type="number" name="seconds" min="1" max="3600" value="10" required>
            <br>
            <button type="submit" class="btn">Запустить таймер</button>
        </form>
        
        <% 
            String secondsParam = request.getParameter("seconds");
            if (secondsParam != null && !secondsParam.isEmpty()) {
                try {
                    int seconds = Integer.parseInt(secondsParam);
        %>
                    <div id="timer" class="timer-display"><%= seconds %></div>
                    
                    <script>
                        let count = <%= seconds %>;
                        const timerElement = document.getElementById('timer');
                        
                        const interval = setInterval(() => {
                            count--;
                            timerElement.textContent = count;
                            
                            if (count <= 0) {
                                clearInterval(interval);
                                timerElement.textContent = "Готово!";
                                timerElement.classList.add('finished');
                                document.body.style.backgroundColor = '#dcfce7';
                            }
                        }, 1000);
                    </script>
        <% 
                } catch (NumberFormatException e) {
                    out.println("<p style='color: red;'>Ошибка: введите корректное число</p>");
                }
            }
        %>
        
        <br><br>
        <a href="index.jsp" class="btn btn-home">На главную</a>
    </div>
</body>
</html>