<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html>
<head>
    <title>Delete Movie</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2>⚠️ Delete Movie</h2>
    <p>Are you sure you want to delete this movie?</p>
    <a href="delete?id=${param.id}" class="btn btn-danger">Yes, Delete</a>
    <a href="list" class="btn btn-secondary">Cancel</a>
</div>
</body>
</html>
