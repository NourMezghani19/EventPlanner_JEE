<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${user == null ? 'Nouvel Employé' : 'Modifier Employé'} - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6fb; padding-top: 70px; }
        .card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.06); }
        .form-control, .form-select { border-radius: 10px; border: 2px solid #e9ecef; }
        .form-control:focus, .form-select:focus { border-color: #764ba2; box-shadow: 0 0 0 0.2rem rgba(118,75,162,0.15); }
    </style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container py-4" style="max-width: 650px;">
    <div class="d-flex align-items-center gap-3 mb-4">
        <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-outline-secondary btn-sm rounded-pill">
            <i class="fas fa-arrow-left me-1"></i>Retour
        </a>
        <h4 class="fw-bold mb-0">
            <c:choose>
                <c:when test="${user == null}"><i class="fas fa-user-plus me-2 text-primary"></i>Nouvel Employé</c:when>
                <c:otherwise><i class="fas fa-user-edit me-2 text-warning"></i>Modifier : ${user.fullName}</c:otherwise>
            </c:choose>
        </h4>
    </div>

    <c:if test="${error != null}">
    <div class="alert alert-danger"><i class="fas fa-exclamation-circle me-2"></i>${error}</div>
    </c:if>

    <div class="card p-4">
        <form method="post" action="${pageContext.request.contextPath}/admin/users">
            <input type="hidden" name="action" value="${user == null ? 'create' : 'update'}">
            <c:if test="${user != null}">
                <input type="hidden" name="id" value="${user.id}">
            </c:if>

            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Nom complet *</label>
                    <input type="text" class="form-control" name="fullName"
                           value="${user != null ? user.fullName : ''}" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Email *</label>
                    <input type="email" class="form-control" name="email"
                           value="${user != null ? user.email : ''}" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Nom d'utilisateur *</label>
                    <input type="text" class="form-control" name="username"
                           value="${user != null ? user.username : ''}"
                           ${user != null ? 'readonly' : 'required'}>
                    <c:if test="${user != null}">
                        <small class="text-muted">Le nom d'utilisateur ne peut pas être modifié.</small>
                    </c:if>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">
                        Mot de passe ${user != null ? '(laisser vide = inchangé)' : '*'}
                    </label>
                    <input type="password" class="form-control" name="password"
                           ${user == null ? 'required' : ''}>
                </div>
                <div class="col-12">
                    <label class="form-label fw-semibold">Catégorie (corps de métier)</label>
                    <select class="form-select" name="categoryId">
                        <option value="">-- Sélectionner une catégorie --</option>
                        <c:forEach var="cat" items="${categories}">
                            <option value="${cat.id}"
                                ${user != null && user.category != null && user.category.id == cat.id ? 'selected' : ''}>
                                ${cat.name}
                            </option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <div class="d-flex gap-2 mt-4">
                <button type="submit" class="btn btn-primary rounded-pill px-4">
                    <i class="fas fa-save me-2"></i>${user == null ? 'Créer l\'employé' : 'Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-outline-secondary rounded-pill px-4">
                    Annuler
                </a>
            </div>
        </form>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
