<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
            max-width: 420px;
            width: 100%;
        }
        .login-header {
            background: linear-gradient(135deg, #5f72bd, #9b23ea);
            padding: 2.5rem;
            text-align: center;
        }
        .login-header .logo-icon {
            font-size: 3rem;
            color: white;
            margin-bottom: 0.5rem;
        }
        .login-header h2 {
            color: white;
            font-weight: 700;
            margin: 0;
        }
        .login-header p {
            color: rgba(255,255,255,0.8);
            margin: 0;
            font-size: 0.9rem;
        }
        .login-body {
            background: white;
            padding: 2.5rem;
        }
        .form-floating .form-control {
            border-radius: 10px;
            border: 2px solid #e9ecef;
        }
        .form-floating .form-control:focus {
            border-color: #764ba2;
            box-shadow: 0 0 0 0.2rem rgba(118, 75, 162, 0.15);
        }
        .btn-login {
            background: linear-gradient(135deg, #667eea, #764ba2);
            border: none;
            border-radius: 10px;
            padding: 0.75rem;
            font-size: 1.05rem;
            font-weight: 600;
        }
        .btn-login:hover {
            opacity: 0.9;
            transform: translateY(-1px);
        }
        .demo-box {
            background: #f8f9ff;
            border: 1px solid #e0e7ff;
            border-radius: 10px;
            padding: 1rem;
            font-size: 0.85rem;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="login-card card mx-auto">
        <div class="login-header">
            <div class="logo-icon"><i class="fas fa-calendar-star"></i></div>
            <h2>Event Planner</h2>
            <p>Gestion de Personnel Événementiel</p>
        </div>
        <div class="login-body">
            <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-circle me-2"></i>
                <%= request.getAttribute("error") %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/login">
                <div class="form-floating mb-3">
                    <input type="text" class="form-control" id="username" name="username"
                           placeholder="Nom d'utilisateur" required autofocus>
                    <label for="username"><i class="fas fa-user me-2"></i>Nom d'utilisateur</label>
                </div>
                <div class="form-floating mb-4">
                    <input type="password" class="form-control" id="password" name="password"
                           placeholder="Mot de passe" required>
                    <label for="password"><i class="fas fa-lock me-2"></i>Mot de passe</label>
                </div>
                <button type="submit" class="btn btn-primary btn-login w-100 mb-4">
                    <i class="fas fa-sign-in-alt me-2"></i>Se connecter
                </button>
            </form>

            <div class="demo-box">
                <strong><i class="fas fa-info-circle me-1 text-primary"></i>Comptes de démonstration :</strong>
                <div class="mt-2">
                    <span class="badge bg-danger me-1">Admin</span>
                    <code>admin</code> / <code>admin123</code>
                </div>
                <div class="mt-1">
                    <span class="badge bg-success me-1">Employé</span>
                    <code>jean.dupont</code> / <code>pass123</code>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
