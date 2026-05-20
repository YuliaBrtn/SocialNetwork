<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Регистрация</title>
    <style>
        body { font-family: Arial; background: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 450px; margin: 50px auto; }
        .card { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 1px 3px rgba(0,0,0,0.1); }
        h1 { text-align: center; color: #1877f2; }
        input, textarea { width: 100%; padding: 10px; margin: 8px 0; border: 1px solid #ddd; border-radius: 8px; box-sizing: border-box; }
        .password-wrapper { position: relative; }
        .toggle-password { position: absolute; right: 12px; top: 50%; transform: translateY(-50%); cursor: pointer; user-select: none; color: #65676b; }
        button { background: #1877f2; color: white; border: none; padding: 12px; border-radius: 8px; cursor: pointer; width: 100%; font-size: 16px; margin-top: 10px; }
        .error { color: red; font-size: 12px; margin-top: -5px; margin-bottom: 10px; display: none; }
        .error-message { background: #ffebee; color: #c62828; padding: 10px; border-radius: 8px; margin-bottom: 15px; text-align: center; }
        .success-message { background: #e8f5e9; color: #2e7d32; padding: 10px; border-radius: 8px; margin-bottom: 15px; text-align: center; }
        input.error-border { border-color: #c62828; background: #ffebee; }
        .field-group { margin-bottom: 15px; }
        label { font-weight: bold; display: block; margin-bottom: 5px; }
    </style>
</head>
<body>
<div class="container">
    <div class="card">
        <h1>📝 Регистрация</h1>

        <% if (request.getParameter("error") != null) { %>
            <div class="error-message">
                ❌ Ошибка регистрации. Логин или email уже заняты.
            </div>
        <% } %>

        <form id="registerForm" method="post" action="register" onsubmit="return validateForm()">
            <div class="field-group">
                <label>Логин *</label>
                <input type="text" id="login" name="login" onkeyup="clearError('loginError')">
                <div id="loginError" class="error">Логин обязателен для заполнения</div>
            </div>

            <div class="field-group">
                <label>Email *</label>
                <input type="email" id="email" name="email" onkeyup="clearError('emailError')">
                <div id="emailError" class="error">Введите корректный email</div>
            </div>

            <div class="field-group">
                <label>Пароль *</label>
                <div class="password-wrapper">
                    <input type="password" id="password" name="password" onkeyup="clearError('passwordError')">
                    <span class="toggle-password" onclick="togglePassword('password')">👁️</span>
                </div>
                <div id="passwordError" class="error">Пароль должен содержать минимум 4 символа</div>
            </div>

            <div class="field-group">
                <label>Подтверждение пароля *</label>
                <div class="password-wrapper">
                    <input type="password" id="confirmPassword" onkeyup="clearError('confirmError')">
                    <span class="toggle-password" onclick="togglePassword('confirmPassword')">👁️</span>
                </div>
                <div id="confirmError" class="error">Пароли не совпадают</div>
            </div>

            <div class="field-group">
                <label>Имя</label>
                <input type="text" name="firstName">
            </div>

            <div class="field-group">
                <label>Фамилия</label>
                <input type="text" name="lastName">
            </div>

            <div class="field-group">
                <label>О себе</label>
                <textarea name="bio" rows="3"></textarea>
            </div>

            <button type="submit">Зарегистрироваться</button>
        </form>

        <p style="text-align: center; margin-top: 20px;">
            Уже есть аккаунт? <a href="login.jsp">Войти</a>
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

    function showError(errorId, message) {
        let errorDiv = document.getElementById(errorId);
        errorDiv.textContent = message;
        errorDiv.style.display = "block";
        let input = document.getElementById(errorId.replace("Error", ""));
        if (input) input.classList.add("error-border");
    }

    function validateForm() {
        let isValid = true;

        // Логин
        let login = document.getElementById("login").value.trim();
        if (login === "") {
            showError("loginError", "Логин обязателен для заполнения");
            isValid = false;
        }

        // Email
        let email = document.getElementById("email").value.trim();
        let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (email === "") {
            showError("emailError", "Email обязателен для заполнения");
            isValid = false;
        } else if (!emailPattern.test(email)) {
            showError("emailError", "Введите корректный email (пример: name@mail.ru)");
            isValid = false;
        }

        // Пароль
        let password = document.getElementById("password").value;
        if (password === "") {
            showError("passwordError", "Пароль обязателен для заполнения");
            isValid = false;
        } else if (password.length < 4) {
            showError("passwordError", "Пароль должен содержать минимум 4 символа");
            isValid = false;
        }

        // Подтверждение пароля
        let confirmPassword = document.getElementById("confirmPassword").value;
        if (confirmPassword === "") {
            showError("confirmError", "Подтвердите пароль");
            isValid = false;
        } else if (password !== confirmPassword) {
            showError("confirmError", "Пароли не совпадают");
            isValid = false;
        }

        return isValid;
    }
</script>
</body>
</html>