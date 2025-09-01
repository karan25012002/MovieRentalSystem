<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Update Movie</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        /* Background gradient */
        body {
            background: linear-gradient(135deg, #f8f9fa, #e3f2fd, #e8f5e9);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        }

        /* Card styling */
        .custom-card {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .custom-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.25);
        }

        /* Heading style */
        h2 {
            font-weight: 700;
            color: #0d6efd;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.15);
        }

        /* Labels */
        .form-label {
            font-weight: 600;
            color: #444;
        }

        /* Inputs */
        .form-control {
            border-radius: 12px;
            border: 1px solid #ced4da;
            transition: all 0.2s ease-in-out;
        }

        .form-control:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 8px rgba(13,110,253,0.3);
        }

        /* Buttons */
        .btn-custom {
            border-radius: 12px;
            font-weight: 600;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
        }

        .btn-warning {
            background: linear-gradient(45deg, #ff9800, #ffc107);
            border: none;
        }

        .btn-warning:hover {
            background: linear-gradient(45deg, #e68900, #e6ac00);
            transform: scale(1.05);
        }

        .btn-secondary {
            background: linear-gradient(45deg, #6c757d, #adb5bd);
            border: none;
        }

        .btn-secondary:hover {
            background: linear-gradient(45deg, #495057, #868e96);
            transform: scale(1.05);
        }

        .btn-success {
            background: linear-gradient(45deg, #28a745, #5dd067);
            border: none;
        }

        .btn-success:hover {
            background: linear-gradient(45deg, #218838, #4bbf63);
            transform: scale(1.05);
        }

        /* Animations */
        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
        }

        .fade-in {
            animation: fadeIn 0.8s ease-in-out;
        }
    </style>
</head>
<body>

<div class="container fade-in">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <h2 class="text-center mb-4">✏️ Update Movie</h2>

            <form action="update" method="post" class="card p-4 custom-card">
                <!-- Hidden movie ID -->
                <input type="hidden" name="id" value="${param.id}"/>

                <div class="mb-3">
                    <label class="form-label">Movie Title</label>
                    <input type="text" class="form-control" value="${param.title}" disabled/>
                </div>

                <div class="mb-3">
                    <label class="form-label">Current Price</label>
                    <input type="text" class="form-control" value="${param.price}" disabled/>
                </div>

                <div class="mb-3">
                    <label class="form-label">New Rental Price</label>
                    <input type="number" name="rental_price" class="form-control" required/>
                </div>

                <button type="submit" class="btn btn-warning btn-custom w-100">Update Price</button>
                <a href="list" class="btn btn-secondary btn-custom w-100 mt-2">Cancel</a>
                <a href="addMovie.jsp" class="btn btn-success btn-custom w-100 mt-2">➕ Add New Movie</a>
            </form>
        </div>
    </div>
</div>

</body>
</html>
