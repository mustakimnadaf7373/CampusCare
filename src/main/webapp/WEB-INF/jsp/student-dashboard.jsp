<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard | CampusCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * { box-sizing: border-box; font-family: Arial, sans-serif; }

        body { margin: 0; background: #f1f5f9; color: #1e293b; }

        header {
            background: #1e40af;
            color: white;
            padding: 18px 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header a { color: white; text-decoration: none; }

        main { max-width: 1100px; margin: 30px auto; padding: 0 20px; }

        .card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
        }

        h2 { margin-top: 0; color: #1e40af; }

        input, select, textarea {
            width: 100%;
            padding: 12px;
            margin: 8px 0 16px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
        }

        textarea { min-height: 110px; resize: vertical; }

        button {
            background: #2563eb;
            color: white;
            border: none;
            padding: 12px 22px;
            border-radius: 7px;
            cursor: pointer;
        }

        table { width: 100%; border-collapse: collapse; }

        th, td {
            text-align: left;
            padding: 13px;
            border-bottom: 1px solid #e2e8f0;
        }

        th { background: #eff6ff; }

        .status { font-weight: bold; }

        .empty { color: #64748b; padding: 15px 0; }

        @media(max-width: 650px) {
            .table-wrap { overflow-x: auto; }
            header { padding: 16px; }
        }
    </style>
</head>

<body>

<header>
    <h2 style="color:white;margin:0;">CampusCare</h2>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
</header>

<main>

    <div class="card">
        <h2>Student Dashboard</h2>
        <p>Welcome, ${sessionScope.loggedInUser.fullName}!</p>
        <p>Submit a complaint and track its progress here.</p>
    </div>

    <div class="card">
        <h2>Submit a Complaint</h2>

        <form action="${pageContext.request.contextPath}/student/complaint/submit"
              method="post">

            <label>Complaint Title</label>
            <input type="text" name="title"
                   placeholder="Enter complaint title" required>

            <label>Category</label>
            <select name="category" required>
                <option value="">Select Category</option>
                <option value="Infrastructure">Infrastructure</option>
                <option value="Academics">Academics</option>
                <option value="Hostel">Hostel</option>
                <option value="Library">Library</option>
                <option value="Other">Other</option>
            </select>

            <label>Description</label>
            <textarea name="description"
                      placeholder="Describe your complaint..."
                      required></textarea>

            <button type="submit">Submit Complaint</button>
        </form>
    </div>

    <div class="card">
        <h2>My Complaints</h2>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Category</th>
                    <th>Date</th>
                    <th>Status</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach var="complaint" items="${complaints}">
                    <tr>
                        <td>${complaint.id}</td>
                        <td><c:out value="${complaint.title}"/></td>
                        <td><c:out value="${complaint.category}"/></td>
                        <td>${complaint.submittedAt}</td>
                        <td class="status">
                            <c:out value="${complaint.status}"/>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty complaints}">
                    <tr>
                        <td colspan="5" class="empty">
                            No complaints submitted yet.
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>

</main>
</body>
</html>
