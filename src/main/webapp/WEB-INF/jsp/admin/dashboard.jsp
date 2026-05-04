<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de bord - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6fb; padding-top: 70px; }
        .stat-card { border: none; border-radius: 15px; color: white; transition: transform 0.2s; }
        .stat-card:hover { transform: translateY(-3px); }
        .stat-card .icon { font-size: 2.5rem; opacity: 0.8; }
        .card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.06); }
        .event-badge { font-size: 0.75rem; }
    </style>
</head>
<body>
<%@ include file="navbar.jsp" %>

<div class="container-fluid px-4 py-4">
    <h4 class="fw-bold mb-1"><i class="fas fa-tachometer-alt me-2 text-purple"></i>Tableau de bord</h4>
    <p class="text-muted mb-4">Bienvenue, <strong>${sessionScope.loggedUser.fullName}</strong></p>

    <!-- Stats Cards -->
    <div class="row g-4 mb-4">
        <div class="col-md-3">
            <div class="stat-card card p-4" style="background: linear-gradient(135deg,#667eea,#764ba2)">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="fs-1 fw-bold">${totalEmployees}</div>
                        <div>Employés</div>
                    </div>
                    <div class="icon"><i class="fas fa-users"></i></div>
                </div>
                <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-sm btn-light mt-3 w-100">Gérer</a>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card card p-4" style="background: linear-gradient(135deg,#f093fb,#f5576c)">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="fs-1 fw-bold">${totalEvents}</div>
                        <div>Événements</div>
                    </div>
                    <div class="icon"><i class="fas fa-calendar-alt"></i></div>
                </div>
                <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-sm btn-light mt-3 w-100">Gérer</a>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card card p-4" style="background: linear-gradient(135deg,#4facfe,#00f2fe)">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="fs-1 fw-bold">${totalCategories}</div>
                        <div>Catégories</div>
                    </div>
                    <div class="icon"><i class="fas fa-tags"></i></div>
                </div>
                <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-sm btn-light mt-3 w-100">Gérer</a>
            </div>
        </div>
        <div class="col-md-3">
            <div class="stat-card card p-4" style="background: linear-gradient(135deg,#43e97b,#38f9d7)">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="fs-1 fw-bold">${totalAssignments}</div>
                        <div>Affectations</div>
                    </div>
                    <div class="icon"><i class="fas fa-user-check"></i></div>
                </div>
                <a href="${pageContext.request.contextPath}/admin/assignments" class="btn btn-sm btn-light mt-3 w-100">Gérer</a>
            </div>
        </div>
    </div>

    <!-- Recent Events -->
    <div class="card">
        <div class="card-header bg-white d-flex justify-content-between align-items-center py-3">
            <h6 class="mb-0 fw-bold"><i class="fas fa-calendar me-2 text-primary"></i>Événements récents</h6>
            <a href="${pageContext.request.contextPath}/admin/events?action=new" class="btn btn-sm btn-primary rounded-pill">
                <i class="fas fa-plus me-1"></i>Nouvel événement
            </a>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Événement</th>
                            <th>Lieu</th>
                            <th>Date début</th>
                            <th>Date fin</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="event" items="${recentEvents}">
                        <tr>
                            <td><strong>${event.name}</strong></td>
                            <td><i class="fas fa-map-marker-alt text-danger me-1"></i>${event.location}</td>
                            <td>${event.startDate}</td>
                            <td>${event.endDate}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/assignments?action=event&eventId=${event.id}"
                                   class="btn btn-sm btn-outline-primary">
                                    <i class="fas fa-users me-1"></i>Équipe
                                </a>
                            </td>
                        </tr>
                        </c:forEach>
                        <c:if test="${empty recentEvents}">
                        <tr><td colspan="5" class="text-center text-muted py-4">Aucun événement créé.</td></tr>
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
