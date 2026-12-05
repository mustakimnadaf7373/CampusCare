<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | CampusCare</title>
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

        main { max-width: 1200px; margin: 30px auto; padding: 0 20px; }

        .card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
        }

        h2 { color: #1e40af; margin-top: 0; }

        table { width: 100%; border-collapse: collapse; }

        th, td {
            text-align: left;
            padding: 13px;
            border-bottom: 1px solid #e2e8f0;
        }

        th { background: #eff6ff; }

        select {
            padding: 9px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
        }

        button {
            background: #2563eb;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 6px;
            cursor: pointer;
        }

        button:hover { background: #1d4ed8; }

        .empty { color: #64748b; padding: 15px 0; }

        @media(max-width: 750px) {
            .table-wrap { overflow-x: auto; }
            header { padding: 16px; }
        }
    </style>
</head>

<body>

<header>
    <h2 style="color:white;margin:0;">CampusCare Admin</h2>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
</header>

<main>

    <div class="card">
        <h2>Admin Dashboard</h2>
        <p>Welcome, ${sessionScope.loggedInUser.fullName}!</p>
        <p>Review student complaints and update their status.</p>
    </div>

    <div class="card">
        <h2>All Student Complaints</h2>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Student</th>
                    <th>Title</th>
                    <th>Category</th>
                    <th>Description</th>
                    <th>Date</th>
                    <th>Status</th>
                    <th>Update</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach var="complaint" items="${complaints}">
                    <tr>
                        <td>${complaint.id}</td>
                        <td><c:out value="${complaint.student.fullName}"/></td>
                        <td><c:out value="${complaint.title}"/></td>
                        <td><c:out value="${complaint.category}"/></td>
                        <td><c:out value="${complaint.description}"/></td>
                        <td>${complaint.submittedAt}</td>
                        <td><c:out value="${complaint.status}"/></td>
                        <td>
                            <form action="${pageContext.request.contextPath}/admin/complaint/update"
                                  method="post">

                                <input type="hidden" name="complaintId"
                                       value="${complaint.id}">

                                <select name="status">
                                    <option value="PENDING"
                                        ${complaint.status == 'PENDING' ? 'selected' : ''}>
                                        Pending
                                    </option>
                                    <option value="IN_PROGRESS"
                                        ${complaint.status == 'IN_PROGRESS' ? 'selected' : ''}>
                                        In Progress
                                    </option>
                                    <option value="RESOLVED"
                                        ${complaint.status == 'RESOLVED' ? 'selected' : ''}>
                                        Resolved
                                    </option>
                                </select>

                                <button type="submit">Update</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty complaints}">
                    <tr>
                        <td colspan="8" class="empty">
                            No complaints received yet.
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
