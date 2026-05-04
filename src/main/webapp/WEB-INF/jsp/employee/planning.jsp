<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mon Planning - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f0fdf4; padding-top: 70px; }
        .card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.06); }
        .event-card { transition: transform 0.2s, box-shadow 0.2s; cursor: pointer; border-left: 5px solid #11998e !important; }
        .event-card:hover { transform: translateY(-3px); box-shadow: 0 8px 25px rgba(0,0,0,0.12) !important; }
        .welcome-banner { background: linear-gradient(135deg, #11998e, #38ef7d); color: white; border-radius: 15px; }
        .status-badge { font-size: 0.75rem; }
    </style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container-fluid px-4 py-4">

    <!-- Welcome Banner -->
    <div class="welcome-banner p-4 mb-4">
        <div class="row align-items-center">
            <div class="col">
                <h4 class="fw-bold mb-1">
                    <i class="fas fa-sun me-2"></i>
                    Bonjour, ${sessionScope.loggedUser.fullName} !
                </h4>
                <p class="mb-0 opacity-80">
                    <c:if test="${sessionScope.loggedUser.category != null}">
                        <i class="fas fa-briefcase me-2"></i>${sessionScope.loggedUser.category.name} ·
                    </c:if>
                    <i class="fas fa-calendar-check me-1"></i>
                    Vous avez <strong>${assignments.size()}</strong> événement(s) planifié(s)
                </p>
            </div>
            <div class="col-auto">
                <i class="fas fa-calendar-alt fa-3x opacity-50"></i>
            </div>
        </div>
    </div>

    <h5 class="fw-bold mb-3"><i class="fas fa-list-check me-2 text-success"></i>Mes Événements Affectés</h5>

    <c:choose>
        <c:when test="${empty assignments}">
        <div class="card p-5 text-center text-muted">
            <i class="fas fa-calendar-times fa-4x mb-3 opacity-25"></i>
            <h5>Aucun événement planifié</h5>
            <p>Vous n'avez pas encore été affecté à des événements.</p>
        </div>
        </c:when>
        <c:otherwise>
        <div class="row g-3">
            <c:forEach var="a" items="${assignments}">
            <div class="col-md-6 col-lg-4">
                <div class="card event-card p-4"
                     onclick="window.location='${pageContext.request.contextPath}/employee/team?eventId=${a.event.id}'">
                    <div class="d-flex justify-content-between align-items-start mb-3">
                        <div class="fs-5 fw-bold" style="color: #1a1a2e;">${a.event.name}</div>
                        <i class="fas fa-external-link-alt text-success opacity-50"></i>
                    </div>

                    <div class="text-muted small mb-2">
                        <i class="fas fa-map-marker-alt text-danger me-2"></i>${a.event.location}
                    </div>

                    <div class="d-flex gap-2 mb-3">
                        <span class="badge bg-light text-dark border">
                            <i class="fas fa-calendar me-1 text-success"></i>${a.event.startDate}
                        </span>
                        <span class="text-muted">→</span>
                        <span class="badge bg-light text-dark border">${a.event.endDate}</span>
                    </div>

                    <hr class="my-2">

                    <div class="small">
                        <div class="fw-semibold text-muted mb-1">Votre période d'intervention :</div>
                        <div>
                            <i class="fas fa-clock text-success me-2"></i>
                            Du <strong>${a.startDate}</strong> au <strong>${a.endDate}</strong>
                        </div>
                        <c:if test="${not empty a.notes}">
                        <div class="mt-2 p-2 bg-light rounded fst-italic text-muted">
                            <i class="fas fa-sticky-note me-1"></i>${a.notes}
                        </div>
                        </c:if>
                    </div>

                    <div class="mt-3">
                        <span class="btn btn-sm btn-outline-success rounded-pill w-100">
                            <i class="fas fa-users me-2"></i>Voir l'équipe
                        </span>
                    </div>
                </div>
            </div>
            </c:forEach>
        </div>
        </c:otherwise>
    </c:choose>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
