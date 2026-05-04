<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Erreur - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6fb; display: flex; align-items: center; justify-content: center; min-height: 100vh; }
    </style>
</head>
<body>
<div class="text-center p-5">
    <i class="fas fa-exclamation-triangle fa-5x text-warning mb-4"></i>
    <h1 class="fw-bold">Oops !</h1>
    <p class="text-muted fs-5">Une erreur s'est produite. La page demandée est introuvable ou inaccessible.</p>
    <a href="javascript:history.back()" class="btn btn-primary rounded-pill me-2">
        <i class="fas fa-arrow-left me-2"></i>Retour
    </a>
    <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-secondary rounded-pill">
        <i class="fas fa-home me-2"></i>Accueil
    </a>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
