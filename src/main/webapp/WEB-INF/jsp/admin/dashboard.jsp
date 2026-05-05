<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Tableau de bord — Event Planner</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,700;1,600&family=Plus+Jakarta+Sans:wght@400;500;600&display=swap" rel="stylesheet">

  <style>
    /* ══ Design tokens (même palette que eventTeam) ══ */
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

    *, *::before, *::after { box-sizing: border-box; }

    body {
      font-family: var(--font-b);
      background: var(--cream);
      color: var(--text-1);
      padding-top: 80px;
      min-height: 100vh;
    }

    /* ambient background mesh */
    body::before {
      content: '';
      position: fixed; inset: 0; z-index: -1;
      background:
        radial-gradient(ellipse 55% 40% at 10% 5%,  rgba(244,63,94,0.06) 0%, transparent 70%),
        radial-gradient(ellipse 40% 35% at 90% 80%, rgba(192,132,252,0.06) 0%, transparent 65%),
        radial-gradient(ellipse 35% 30% at 55% 45%, rgba(251,146,60,0.04) 0%, transparent 60%);
      pointer-events: none;
    }

    .page-wrap {
      max-width: 1280px;
      margin: 0 auto;
      padding: 1.75rem 1.5rem 3rem;
    }

    /* ══ Page header ══ */
    .page-header { margin-bottom: 1.75rem; }

    .page-header h4 {
      font-family: var(--font-d);
      font-size: 1.85rem; font-weight: 700;
      color: var(--text-1); letter-spacing: -0.03em; margin: 0;
    }

    .page-header p {
      color: var(--text-3); font-size: 0.875rem; margin: 0.3rem 0 0;
    }

    /* ══ Stat cards ══ */
    .stat-card {
      border-radius: var(--r);
      padding: 1.5rem 1.5rem 1.25rem;
      color: white;
      position: relative; overflow: hidden;
      border: none;
      transition: transform 0.22s ease, box-shadow 0.22s ease;
      animation: cardIn 0.35s ease both;
    }

    .stat-card:hover {
      transform: translateY(-4px);
    }

    /* coloured top stripe */
    .stat-card::after {
      content: '';
      position: absolute; top: 0; left: 0; right: 0; height: 3px;
      background: rgba(255,255,255,0.35);
    }

    /* decorative circle */
    .stat-card .deco-circle {
      position: absolute; right: -20px; bottom: -20px;
      width: 90px; height: 90px; border-radius: 50%;
      background: rgba(255,255,255,0.1);
    }

    .stat-card .deco-circle-2 {
      position: absolute; right: 20px; bottom: 20px;
      width: 50px; height: 50px; border-radius: 50%;
      background: rgba(255,255,255,0.08);
    }

    /* card variants */
    .sc-employees  { background: linear-gradient(135deg, #f43f5e 0%, #fb7185 100%); box-shadow: 0 6px 24px rgba(244,63,94,0.32); }
    .sc-events     { background: linear-gradient(135deg, #fb923c 0%, #fbbf24 100%); box-shadow: 0 6px 24px rgba(251,146,60,0.32); }
    .sc-categories { background: linear-gradient(135deg, #c084fc 0%, #a78bfa 100%); box-shadow: 0 6px 24px rgba(192,132,252,0.32); }
    .sc-assignments{ background: linear-gradient(135deg, #f43f5e 0%, #c084fc 100%); box-shadow: 0 6px 24px rgba(244,63,94,0.28); }

    .sc-employees:hover  { box-shadow: 0 12px 36px rgba(244,63,94,0.42); }
    .sc-events:hover     { box-shadow: 0 12px 36px rgba(251,146,60,0.42); }
    .sc-categories:hover { box-shadow: 0 12px 36px rgba(192,132,252,0.42); }
    .sc-assignments:hover{ box-shadow: 0 12px 36px rgba(244,63,94,0.38); }

    .stat-icon {
      width: 42px; height: 42px; border-radius: 11px;
      background: rgba(255,255,255,0.18);
      display: flex; align-items: center; justify-content: center;
      font-size: 1.1rem; margin-bottom: 1rem;
    }

    .stat-number {
      font-family: var(--font-d);
      font-size: 2.6rem; font-weight: 700; line-height: 1;
      letter-spacing: -0.04em;
    }

    .stat-label {
      font-size: 0.82rem; font-weight: 500;
      opacity: 0.85; margin-top: 0.2rem;
      text-transform: uppercase; letter-spacing: 0.04em;
    }

    .btn-manage {
      display: block; width: 100%;
      margin-top: 1.1rem;
      background: rgba(255,255,255,0.18);
      border: 1px solid rgba(255,255,255,0.3);
      color: white; font-size: 0.8rem; font-weight: 600;
      border-radius: 9px; padding: 0.4rem 0;
      text-align: center; text-decoration: none;
      transition: background 0.18s;
    }

    .btn-manage:hover { background: rgba(255,255,255,0.28); color: white; }

    /* ══ Events table card ══ */
    .table-card {
      background: var(--surface);
      border: 1px solid var(--border-2);
      border-radius: var(--r);
      overflow: hidden;
      box-shadow: 0 2px 6px rgba(244,63,94,0.05), 0 8px 28px rgba(244,63,94,0.05);
      animation: cardIn 0.4s 0.15s ease both;
    }

    .table-card-header {
      padding: 1rem 1.5rem;
      background: var(--surface);
      border-bottom: 1px solid var(--border-2);
      display: flex; justify-content: space-between; align-items: center;
    }

    .table-card-header h6 {
      font-family: var(--font-d);
      font-size: 1.05rem; font-weight: 700;
      color: var(--text-1); margin: 0;
    }

    /* new event button */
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

    .btn-new:hover {
      transform: translateY(-1px);
      box-shadow: 0 6px 18px rgba(244,63,94,0.42);
      color: white;
    }

    /* table styles */
    .ep-table { width: 100%; border-collapse: collapse; }

    .ep-table thead th {
      font-size: 0.72rem; font-weight: 600;
      text-transform: uppercase; letter-spacing: 0.07em;
      color: var(--text-3);
      padding: 0.85rem 1.25rem;
      border-bottom: 1px solid var(--border-2);
      background: var(--rose-ultra);
      white-space: nowrap;
    }

    .ep-table tbody td {
      padding: 0.9rem 1.25rem;
      font-size: 0.875rem;
      color: var(--text-2);
      border-bottom: 1px solid #fdf3f5;
      vertical-align: middle;
    }

    .ep-table tbody tr:last-child td { border-bottom: none; }

    .ep-table tbody tr { transition: background 0.15s; }

    .event-name {
      font-weight: 600; color: var(--text-1); font-size: 0.9rem;
    }

    .date-chip {
      display: inline-flex; align-items: center; gap: 0.3rem;
      color: var(--black);
      font-size: 0.75rem; font-weight: 500;
      padding: 0.22rem 0.6rem; border-radius: 6px;
    }

    .location-text {
      color: var(--text-3); font-size: 0.83rem;
      display: flex; align-items: center; gap: 0.35rem;
    }

    .location-text i { color: var(--rose-mid); font-size: 0.68rem; }

    /* team button */
    .btn-team {
          display: inline-flex; align-items: center; gap: 0.35rem;
          background: var(--mauve-ultra);
          color: var(--mauve);
          border: 1px solid var(--mauve-soft);
          font-size: 0.76rem; font-weight: 600;
          padding: 0.3rem 0.7rem; border-radius: 8px;
          text-decoration: none;
          transition: background 0.15s, border-color 0.15s;
          font-family: var(--font-b);
        }

        .btn-team:hover {
          background: var(--mauve-soft);
          border-color: var(--mauve);
          color: var(--mauve);
        }


    /* empty state */
    .empty-row td {
      text-align: center;
      padding: 4rem 1rem !important;
      color: var(--text-3);
    }

    .empty-icon-box {
      width: 56px; height: 56px; border-radius: 16px; margin: 0 auto 1rem;
      background: var(--rose-ultra); border: 1.5px solid var(--rose-soft);
      display: flex; align-items: center; justify-content: center;
      font-size: 1.3rem; color: var(--rose);
    }

    /* ── Animations ── */
    @keyframes cardIn {
      from { opacity: 0; transform: translateY(12px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    .col-md-3:nth-child(1) .stat-card { animation-delay: 0.04s; }
    .col-md-3:nth-child(2) .stat-card { animation-delay: 0.09s; }
    .col-md-3:nth-child(3) .stat-card { animation-delay: 0.14s; }
    .col-md-3:nth-child(4) .stat-card { animation-delay: 0.19s; }
  </style>
</head>
<body>
<%@ include file="navbar.jsp" %>

<div class="page-wrap">

  <!-- ── Page header ── -->
  <div class="page-header">
    <h4>Tableau de bord</h4>
  </div>

  <!-- ── Stat cards ── -->
  <div class="row g-4 mb-4">

    <div class="col-md-3 col-sm-6">
      <div class="stat-card sc-employees">
        <div class="deco-circle"></div>
        <div class="deco-circle-2"></div>
        <div class="stat-number">${totalEmployees}</div>
        <div class="stat-label">Employés</div>
        <a href="${pageContext.request.contextPath}/admin/users" class="btn-manage">
            Gérer
        </a>
      </div>
    </div>

    <div class="col-md-3 col-sm-6">
      <div class="stat-card sc-events">
        <div class="deco-circle"></div>
        <div class="deco-circle-2"></div>
        <div class="stat-number">${totalEvents}</div>
        <div class="stat-label">Événements</div>
        <a href="${pageContext.request.contextPath}/admin/events" class="btn-manage">
            Gérer
        </a>
      </div>
    </div>

    <div class="col-md-3 col-sm-6">
      <div class="stat-card sc-categories">
        <div class="deco-circle"></div>
        <div class="deco-circle-2"></div>
        <div class="stat-number">${totalCategories}</div>
        <div class="stat-label">Catégories</div>
        <a href="${pageContext.request.contextPath}/admin/categories" class="btn-manage">
             Gérer
        </a>
      </div>
    </div>

    <div class="col-md-3 col-sm-6">
      <div class="stat-card sc-assignments">
        <div class="deco-circle"></div>
        <div class="deco-circle-2"></div>
        <div class="stat-number">${totalAssignments}</div>
        <div class="stat-label">Affectations</div>
        <a href="${pageContext.request.contextPath}/admin/assignments" class="btn-manage">
               Gérer
        </a>
      </div>
    </div>

  </div>

  <!-- ── Recent events table ── -->
  <div class="table-card">
    <div class="table-card-header">
      <h6>Événements récents</h6>
      <a href="${pageContext.request.contextPath}/admin/events?action=new" class="btn-new">
        <i class="fas fa-plus" style="font-size:0.7rem"></i>
        Nouvel événement
      </a>
    </div>

    <div class="table-responsive">
      <table class="ep-table">
        <thead>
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
            <td><span class="event-name">${event.name}</span></td>
            <td>
              <span class="location-text">
                ${event.location}
              </span>
            </td>
            <td><span class="date-chip">${event.startDate}</span></td>
            <td><span class="date-chip"></i>${event.endDate}</span></td>
            <td>
              <a href="${pageContext.request.contextPath}/admin/assignments?action=event&eventId=${event.id}"
                 class="btn-team">
                Équipe
              </a>
            </td>
          </tr>
          </c:forEach>

          <c:if test="${empty recentEvents}">
          <tr class="empty-row">
            <td colspan="5">
              <div class="empty-icon-box"></div>
              <div style="font-size:0.875rem;font-weight:500;color:var(--text-2);margin-bottom:0.3rem">Aucun événement créé</div>
            </td>
          </tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
