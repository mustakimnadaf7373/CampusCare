<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Student Registration | CampusCare</title>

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
            justify-content: center;
            align-items: center;
            background: #f1f5f9;
            padding: 20px;
        }

        .register-box {
            width: 100%;
            max-width: 450px;
            background: white;
            padding: 30px;
            border-radius: 14px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        }

        h1 {
            text-align: center;
            color: #1e40af;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #64748b;
            margin-bottom: 22px;
        }

        .field-label {
            display: block;
            margin: 13px 0 7px;
            color: #334155;
            font-weight: bold;
        }

        .form-input {
            width: 100%;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            outline: none;
            font-size: 16px;
        }

        .form-input:focus {
            border-color: #2563eb;
        }

        .show-password {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-top: 10px;
            font-size: 14px;
            color: #334155;
            cursor: pointer;
        }

        .show-password input {
            width: auto;
            cursor: pointer;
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

        .login-link {
            text-align: center;
            margin-top: 20px;
            color: #64748b;
        }

        a {
            color: #2563eb;
            text-decoration: none;
        }

        @media (max-width: 480px) {
            .register-box {
                padding: 22px;
            }
        }
    </style>
</head>

<body>

<%
    String registrationError =
            (String) request.getAttribute("error");
%>

<div class="register-box">

    <h1>CampusCare</h1>

    <p class="subtitle">Create your student account</p>

    <% if (registrationError != null && !registrationError.isEmpty()) { %>

    <div class="error">
        <%= registrationError %>
    </div>

    <% } %>

    <form action="${pageContext.request.contextPath}/register"
          method="post"
          autocomplete="off">

        <label class="field-label" for="fullName">Full Name</label>
        <input class="form-input"
               type="text"
               id="fullName"
               name="fullName"
               placeholder="Enter your full name"
               autocomplete="off"
               required>

        <label class="field-label" for="studentId">Student ID</label>
        <input class="form-input"
               type="text"
               id="studentId"
               name="studentId"
               placeholder="Enter your student ID"
               autocomplete="off"
               required>

        <label class="field-label" for="email">Email Address</label>
        <input class="form-input"
               type="email"
               id="email"
               name="email"
               placeholder="Enter your email"
               autocomplete="off"
               required>

        <label class="field-label" for="department">Department</label>
        <input class="form-input"
               type="text"
               id="department"
               name="department"
               placeholder="Enter your department"
               autocomplete="off"
               required>

        <label class="field-label" for="registerPassword">Password</label>
        <input class="form-input"
               type="password"
               id="registerPassword"
               name="password"
               placeholder="Create your password"
               autocomplete="new-password"
               required>

        <label class="show-password">
            <input type="checkbox"
                   onclick="togglePassword('registerPassword')">
            Show Password
        </label>

        <button type="submit">Create Account</button>

    </form>

    <p class="login-link">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login">
            Login here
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