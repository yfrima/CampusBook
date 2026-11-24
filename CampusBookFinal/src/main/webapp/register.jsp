<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Create an account | CampusBook</title>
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
                        <h1 class="h3 mb-4">Create an account</h1>
                                      
<% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-danger" role="alert">
        <%= request.getAttribute("error") %>
    </div>
<% } %>

                        <form method="post" action="${pageContext.request.contextPath}/register">
                            <div class="mb-3">
                                <label for="fullName" class="form-label">Full name</label>
                                <input type="text" class="form-control" id="fullName"
                                       name="full_name" placeholder="Enter Full Name" autocomplete="name" required>
                            </div>
                            <div class="mb-3">
                                <label for="email" class="form-label">University email</label>
                                <input type="email" class="form-control" id="email"
                                       name="email" placeholder="example@ajman.ac.ae" autocomplete="email" required>
                            </div>
                            <div class="mb-3">
                                <label for="password" class="form-label">Password</label>
                                <input type="password" class="form-control" id="password"
                                       name="password" autocomplete="new-password" required>
                            </div>
                            <button type="submit" class="btn btn-primary w-100">
                                Create account
                            </button>
                        </form>

                        <p class="mt-3 mb-0 text-center">
                            Already have an account? <a href="login.jsp">Sign in</a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </main>
</body>
</html>
