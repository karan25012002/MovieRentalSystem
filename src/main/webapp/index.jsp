<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!doctype html>
<html>
<head>
    <title>Movie Rental System</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f8f9fa; }
        .table thead { background: #0d6efd; color: white; }
        .table-hover tbody tr:hover { background-color: #eef4ff; }
        .navbar { border-radius: 0.5rem; }
    </style>
</head>
<body>

<div class="container my-4">
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4 px-3">
        <a class="navbar-brand fw-bold" href="#">🎬 Movie Rental</a>
        <div class="ms-auto">
            <!-- Add button opens addMovie.jsp -->
            <a href="addMovie.jsp" class="btn btn-light btn-sm">➕ Add New Movie</a>
        </div>
    </nav>

    <h2 class="mb-3">📃 Movie List</h2>

    <div class="card shadow-sm">
        <div class="card-body">
            <table class="table table-hover align-middle">
                <thead>
                <tr>
                    <th>Title</th>
                    <th>Price (₹)</th>
                    <th>Director</th>
                    <th>Nationality</th>
                    <th style="width: 220px;">Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="row" items="${movies}">
                    <tr>
                        <td class="fw-semibold">${row[0]}</td>
                        <td>₹${row[1]}</td>
                        <td>${row[2]}</td>
                        <td>${row[3]}</td>
                        <td>
                            <!-- Update button goes to updateMovie.jsp -->
                            <a href="updateMovie.jsp?id=${row[4]}" class="btn btn-sm btn-warning">✏ Update</a>

                            <!-- Delete servlet -->
                            <a href="deleteMovie?id=${row[4]}" class="btn btn-sm btn-danger"
                               onclick="return confirm('Are you sure you want to delete this movie?')">🗑 Delete</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>
