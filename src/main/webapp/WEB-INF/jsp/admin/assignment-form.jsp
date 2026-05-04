<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Nouvelle Affectation - Event Planner</title>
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
        <a href="${pageContext.request.contextPath}/admin/assignments" class="btn btn-outline-secondary btn-sm rounded-pill">
            <i class="fas fa-arrow-left me-1"></i>Retour
        </a>
        <h4 class="fw-bold mb-0"><i class="fas fa-user-check me-2 text-success"></i>Nouvelle Affectation</h4>
    </div>

    <c:if test="${error != null}">
    <div class="alert alert-danger"><i class="fas fa-exclamation-circle me-2"></i>${error}</div>
    </c:if>

    <div class="card p-4">
        <form method="post" action="${pageContext.request.contextPath}/admin/assignments">
            <div class="row g-3">
                <div class="col-12">
                    <label class="form-label fw-semibold">Employé *</label>
                    <select class="form-select" name="employeeId" required>
                        <option value="">-- Sélectionner un employé --</option>
                        <c:forEach var="emp" items="${employees}">
                            <option value="${emp.id}">
                                ${emp.fullName}
                                <c:if test="${emp.category != null}"> (${emp.category.name})</c:if>
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-12">
                    <label class="form-label fw-semibold">Événement *</label>
                    <select class="form-select" name="eventId" required>
                        <option value="">-- Sélectionner un événement --</option>
                        <c:forEach var="event" items="${events}">
                            <option value="${event.id}">${event.name} (${event.startDate} → ${event.endDate})</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Date de début d'intervention *</label>
                    <input type="date" class="form-control" name="startDate" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Date de fin d'intervention *</label>
                    <input type="date" class="form-control" name="endDate" required>
                </div>
                <div class="col-12">
                    <label class="form-label fw-semibold">Notes / Instructions</label>
                    <textarea class="form-control" name="notes" rows="3"
                              placeholder="Instructions particulières pour cet employé..."></textarea>
                </div>
            </div>
            <div class="d-flex gap-2 mt-4">
                <button type="submit" class="btn btn-success rounded-pill px-4">
                    <i class="fas fa-user-check me-2"></i>Affecter l'employé
                </button>
                <a href="${pageContext.request.contextPath}/admin/assignments" class="btn btn-outline-secondary rounded-pill px-4">Annuler</a>
            </div>
        </form>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
