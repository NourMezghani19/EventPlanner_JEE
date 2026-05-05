<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <title>Équipe — ${event.name}</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;0,700;1,600&family=Plus+Jakarta+Sans:wght@400;500;600&display=swap" rel="stylesheet">

  <style>

    :root {
      --rose:         #f43f5e;
      --rose-dark:    #be123c;
      --rose-mid:     #fb7185;
      --rose-soft:    #fecdd3;
      --rose-ultra:   #fff1f3;
      --peach:        #fb923c;
      --peach-soft:   #fed7aa;
      --peach-ultra:  #fff7ed;
      --mauve:        #c084fc;
      --mauve-soft:   #e9d5ff;
      --mauve-ultra:  #faf5ff;
      --cream:        #fdf6f8;
      --cream-2:      #fef0f3;
      --surface:      #ffffff;
      --text-1:       #1c0a10;
      --text-2:       #6b3748;
      --text-3:       #b08090;
      --border:       #fbd5dc;
      --border-2:     #fce7ec;
      --shadow-rose:  rgba(244,63,94,0.12);
      --font-display: 'Playfair Display', serif;
      --font-body:    'Plus Jakarta Sans', sans-serif;
      --radius:       16px;
    }

    *, *::before, *::after { box-sizing: border-box; }

    body {
      font-family: var(--font-body);
      background: var(--cream);
      color: var(--text-1);
      padding-top: 80px;
      min-height: 100vh;
    }

    /* ── Subtle mesh background ── */
    body::before {
      content: '';
      position: fixed; inset: 0; z-index: -1;
      background:
        radial-gradient(ellipse 55% 40% at 15% 10%, rgba(244,63,94,0.07) 0%, transparent 70%),
        radial-gradient(ellipse 45% 35% at 85% 80%, rgba(192,132,252,0.07) 0%, transparent 65%),
        radial-gradient(ellipse 40% 30% at 60% 40%, rgba(251,146,60,0.05) 0%, transparent 60%);
      pointer-events: none;
    }

    .page-wrap {
      max-width: 1240px;
      margin: 0 auto;
      padding: 1.5rem 1.5rem 3rem;
    }


    .hero {
      border-radius: var(--radius);
      background: var(--surface);
      border: 1px solid var(--border);
      overflow: hidden;
      margin-bottom: 1.75rem;
      position: relative;
      box-shadow: 0 2px 6px var(--shadow-rose), 0 8px 32px rgba(244,63,94,0.07);
    }

    /* coloured stripe top */
    .hero::before {
      content: '';
      position: absolute; top: 0; left: 0; right: 0;
      height: 4px;
    }

    /* decorative blobs */
    .hero::after {
      content: '';
      position: absolute; right: -60px; top: -60px;
      width: 260px; height: 260px;
      border-radius: 50%;
      background: radial-gradient(circle, rgba(244,63,94,0.07) 0%, transparent 70%);
      pointer-events: none;
    }

    .hero-inner {
      position: relative; z-index: 1;
      display: flex; justify-content: space-between; align-items: flex-start;
      padding: 2rem 2.25rem;
      gap: 1rem;
    }

    .hero-left { flex: 1; }

    .back-btn {
      display: inline-flex; align-items: center; gap: 0.45rem;
      font-size: 0.8rem; font-weight: 500;
      color: var(--text-3);
      background: var(--cream-2);
      border: 1px solid var(--border-2);
      border-radius: 50px;
      padding: 0.28rem 0.8rem;
      text-decoration: none;
      transition: color 0.15s, border-color 0.15s;
      margin-bottom: 1.1rem;
      width: fit-content;
    }

    .back-btn:hover { color: var(--rose); border-color: var(--rose-soft); }

    .hero h2 {
      font-family: var(--font-display);
      font-size: 2rem; font-weight: 700;
      color: var(--text-1);
      letter-spacing: -0.03em; line-height: 1.15;
      margin: 0 0 0.6rem;
    }

    .hero-meta {
      display: flex; flex-wrap: wrap; align-items: center; gap: 0.6rem;
      margin-top: 0.4rem;
    }

    .meta-chip {
      display: inline-flex; align-items: center; gap: 0.9rem;
      font-size: 0.8rem; font-weight: 500;
      padding: 0.9rem 0.9rem;
      border-radius: 50px;
    }

    .meta-chip.location {
      background: var(--peach-ultra);
      color: var(--peach);
      border: 1px solid var(--peach-soft);
    }

    .meta-chip.dates {
      background: var(--rose-ultra);
      color: var(--rose);
      border: 1px solid var(--rose-soft);
    }

    .meta-chip i { font-size: 0.68rem; }

    /* right side count */
    .hero-count {
      text-align: center; flex-shrink: 0;
      background: linear-gradient(135deg, var(--rose-ultra));
      border: 1.5px solid var(--rose-soft);
      border-radius: var(--radius);
      padding: 1.1rem 1.6rem;
      min-width: 100px;
    }

    .hero-count .big-num {
      font-family: var(--font-display);
      font-size: 2.8rem; font-weight: 700;
      line-height: 1;
      background: linear-gradient(135deg, var(--rose), var(--mauve));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
      letter-spacing: -0.04em;
    }

    .hero-count .num-label {
      font-size: 0.75rem; font-weight: 600;
      color: var(--text-3); margin-top: 0.3rem;
      letter-spacing: 0.02em; text-transform: uppercase;
    }

    .section-bar {
      display: flex; justify-content: space-between; align-items: center;
      margin-bottom: 1.25rem;
    }

    .section-bar h5 {
      font-family: var(--font-display);
      font-size: 1.25rem; font-weight: 700; font-style: italic;
      color: var(--text-1); margin: 0;
      letter-spacing: -0.02em;
    }

    .btn-add {
      display: inline-flex; align-items: center; gap: 0.45rem;
      background: linear-gradient(135deg, var(--rose) 0%, var(--rose-mid) 100%);
      color: white; font-size: 0.83rem; font-weight: 600;
      padding: 0.5rem 1.1rem; border-radius: 50px;
      text-decoration: none; border: none; cursor: pointer;
      box-shadow: 0 3px 12px rgba(244,63,94,0.38);
      transition: transform 0.18s, box-shadow 0.18s, opacity 0.18s;
      font-family: var(--font-body);
    }

    .btn-add:hover {
      transform: translateY(-1px);
      box-shadow: 0 6px 20px rgba(244,63,94,0.45);
      color: white; opacity: 0.93;
    }

    .member-card {
      background: var(--surface);
      border: 1px solid var(--border-2);
      border-radius: var(--radius);
      padding: 1.2rem 1.3rem;
      box-shadow: 0 1px 3px rgba(244,63,94,0.05), 0 4px 12px rgba(244,63,94,0.04);
      transition: transform 0.22s ease, box-shadow 0.22s ease, border-color 0.22s ease;
      height: 100%;
      display: flex; flex-direction: column; gap: 0.85rem;
      position: relative; overflow: hidden;
      animation: cardIn 0.35s ease both;
    }

    /* top accent bar */
    .member-card::before {
      content: '';
      position: absolute; top: 0; left: 0; right: 0; height: 3px;
      background: linear-gradient(90deg, var(--rose-soft), var(--mauve-soft), var(--peach-soft));
      opacity: 0;
      transition: opacity 0.22s;
    }

    .member-card:hover {
      transform: translateY(-3px);
      box-shadow: 0 4px 10px rgba(244,63,94,0.08), 0 14px 36px rgba(244,63,94,0.1);
      border-color: var(--rose-soft);
    }

    .member-card:hover::before { opacity: 1; }

    /* card top row */
    .card-row {
      display: flex; align-items: flex-start; gap: 0.9rem;
    }

    /* Avatar */
    .mem-avatar {
      width: 44px; height: 44px; border-radius: 12px; flex-shrink: 0;
      background: linear-gradient(135deg, var(--rose-soft), var(--mauve-soft));
      color: var(--rose-dark);
      font-family: var(--font-display);
      font-size: 1rem; font-weight: 700;
      display: flex; align-items: center; justify-content: center;
      border: 1.5px solid var(--border);
      letter-spacing: -0.03em;
    }

    .mem-info { flex: 1; min-width: 0; }

    .mem-name {
      font-weight: 600; font-size: 0.925rem;
      color: var(--text-1); margin-bottom: 0.3rem;
      white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
    }

    .cat-badge {
      display: inline-flex; align-items: center; gap: 0.3rem;
      color: var(--mauve);
      border: 1px solid var(--mauve-soft);
      font-size: 0.73rem; font-weight: 600;
      padding: 0.18rem 0.55rem; border-radius: 6px;
    }

    .date-row {
      display: flex; align-items: center; gap: 0.4rem;
      color: var(--text-3); font-size: 0.8rem; font-weight: 500;
      margin-top: 0.35rem;
    }

    .date-row i { color: var(--rose-mid); font-size: 0.7rem; }

    /* notes */
    .card-notes {
      font-size: 0.8rem; color: var(--text-2);
      font-style: italic; line-height: 1.55;
      padding-top: 0.65rem;
      border-top: 1px dashed var(--border-2);
      margin-top: auto;
    }

    .card-notes i { color: var(--rose-soft); font-size: 0.65rem; margin-right: 3px; }

    /* remove button */
    .btn-remove {
      display: inline-flex; align-items: center; gap: 0.35rem;
      background: #fff5f5;
      color: #ef4444;
      border: 1px solid #fecaca;
      font-size: 0.78rem; font-weight: 600;
      padding: 0.3rem 0.65rem; border-radius: 8px;
      text-decoration: none; flex-shrink: 0;
      transition: background 0.15s, border-color 0.15s;
      font-family: var(--font-body);
    }

    .btn-remove:hover {
      background: #fee2e2; border-color: #fca5a5; color: #ef4444;
    }

    .empty-wrap {
      background: var(--surface);
      border: 2px dashed var(--rose-soft);
      border-radius: var(--radius);
      padding: 4.5rem 2rem;
      text-align: center;
    }

    .empty-icon-box {
      width: 72px; height: 72px; border-radius: 20px; margin: 0 auto 1.5rem;
      background: linear-gradient(135deg, var(--rose-ultra), var(--mauve-ultra));
      border: 1.5px solid var(--rose-soft);
      display: flex; align-items: center; justify-content: center;
      font-size: 1.6rem; color: var(--rose);
    }

    .empty-wrap h6 {
      font-family: var(--font-display);
      font-size: 1.15rem; font-weight: 700; font-style: italic;
      color: var(--text-1); margin-bottom: 0.4rem;
    }

    .empty-wrap p {
      color: var(--text-3); font-size: 0.875rem; margin-bottom: 1.75rem;
    }

    /* ── Staggered card animation ── */
    @keyframes cardIn {
      from { opacity: 0; transform: translateY(14px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    .col-md-4:nth-child(1) .member-card { animation-delay: 0.05s; }
    .col-md-4:nth-child(2) .member-card { animation-delay: 0.11s; }
    .col-md-4:nth-child(3) .member-card { animation-delay: 0.17s; }
    .col-md-4:nth-child(4) .member-card { animation-delay: 0.22s; }
    .col-md-4:nth-child(5) .member-card { animation-delay: 0.27s; }
    .col-md-4:nth-child(6) .member-card { animation-delay: 0.32s; }

    /* responsive tweaks */
    @media (max-width: 575px) {
      .hero-inner { flex-direction: column; }
      .hero-count { align-self: flex-start; }
    }
  </style>
</head>
<body>
<%@ include file="navbar.jsp" %>

<div class="page-wrap">

  <div class="hero">
    <div class="hero-inner">
      <div class="hero-left">

        <h2>${event.name}</h2>
        <div class="hero-meta">
          <span class="meta-chip location">

            ${event.location}
          </span>
          <span class="meta-chip dates">
              ${event.startDate} → ${event.endDate}
          </span>
        </div>
      </div>

      <div class="hero-count">
        <div>${assignments.size()}</div>
        <div>Membres<br>affectés</div>
      </div>
    </div>
  </div>

  <!-- ══ Section bar ══ -->
  <div class="section-bar">
    <h5>Équipe de l'événement</h5>
    <a href="${pageContext.request.contextPath}/admin/assignments?action=new" class="btn-add">
      <i class="fas fa-plus" style="font-size:0.72rem"></i>
      Ajouter un membre
    </a>
  </div>

  <div class="row g-3">

    <c:forEach var="a" items="${assignments}">
    <div class="col-md-4 col-sm-6">
      <div class="member-card">
        <div class="card-row">



          <div class="mem-info">
            <div class="mem-name">${a.employee.fullName}</div>
            <c:if test="${a.employee.category != null}">
              <span class="cat-badge">

                ${a.employee.category.name}
              </span>
            </c:if>
            <div class="date-row">
              ${a.startDate} → ${a.endDate}
            </div>
          </div>

          <a href="${pageContext.request.contextPath}/admin/assignments?action=delete&id=${a.id}"
             class="btn-remove"
             onclick="return confirm('Retirer ce membre de l\'équipe ?')">
            Retirer
          </a>
        </div>

        <c:if test="${not empty a.notes}">
          <div class="card-notes">
            ${a.notes}
          </div>
        </c:if>
      </div>
    </div>
    </c:forEach>

    <c:if test="${empty assignments}">
    <div class="col-12">
      <div class="empty-wrap">
        <h6>Aucun membre pour le moment</h6>
      </div>
    </div>
    </c:if>

  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
