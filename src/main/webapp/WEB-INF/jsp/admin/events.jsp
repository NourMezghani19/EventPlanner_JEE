<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Événements - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>body { background: #f4f6fb; padding-top: 70px; } .card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.06); }</style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container-fluid px-4 py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-0"><i class="fas fa-calendar-alt me-2 text-warning"></i>Gestion des Événements</h4>
            <p class="text-muted mb-0">Créer et gérer les événements</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/events?action=new" class="btn btn-primary rounded-pill">
            <i class="fas fa-plus me-2"></i>Nouvel événement
        </a>
    </div>

    <c:if test="${param.success != null}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="fas fa-check-circle me-2"></i>Opération réussie.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    </c:if>

    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Événement</th>
                            <th>Lieu</th>
                            <th>Date début</th>
                            <th>Date fin</th>
                            <th>Description</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="event" items="${events}">
                        <tr>
                            <td>
                                <i class="fas fa-star text-warning me-2"></i>
                                <strong>${event.name}</strong>
                            </td>
                            <td><i class="fas fa-map-marker-alt text-danger me-1"></i>${event.location}</td>
                            <td><span class="badge bg-light text-dark border">${event.startDate}</span></td>
                            <td><span class="badge bg-light text-dark border">${event.endDate}</span></td>
                            <td class="text-muted small" style="max-width:200px; white-space:nowrap; overflow:hidden; text-overflow:ellipsis;">
                                ${event.description}
                            </td>
                            <td>
                                <div class="d-flex gap-1">
                                    <a href="${pageContext.request.contextPath}/admin/assignments?action=event&eventId=${event.id}"
                                       class="btn btn-sm btn-outline-info" title="Voir l'équipe">
                                        <i class="fas fa-users"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/admin/events?action=edit&id=${event.id}"
                                       class="btn btn-sm btn-outline-primary" title="Modifier">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/admin/events?action=delete&id=${event.id}"
                                       class="btn btn-sm btn-outline-danger" title="Supprimer"
                                       onclick="return confirm('Supprimer cet événement et toutes ses affectations ?')">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                        </c:forEach>
                        <c:if test="${empty events}">
                        <tr><td colspan="6" class="text-center text-muted py-4">Aucun événement créé.</td></tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
