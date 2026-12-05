<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login | CampusCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f1f5f9;
        }

        .login-box {
            width: 90%;
            max-width: 420px;
            background: white;
            padding: 35px;
            border-radius: 14px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        }

        h1 {
            color: #1e40af;
            text-align: center;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #64748b;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin: 15px 0 7px;
            color: #334155;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            outline: none;
        }

        input:focus {
            border-color: #2563eb;
        }

        button {
            width: 100%;
            padding: 13px;
            margin-top: 22px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 7px;
            font-size: 16px;
            cursor: pointer;
        }

        button:hover {
            background: #1d4ed8;
        }

        .error {
            background: #fee2e2;
            color: #b91c1c;
            padding: 12px;
            border-radius: 7px;
            text-align: center;
            margin-bottom: 15px;
            font-size: 14px;
        }

        .success {
            background: #dcfce7;
            color: #166534;
            padding: 12px;
            border-radius: 7px;
            text-align: center;
            margin-bottom: 15px;
            font-size: 14px;
        }

        .register-link {
            text-align: center;
            margin-top: 22px;
            color: #64748b;
        }

        a {
            color: #2563eb;
            text-decoration: none;
        }

        .show-password {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-top: 12px;
            font-size: 14px;
            color: #334155;
        }

        .show-password input {
            width: auto;
            cursor: pointer;
        }
    </style>
</head>

<body>

<div class="login-box">

    <h1>CampusCare</h1>

    <p class="subtitle">Login to your account</p>

    <!-- Registration Success Notification -->
    <c:if test="${not empty success}">
        <div class="success">
            <c:out value="${success}"/>
        </div>
    </c:if>

    <!-- Login Error Notification -->
    <c:if test="${not empty error}">
        <div class="error">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/login"
          method="post"
          autocomplete="off">

        <label>Email Address</label>

        <input type="email"
               name="email"
               placeholder="Enter your email"
               autocomplete="off"
               required>

        <label>Password</label>

        <input type="password"
               id="loginPassword"
               name="password"
               placeholder="Enter your password"
               autocomplete="new-password"
               required>

        <label class="show-password">
            <input type="checkbox"
                   onclick="togglePassword('loginPassword')">
            Show Password
        </label>

        <button type="submit">Login</button>

    </form>

    <p class="register-link">
        Don't have an account?
        <a href="${pageContext.request.contextPath}/register">
            Register here
        </a>
    </p>

</div>

<script>
    function togglePassword(id) {
        const passwordField = document.getElementById(id);

        if (passwordField.type === "password") {
            passwordField.type = "text";
        } else {
            passwordField.type = "password";
        }
    }
</script>

</body>
</html>