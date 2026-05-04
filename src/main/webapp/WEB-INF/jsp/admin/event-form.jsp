<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${event == null ? 'Nouvel Événement' : 'Modifier Événement'} - Event Planner</title>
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
<div class="container py-4" style="max-width: 650px;">
    <div class="d-flex align-items-center gap-3 mb-4">
        <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-outline-secondary btn-sm rounded-pill">
            <i class="fas fa-arrow-left me-1"></i>Retour
        </a>
        <h4 class="fw-bold mb-0">
            ${event == null ? 'Nouvel Événement' : 'Modifier l\'événement'}
        </h4>
    </div>
    <div class="card p-4">
        <form method="post" action="${pageContext.request.contextPath}/admin/events">
            <input type="hidden" name="action" value="${event == null ? 'create' : 'update'}">
            <c:if test="${event != null}">
                <input type="hidden" name="id" value="${event.id}">
            </c:if>
            <div class="row g-3">
                <div class="col-12">
                    <label class="form-label fw-semibold">Nom de l'événement *</label>
                    <input type="text" class="form-control" name="name"
                           value="${event != null ? event.name : ''}" required
                           placeholder="Ex: Mariage de M. X, Conférence Tech...">
                </div>
                <div class="col-12">
                    <label class="form-label fw-semibold">Lieu</label>
                    <input type="text" class="form-control" name="location"
                           value="${event != null ? event.location : ''}"
                           placeholder="Adresse ou lieu de l'événement">
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Date de début *</label>
                    <input type="date" class="form-control" name="startDate"
                           value="${event != null ? event.startDate : ''}" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Date de fin *</label>
                    <input type="date" class="form-control" name="endDate"
                           value="${event != null ? event.endDate : ''}" required>
                </div>
                <div class="col-12">
                    <label class="form-label fw-semibold">Description</label>
                    <textarea class="form-control" name="description" rows="4"
                              placeholder="Détails de l'événement...">${event != null ? event.description : ''}</textarea>
                </div>
            </div>
            <div class="d-flex gap-2 mt-4">
                <button type="submit" class="btn btn-primary rounded-pill px-4">
                    <i class="fas fa-save me-2"></i>${event == null ? 'Créer l\'événement' : 'Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-outline-secondary rounded-pill px-4">Annuler</a>
            </div>
        </form>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
