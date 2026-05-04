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
        body { background: #f0fdf4; padding-top: 70px; }
        .card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.06); }
        .event-header { background: linear-gradient(135deg, #11998e, #38ef7d); color: white; border-radius: 15px; }
        .member-card { transition: transform 0.2s; }
        .member-card:hover { transform: translateY(-2px); }
        .avatar-lg { width: 55px; height: 55px; border-radius: 50%; display:flex; align-items:center; justify-content:center; font-size:1.4rem; font-weight:700; }
        .me-highlight { border: 2px solid #11998e !important; }
    </style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container-fluid px-4 py-4">

    <!-- Event Header -->
    <div class="event-header p-4 mb-4">
        <a href="${pageContext.request.contextPath}/employee/planning"
           class="btn btn-sm btn-light rounded-pill mb-3 opacity-75">
            <i class="fas fa-arrow-left me-1"></i>Mon planning
        </a>
        <h3 class="fw-bold mb-1"><i class="fas fa-star me-2"></i>${event.name}</h3>
        <p class="mb-1 opacity-80"><i class="fas fa-map-marker-alt me-2"></i>${event.location}</p>
        <p class="mb-0 opacity-80">
            <i class="fas fa-calendar me-2"></i>${event.startDate}
            <i class="fas fa-arrow-right mx-2"></i>${event.endDate}
        </p>
        <c:if test="${not empty event.description}">
        <p class="mt-2 mb-0 opacity-80 fst-italic">${event.description}</p>
        </c:if>
    </div>

    <h5 class="fw-bold mb-3">
        <i class="fas fa-users me-2 text-success"></i>
        Équipe de l'événement
        <span class="badge bg-success ms-2">${assignments.size()} membre(s)</span>
    </h5>

    <div class="row g-3">
        <c:forEach var="a" items="${assignments}">
        <div class="col-md-4">
            <div class="card member-card p-3 ${a.employee.id == loggedUserId ? 'me-highlight' : ''}">
                <div class="d-flex align-items-center gap-3">
                    <div class="avatar-lg"
                         style="background: ${a.employee.id == loggedUserId ? '#dcfce7' : '#e0e7ff'};
                                color: ${a.employee.id == loggedUserId ? '#16a34a' : '#4f46e5'};">
                        ${a.employee.fullName.substring(0,1)}
                    </div>
                    <div>
                        <div class="fw-bold">
                            ${a.employee.fullName}
                            <c:if test="${a.employee.id == loggedUserId}">
                                <span class="badge bg-success ms-1" style="font-size:0.65rem;">Vous</span>
                            </c:if>
                        </div>
                        <c:if test="${a.employee.category != null}">
                            <span class="badge bg-info text-dark small">${a.employee.category.name}</span>
                        </c:if>
                        <div class="text-muted small mt-1">
                            <i class="fas fa-clock me-1"></i>${a.startDate} → ${a.endDate}
                        </div>
                        <c:if test="${not empty a.notes}">
                            <div class="text-muted small fst-italic mt-1">
                                <i class="fas fa-sticky-note me-1"></i>${a.notes}
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
        </c:forEach>

        <c:if test="${empty assignments}">
        <div class="col-12">
            <div class="card p-5 text-center text-muted">
                <i class="fas fa-users fa-3x mb-3 opacity-25"></i>
                <p>Aucun membre trouvé pour cet événement.</p>
            </div>
        </div>
        </c:if>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
