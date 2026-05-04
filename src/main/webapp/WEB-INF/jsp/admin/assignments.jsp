<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Affectations - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>body { background: #f4f6fb; padding-top: 70px; } .card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.06); }</style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container-fluid px-4 py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-0"><i class="fas fa-user-check me-2 text-success"></i>Gestion des Affectations</h4>
            <p class="text-muted mb-0">Assigner les employés aux événements</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/assignments?action=new" class="btn btn-primary rounded-pill">
            <i class="fas fa-plus me-2"></i>Nouvelle affectation
        </a>
    </div>

    <c:if test="${param.success != null}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="fas fa-check-circle me-2"></i>
        <c:choose>
            <c:when test="${param.success == 'created'}">Affectation créée avec succès.</c:when>
            <c:when test="${param.success == 'deleted'}">Affectation supprimée.</c:when>
        </c:choose>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    </c:if>

    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Employé</th>
                            <th>Catégorie</th>
                            <th>Événement</th>
                            <th>Du</th>
                            <th>Au</th>
                            <th>Notes</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="a" items="${assignments}">
                        <tr>
                            <td>
                                <div class="d-flex align-items-center gap-2">
                                    <div style="width:32px;height:32px;border-radius:50%;background:#e0e7ff;color:#4f46e5;display:flex;align-items:center;justify-content:center;font-weight:700;font-size:0.85rem;">
                                        ${a.employee.fullName.substring(0,1)}
                                    </div>
                                    ${a.employee.fullName}
                                </div>
                            </td>
                            <td>
                                <c:if test="${a.employee.category != null}">
                                    <span class="badge bg-info text-dark">${a.employee.category.name}</span>
                                </c:if>
                            </td>
                            <td><strong>${a.event.name}</strong></td>
                            <td>${a.startDate}</td>
                            <td>${a.endDate}</td>
                            <td class="text-muted small">${a.notes}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/assignments?action=delete&id=${a.id}"
                                   class="btn btn-sm btn-outline-danger"
                                   onclick="return confirm('Supprimer cette affectation ?')">
                                    <i class="fas fa-unlink"></i>
                                </a>
                            </td>
                        </tr>
                        </c:forEach>
                        <c:if test="${empty assignments}">
                        <tr><td colspan="7" class="text-center text-muted py-4">Aucune affectation créée.</td></tr>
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
