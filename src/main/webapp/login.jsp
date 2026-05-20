<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Вход</title>
    <style>
        body { font-family: Arial; background: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 400px; margin: 100px auto; }
        .card { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 1px 3px rgba(0,0,0,0.1); }
        h1 { text-align: center; color: #1877f2; }
        input { width: 100%; padding: 12px; margin: 10px 0; border: 1px solid #ddd; border-radius: 8px; box-sizing: border-box; }
        .password-wrapper { position: relative; }
        .toggle-password { position: absolute; right: 12px; top: 50%; transform: translateY(-50%); cursor: pointer; user-select: none; color: #65676b; }
        button { background: #1877f2; color: white; border: none; padding: 12px; border-radius: 8px; cursor: pointer; width: 100%; font-size: 16px; }
        .error-message { background: #ffebee; color: #c62828; padding: 10px; border-radius: 8px; margin-bottom: 15px; text-align: center; }
        .success-message { background: #e8f5e9; color: #2e7d32; padding: 10px; border-radius: 8px; margin-bottom: 15px; text-align: center; }
        .field-group { margin-bottom: 20px; }
        label { font-weight: bold; display: block; margin-bottom: 5px; }
        .error { color: red; font-size: 12px; margin-top: -5px; margin-bottom: 10px; display: none; }
        input.error-border { border-color: #c62828; background: #ffebee; }
    </style>
</head>
<body>
<div class="container">
    <div class="card">
        <h1>🔐 Вход</h1>

        <% if (request.getParameter("error") != null) { %>
            <div class="error-message">
                ❌ Неверный логин или пароль
            </div>
        <% } %>

        <% if (request.getParameter("registered") != null) { %>
            <div class="success-message">
                ✅ Регистрация успешна! Войдите в аккаунт.
            </div>
        <% } %>

        <form id="loginForm" method="post" action="login" onsubmit="return validateForm()">
            <div class="field-group">
                <label>Логин *</label>
                <input type="text" id="login" name="login" onkeyup="clearError('loginError')">
                <div id="loginError" class="error">Введите логин</div>
            </div>

            <div class="field-group">
                <label>Пароль *</label>
                <div class="password-wrapper">
                    <input type="password" id="password" name="password" onkeyup="clearError('passwordError')">
                    <span class="toggle-password" onclick="togglePassword('password')">👁️</span>
                </div>
                <div id="passwordError" class="error">Введите пароль</div>
            </div>

            <button type="submit">Войти</button>
        </form>

        <p style="text-align: center; margin-top: 20px;">
            Нет аккаунта? <a href="register.jsp">Зарегистрироваться</a>
        </p>
    </div>
</div>

<script>
    function togglePassword(fieldId) {
        let field = document.getElementById(fieldId);
        if (field.type === "password") {
            field.type = "text";
        } else {
            field.type = "password";
        }
    }

    function clearError(errorId) {
        document.getElementById(errorId).style.display = "none";
        let input = document.getElementById(errorId.replace("Error", ""));
        if (input) input.classList.remove("error-border");
    }

    function showError(errorId) {
        document.getElementById(errorId).style.display = "block";
        let input = document.getElementById(errorId.replace("Error", ""));
        if (input) input.classList.add("error-border");
    }

    function validateForm() {
        let isValid = true;

        let login = document.getElementById("login").value.trim();
        if (login === "") {
            showError("loginError");
            isValid = false;
        }

        let password = document.getElementById("password").value;
        if (password === "") {
            showError("passwordError");
            isValid = false;
        }

        return isValid;
    }
</script>
</body>
</html>