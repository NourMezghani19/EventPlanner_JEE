<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Équipe - ${event.name}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6fb; padding-top: 70px; }
        .card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.06); }
        .event-header { background: linear-gradient(135deg, #5f72bd, #9b23ea); color: white; border-radius: 15px; }
        .member-card { transition: transform 0.2s; }
        .member-card:hover { transform: translateY(-2px); }
        .avatar-lg { width: 60px; height: 60px; border-radius: 50%; display:flex; align-items:center; justify-content:center; font-size:1.5rem; font-weight:700; }
    </style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container-fluid px-4 py-4">
    <!-- Event Header -->
    <div class="event-header p-4 mb-4">
        <div class="d-flex justify-content-between align-items-start">
            <div>
                <a href="${pageContext.request.contextPath}/admin/events"
                   class="btn btn-sm btn-light rounded-pill mb-3 opacity-75">
                    <i class="fas fa-arrow-left me-1"></i>Retour aux événements
                </a>
                <h3 class="fw-bold mb-1"><i class="fas fa-star me-2"></i>${event.name}</h3>
                <p class="mb-1 opacity-80"><i class="fas fa-map-marker-alt me-2"></i>${event.location}</p>
                <p class="mb-0 opacity-80">
                    <i class="fas fa-calendar me-2"></i>${event.startDate}
                    <i class="fas fa-arrow-right mx-2"></i>${event.endDate}
                </p>
            </div>
            <div class="text-end">
                <div class="fs-1 fw-bold">${assignments.size()}</div>
                <div>Membres affectés</div>
            </div>
        </div>
    </div>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h5 class="fw-bold mb-0"><i class="fas fa-users me-2 text-primary"></i>Équipe de l'événement</h5>
        <a href="${pageContext.request.contextPath}/admin/assignments?action=new"
           class="btn btn-primary rounded-pill btn-sm">
            <i class="fas fa-plus me-1"></i>Ajouter un membre
        </a>
    </div>

    <div class="row g-3">
        <c:forEach var="a" items="${assignments}">
        <div class="col-md-4">
            <div class="card member-card p-3">
                <div class="d-flex align-items-center gap-3">
                    <div class="avatar-lg" style="background:#e0e7ff; color:#4f46e5;">
                        ${a.employee.fullName.substring(0,1)}
                    </div>
                    <div class="flex-grow-1">
                        <div class="fw-bold">${a.employee.fullName}</div>
                        <c:if test="${a.employee.category != null}">
                            <span class="badge bg-info text-dark small">${a.employee.category.name}</span>
                        </c:if>
                        <div class="text-muted small mt-1">
                            <i class="fas fa-clock me-1"></i>${a.startDate} → ${a.endDate}
                        </div>
                        <c:if test="${not empty a.notes}">
                            <div class="text-muted small fst-italic">${a.notes}</div>
                        </c:if>
                    </div>
                    <a href="${pageContext.request.contextPath}/admin/assignments?action=delete&id=${a.id}"
                       class="btn btn-sm btn-outline-danger"
                       onclick="return confirm('Retirer ce membre ?')">
                        <i class="fas fa-times"></i>
                    </a>
                </div>
            </div>
        </div>
        </c:forEach>
        <c:if test="${empty assignments}">
        <div class="col-12">
            <div class="card p-5 text-center text-muted">
                <i class="fas fa-users fa-3x mb-3 opacity-25"></i>
                <p>Aucun employé affecté à cet événement.</p>
                <a href="${pageContext.request.contextPath}/admin/assignments?action=new" class="btn btn-primary rounded-pill">
                    <i class="fas fa-plus me-1"></i>Ajouter le premier membre
                </a>
            </div>
        </div>
        </c:if>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
