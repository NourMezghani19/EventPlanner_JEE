<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des Employés - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background: #f4f6fb; padding-top: 70px; }
        .card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.06); }
        .avatar { width: 38px; height: 38px; border-radius: 50%; display:inline-flex; align-items:center; justify-content:center; font-weight:700; font-size:0.9rem; }
    </style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container-fluid px-4 py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-0"><i class="fas fa-users me-2 text-primary"></i>Gestion des Employés</h4>
            <p class="text-muted mb-0">Gérer les comptes prestataires</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/users?action=new" class="btn btn-primary rounded-pill">
            <i class="fas fa-plus me-2"></i>Nouvel employé
        </a>
    </div>

    <c:if test="${param.success != null}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="fas fa-check-circle me-2"></i>
        <c:choose>
            <c:when test="${param.success == 'created'}">Employé créé avec succès.</c:when>
            <c:when test="${param.success == 'updated'}">Employé modifié avec succès.</c:when>
            <c:when test="${param.success == 'deleted'}">Employé supprimé avec succès.</c:when>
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
                            <th>Nom d'utilisateur</th>
                            <th>Email</th>
                            <th>Catégorie</th>
                            <th>Rôle</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="user" items="${users}">
                        <tr>
                            <td>
                                <div class="d-flex align-items-center gap-2">
                                    <div class="avatar" style="background:#e0e7ff; color:#4f46e5;">
                                        ${user.fullName.substring(0,1)}
                                    </div>
                                    <strong>${user.fullName}</strong>
                                </div>
                            </td>
                            <td><code>${user.username}</code></td>
                            <td>${user.email}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${user.category != null}">
                                        <span class="badge bg-info text-dark">${user.category.name}</span>
                                    </c:when>
                                    <c:otherwise><span class="text-muted">—</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${user.role == 'ADMIN'}">
                                        <span class="badge bg-danger">Administrateur</span>
                                    </c:when>
                                    <c:otherwise><span class="badge bg-success">Employé</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${user.role != 'ADMIN'}">
                                <a href="${pageContext.request.contextPath}/admin/users?action=edit&id=${user.id}"
                                   class="btn btn-sm btn-outline-primary me-1">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/users?action=delete&id=${user.id}"
                                   class="btn btn-sm btn-outline-danger"
                                   onclick="return confirm('Supprimer cet employé ?')">
                                    <i class="fas fa-trash"></i>
                                </a>
                                </c:if>
                            </td>
                        </tr>
                        </c:forEach>
                        <c:if test="${empty users}">
                        <tr><td colspan="6" class="text-center text-muted py-4">Aucun utilisateur trouvé.</td></tr>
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
