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
        :root {
            --p-mauve: #c084fc;
            --p-pink:  #f472b6;
            --p-blue:  #38bdf8;
        }

        body {
            background: #ffffff;
            font-family: 'Plus Jakarta Sans', sans-serif;
            padding-top: 110px;
            overflow-x: hidden;
            min-height: 100vh;
        }

        /* Fond dégradé flou (Mesh Gradient) */
        .mesh-bg {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            z-index: -1;
            background:
                radial-gradient(at 0% 0%, rgba(192, 132, 252, 0.08) 0, transparent 50%),
                radial-gradient(at 100% 0%, rgba(56, 189, 248, 0.08) 0, transparent 50%),
                radial-gradient(at 50% 100%, rgba(244, 114, 182, 0.05) 0, transparent 50%);
        }

        .header-card {
            background: rgba(255, 255, 255, 0.6);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(192, 132, 252, 0.1);
            border-radius: 30px;
            padding: 2.5rem;
            margin-bottom: 3rem;
            position: relative;
        }

        .welcome-text h1 {
            font-family: 'Playfair Display', serif;
            font-weight: 800;
            font-size: 2.0rem;
            background: linear-gradient(to right, #1e293b, var(--p-mauve));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .event-card {
            background: white;
            border: 1px solid #f1f5f9;
            border-radius: 25px;
            padding: 1.8rem;
            height: 100%;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 10px 20px rgba(0,0,0,0.02);
        }

        .event-card:hover {
            transform: translateY(-12px);
            box-shadow: 0 25px 50px rgba(192, 132, 252, 0.12);
            border-color: var(--p-mauve-light);
        }

        .card-category {
            font-size: 0.7rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1.2px;
            padding: 5px 12px;
            border-radius: 8px;
            background: rgba(56, 189, 248, 0.1);
            color: var(--p-blue);
            margin-bottom: 1rem;
            display: inline-block;
        }

        .card-title {
            font-family: 'Playfair Display', serif;
            font-weight: 700;
            font-size: 1.4rem;
            color: #0f172a;
            margin-bottom: 1rem;
        }

        .mission-pill {
            background: linear-gradient(135deg, rgba(192, 132, 252, 0.05), rgba(244, 114, 182, 0.05));
            border-left: 4px solid var(--p-mauve);
            padding: 12px 15px;
            border-radius: 12px;
            margin: 1.2rem 0;
        }

        .btn-action {
            background: linear-gradient(135deg, var(--p-blue), var(--p-blue));
            border: none; color: white;
            padding: 0.8rem; border-radius: 15px;
            font-weight: 700; width: 100%;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(192, 132, 252, 0.3);
        }

        .btn-action:hover {
            box-shadow: 0 8px 25px rgba(192, 132, 252, 0.4);
            transform: scale(1.02);
            color: white;
        }

        .stat-circle {
            width: 50px; height: 50px;
            background: white; border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            color: var(--p-pink);
            font-size: 1.2rem;
        }

        .stat-box-elegant {
                background-color: #f8f9fa; /* Fond très clair et doux */
                border: 1.5px solid rgba(192, 132, 252, 0.1); /* Bordure mauve très subtile */[cite: 1]
                border-radius: 24px; /* Coins très arrondis comme sur l'image */
                padding: 1.5rem 2rem;
                min-width: 160px;
                text-align: center;
                transition: transform 0.3s ease;
            }

            .stat-box-elegant:hover {
                transform: translateY(-5px); /* Petit effet interactif */
            }

            .stat-number {
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 1.8rem;
                font-weight: 500;
                color: #475569;
                line-height: 1;
                margin-bottom: 0.5rem;
            }

            .stat-text {
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 0.95rem;
                font-weight: 500;
                color: #64748b;
                line-height: 1.2;
            }
    </style>
</head>
<body>
<div class="mesh-bg"></div>
<%@ include file="navbar.jsp" %>

<div class="container">
    <!-- Header avec dégradé et stats -->
    <div class="header-card">
        <div class="row align-items-center">
            <div class="col-md-8 text-center text-md-start">
                <div class="welcome-text">
                    <h1>Hello, ${sessionScope.loggedUser.fullName} </h1>
                    <p class="text-muted fs-5">Prêt pour vos prochains événements ?</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="d-flex justify-content-center justify-content-md-end">
                    <div class="stat-box-elegant">
                        <div class="stat-number">${assignments.size()}</div>
                        <div class="stat-text">Mission</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <h4 class="mb-4 fw-bold" style="font-family: 'Playfair Display', serif;">
        Vos Affectations Actuelles
    </h4>

    <div class="row g-4">
        <c:forEach var="a" items="${assignments}">
            <div class="col-md-6 col-lg-4">
                <div class="event-card">
                    <span class="card-category">Événement</span>
                    <h3 class="card-title">${a.event.name}</h3>

                    <div class="d-flex align-items-center gap-2 mb-2 text-muted small">
                        ${a.event.location}
                    </div>

                    <div class="d-flex align-items-center gap-2 text-muted small">
                        ${a.event.startDate} — ${a.event.endDate}
                    </div>
                    <c:if test="${not empty a.notes}">
                        <p class="small text-muted fst-italic mb-3">
                            ${a.notes}
                        </p>
                    </c:if>

                    <a href="${pageContext.request.contextPath}/employee/team?eventId=${a.event.id}"
                       class="btn btn-action">
                        Consulter l'équipe
                    </a>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>