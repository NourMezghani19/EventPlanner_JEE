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
        :root {
            --p-mauve: #c084fc;
            --p-pink:  #f472b6;
            --p-blue:  #38bdf8;
            --p-mauve-soft: rgba(192, 132, 252, 0.1);
        }

        body {
            background: #ffffff;
            font-family: 'Plus Jakarta Sans', sans-serif;
            padding-top: 110px;
            min-height: 100vh;
        }

        /* Mesh Gradient Background */
        .mesh-bg {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            z-index: -1;
            background:
                radial-gradient(at 100% 100%, rgba(192, 132, 252, 0.08) 0, transparent 50%),
                radial-gradient(at 0% 100%, rgba(56, 189, 248, 0.08) 0, transparent 50%);
        }

        .event-hero {
            background: white;
            border-radius: 30px;
            padding: 2.5rem;
            margin-bottom: 2.5rem;
            border: 1px solid rgba(192, 132, 252, 0.15);
            box-shadow: 0 10px 30px rgba(192, 132, 252, 0.05);
            position: relative;
            overflow: hidden;
        }

        /* Décoration subtile en arrière-plan du hero */
        .event-hero::after {
            content: "\f005"; font-family: "Font Awesome 6 Free"; font-weight: 900;
            position: absolute; right: -20px; bottom: -20px;
            font-size: 10rem; color: var(--p-mauve); opacity: 0.03;
        }

        .btn-back {
            background: var(--p-mauve-soft);
            color: var(--p-mauve);
            border: none;
            border-radius: 12px;
            padding: 0.5rem 1rem;
            font-weight: 700;
            font-size: 0.85rem;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
        }

        .btn-back:hover {
            background: var(--p-mauve);
            color: white;
            transform: translateX(-5px);
        }

        .event-title {
            font-family: 'Playfair Display', serif;
            font-weight: 800;
            font-size: 2.2rem;
            margin-top: 1rem;
            color: #0f172a;
        }

        .info-pill {
            background: #f8fafc;
            border: 1px solid #f1f5f9;
            padding: 6px 15px;
            border-radius: 50px;
            font-size: 0.85rem;
            color: #64748b;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .member-card {
            background: white;
            border-radius: 22px;
            padding: 1.5rem;
            height: 100%;
            transition: all 0.3s ease;
            position: relative;
        }

        .member-card:hover {
            transform: translateY(-8px);
        }

        /* Style spécial pour "Moi" */
        .me-highlight {
            border: 2px solid var(--p-mauve) !important;
            background: linear-gradient(to bottom right, white, #fdfcfd);
        }

        .avatar-lg {
            width: 60px; height: 60px;
            border-radius: 18px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.5rem; font-weight: 800;
            box-shadow: 0 8px 15px rgba(0,0,0,0.05);
        }

        .category-badge {
            font-size: 0.65rem;
            font-weight: 800;
            text-transform: uppercase;
            padding: 4px 10px;
            border-radius: 6px;
            background: rgba(56, 189, 248, 0.1);
            color: var(--p-blue);
        }

        .you-badge {
            background: var(--p-mauve);
            color: white;
            font-size: 0.6rem;
            padding: 3px 8px;
            border-radius: 4px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .intervention-line {
            font-size: 0.75rem;
            color: #94a3b8;
            margin-top: 0.8rem;
            display: flex;
            align-items: center;
            gap: 6px;
        }
    </style>
</head>
<body>
<div class="mesh-bg"></div>
<%@ include file="navbar.jsp" %>

<div class="container py-4">

    <!-- Header de l'événement -->
    <div class="event-hero">
        <a href="${pageContext.request.contextPath}/employee/planning" class="btn-back">
            Retour au planning
        </a>

        <h1 class="event-title">${event.name}</h1>

        <div class="d-flex flex-wrap gap-3 mt-3">
            <div class="info-pill">
                 ${event.location}
            </div>
            <div class="info-pill">
                 ${event.startDate} — ${event.endDate}
            </div>
        </div>

        <c:if test="${not empty event.description}">
            <p class="mt-4 text-muted" style="border-width: 3px !important; border-color: var(--p-blue) !important;">
                "${event.description}"
            </p>
        </c:if>
    </div>

    <div class="d-flex align-items-center justify-content-between mb-4">
        <h4 class="fw-bold m-0" style="font-family: 'Playfair Display', serif;">
            Membres de l'équipe
        </h4>

    </div>

    <div class="row g-4">
        <c:forEach var="a" items="${assignments}">
            <div class="col-md-6 col-lg-4">
                <div class="member-card ${a.employee.id == loggedUserId ? 'me-highlight' : ''}">
                    <div class="d-flex align-items-center gap-3">
                        <div class="flex-grow-1">
                            <div class="d-flex align-items-center gap-2">
                                <span class="fw-bold text-dark">${a.employee.fullName}</span>

                            </div>

                            <c:if test="${a.employee.category != null}">
                                <span class="category-badge">${a.employee.category.name}</span>
                            </c:if>
                        </div>
                    </div>

                    <div class="intervention-line">

                        Période : <strong>${a.startDate}</strong> <i class="fas fa-arrow-right mx-1" style="font-size:0.6rem"></i> <strong>${a.endDate}</strong>
                    </div>

                    <c:if test="${not empty a.notes}">
                        <div class="mt-3 p-2 rounded-3 bg-light small">
                            ${a.notes}
                        </div>
                    </c:if>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty assignments}">
            <div class="col-12">
                <div class="text-center py-5 bg-white rounded-5 shadow-sm border">
                    <p class="text-muted">Aucun membre n'a encore été affecté.</p>
                </div>
            </div>
        </c:if>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>