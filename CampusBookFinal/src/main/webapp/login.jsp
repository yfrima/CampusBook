<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sign in | CampusBook</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
    <main class="container py-5">
        <div class="row justify-content-center">
            <div class="col-sm-10 col-md-6 col-lg-4">
                <div class="card border-0 shadow-sm">
                    <div class="card-body p-4">
                        <p class="text-primary fw-bold mb-2">CampusBook</p>
                        <h1 class="h3 mb-4">Sign in</h1>
                        
                        
<% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-danger" role="alert">
        <%= request.getAttribute("error") %>
    </div>
<% } %>


                        <form method="post" action="${pageContext.request.contextPath}/login">
                            <div class="mb-3">
                                <label for="email" class="form-label">University email</label>
                                <input type="email" class="form-control" id="email"
                                       name="email" placeholder="example@ajman.ac.ae" autocomplete="username" required>
                            </div>

                            <div class="mb-3">
                                <label for="password" class="form-label">Password</label>
                                <input type="password" class="form-control" id="password"
                                       name="password" autocomplete="current-password" required>
                            </div>

                            <button type="submit" class="btn btn-primary w-100">Sign in</button>
                        </form>

                        <p class="mt-3 mb-0 text-center">
                            New to CampusBook? <a href="register.jsp">Create an account</a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </main>
</body>
</html>
