<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Affectations - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
    body { background: #f4f6fb; padding-top: 70px; } .card { border: none; border-radius: 15px; box-shadow: 0 2px 15px rgba(0,0,0,0.06); }
    :root {
          --rose:          #f43f5e;
          --rose-dark:     #be123c;
          --rose-mid:      #fb7185;
          --rose-soft:     #fecdd3;
          --rose-ultra:    #fff1f3;
          --peach:         #fb923c;
          --peach-soft:    #fed7aa;
          --peach-ultra:   #fff7ed;
          --mauve:         #c084fc;
          --mauve-soft:    #e9d5ff;
          --mauve-ultra:   #faf5ff;
          --amber:         #f59e0b;
          --amber-soft:    #fde68a;
          --amber-ultra:   #fffbeb;
          --cream:         #fdf6f8;
          --cream-2:       #fef0f3;
          --surface:       #ffffff;
          --text-1:        #1c0a10;
          --text-2:        #6b3748;
          --text-3:        #b08090;
          --border:        #fbd5dc;
          --border-2:      #fce7ec;
          --font-d:        'Playfair Display', serif;
          --font-b:        'Plus Jakarta Sans', sans-serif;
          --r:             16px;
        }
    .btn-new {
          display: inline-flex; align-items: center; gap: 0.4rem;
          background: linear-gradient(135deg, var(--rose), var(--rose-mid));
          color: white; font-size: 0.8rem; font-weight: 600;
          padding: 0.45rem 1rem; border-radius: 50px;
          text-decoration: none; border: none;
          box-shadow: 0 3px 12px rgba(244,63,94,0.35);
          transition: transform 0.18s, box-shadow 0.18s;
          font-family: var(--font-b);
        }
    </style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="container-fluid px-4 py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-0">Gestion des Affectations</h4>
        </div>
        <a href="${pageContext.request.contextPath}/admin/assignments?action=new" class="btn-new">
            <i class="fas fa-plus me-2"></i>Nouvelle affectation
        </a>
    </div>

    <c:if test="${param.success != null}">
    <div class="alert alert-success alert-dismissible fade show">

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
                            <th>Instructions</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="a" items="${assignments}">
                        <tr>
                            <td>
                                <div class="d-flex align-items-center gap-2">

                                    ${a.employee.fullName}
                                </div>
                            </td>
                            <td>
                                <c:if test="${a.employee.category != null}">
                                    <span>${a.employee.category.name}</span>
                                </c:if>
                            </td>
                            <td><strong>${a.event.name}</strong></td>
                            <td>${a.startDate}</td>
                            <td>${a.endDate}</td>
                            <td class="text-muted small">${a.notes}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/assignments?action=delete&id=${a.id}"
                                   class="btn btn-sm btn-outline-danger"
                                   onclick="return confirm('Supprimer cette affectation ?')">Supprimer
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
