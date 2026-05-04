<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Catégories - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>body { background: #f4f6fb; padding-top: 70px; } .card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.06); }</style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container-fluid px-4 py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-0"><i class="fas fa-tags me-2 text-info"></i>Catégories / Corps de métiers</h4>
            <p class="text-muted mb-0">Définir les types d'intervenants</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/categories?action=new" class="btn btn-primary rounded-pill">
            <i class="fas fa-plus me-2"></i>Nouvelle catégorie
        </a>
    </div>

    <c:if test="${param.success != null}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="fas fa-check-circle me-2"></i>Opération réussie.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    </c:if>

    <div class="row g-3">
        <c:forEach var="cat" items="${categories}">
        <div class="col-md-4">
            <div class="card p-3">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <h6 class="fw-bold mb-1">
                            <span class="badge bg-info text-dark me-2">${cat.name}</span>
                        </h6>
                        <p class="text-muted small mb-0">${cat.description != null ? cat.description : 'Aucune description'}</p>
                    </div>
                    <div class="d-flex gap-1">
                        <a href="${pageContext.request.contextPath}/admin/categories?action=edit&id=${cat.id}"
                           class="btn btn-sm btn-outline-primary"><i class="fas fa-edit"></i></a>
                        <a href="${pageContext.request.contextPath}/admin/categories?action=delete&id=${cat.id}"
                           class="btn btn-sm btn-outline-danger"
                           onclick="return confirm('Supprimer cette catégorie ?')">
                            <i class="fas fa-trash"></i>
                        </a>
                    </div>
                </div>
            </div>
        </div>
        </c:forEach>
        <c:if test="${empty categories}">
        <div class="col-12">
            <div class="card p-5 text-center text-muted">
                <i class="fas fa-tags fa-3x mb-3 opacity-25"></i>
                <p>Aucune catégorie définie. Créez la première !</p>
            </div>
        </div>
        </c:if>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
