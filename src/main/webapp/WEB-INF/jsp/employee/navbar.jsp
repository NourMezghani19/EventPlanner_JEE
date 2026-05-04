<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar navbar-expand-lg navbar-dark fixed-top" style="background: linear-gradient(135deg, #11998e, #38ef7d);">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/employee/planning">
            <i class="fas fa-calendar-star me-2"></i>Event Planner
            <span class="badge bg-light ms-2" style="font-size:0.65rem; color:#11998e;">EMPLOYÉ</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/employee/planning">
                        <i class="fas fa-calendar-check me-1"></i>Mon Planning
                    </a>
                </li>
            </ul>
            <ul class="navbar-nav">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                        <i class="fas fa-user-circle me-1"></i>${sessionScope.loggedUser.fullName}
                        <c:if test="${sessionScope.loggedUser.category != null}">
                            <span class="badge bg-light ms-1" style="color:#11998e; font-size:0.7rem;">
                                ${sessionScope.loggedUser.category.name}
                            </span>
                        </c:if>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout">
                            <i class="fas fa-sign-out-alt me-2"></i>Déconnexion
                        </a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>
