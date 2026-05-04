<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${category == null ? 'Nouvelle Catégorie' : 'Modifier Catégorie'} - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6fb; padding-top: 70px; }
        .card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.06); }
        .form-control, .form-select { border-radius: 10px; border: 2px solid #e9ecef; }
        .form-control:focus { border-color: #764ba2; box-shadow: 0 0 0 0.2rem rgba(118,75,162,0.15); }
    </style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container py-4" style="max-width: 550px;">
    <div class="d-flex align-items-center gap-3 mb-4">
        <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline-secondary btn-sm rounded-pill">
            <i class="fas fa-arrow-left me-1"></i>Retour
        </a>
        <h4 class="fw-bold mb-0">
            ${category == null ? 'Nouvelle Catégorie' : 'Modifier : '.concat(category.name)}
        </h4>
    </div>
    <div class="card p-4">
        <form method="post" action="${pageContext.request.contextPath}/admin/categories">
            <input type="hidden" name="action" value="${category == null ? 'create' : 'update'}">
            <c:if test="${category != null}">
                <input type="hidden" name="id" value="${category.id}">
            </c:if>
            <div class="mb-3">
                <label class="form-label fw-semibold">Nom de la catégorie *</label>
                <input type="text" class="form-control" name="name"
                       value="${category != null ? category.name : ''}" required
                       placeholder="Ex: Restauration, Animation, Technique...">
            </div>
            <div class="mb-4">
                <label class="form-label fw-semibold">Description</label>
                <textarea class="form-control" name="description" rows="3"
                          placeholder="Description du corps de métier...">${category != null ? category.description : ''}</textarea>
            </div>
            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary rounded-pill px-4">
                    <i class="fas fa-save me-2"></i>${category == null ? 'Créer' : 'Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline-secondary rounded-pill px-4">Annuler</a>
            </div>
        </form>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
