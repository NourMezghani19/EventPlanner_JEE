<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Plus+Jakarta+Sans:wght@400;500;600&display=swap" rel="stylesheet">

<style>
  :root {
    --rose:        #f43f5e;
    --rose-dark:   #be123c;
    --rose-soft:   #fecdd3;
    --rose-ultra:  #fff1f3;
    --peach:       #fb923c;
    --mauve:       #c084fc;
    --cream:       #fdf6f8;
    --text-1:      #1c0a10;
    --text-2:      #6b3748;
    --text-3:      #b08090;
    --border:      #fbd5dc;
    --surface:     #ffffff;
    --font-display:'Playfair Display', serif;
    --font-body:   'Plus Jakarta Sans', sans-serif;
  }

  body {
    font-family: var(--font-body);
    background: var(--cream);
  }

  .ep-nav {
    position: fixed; top: 0; left: 0; right: 0; z-index: 1000;
    height: 62px;
    background: rgba(255,255,255,0.9);
    backdrop-filter: blur(18px) saturate(200%);
    border-bottom: 1px solid var(--border);
    display: flex; align-items: center;
    padding: 0 2rem; gap: 2rem;
  }

  .ep-nav .brand {
    font-family: var(--font-display);
    font-size: 1.2rem; font-weight: 700;
    color: var(--rose-dark);
    text-decoration: none;
    display: flex; align-items: center; gap: 0.55rem;
    white-space: nowrap; flex-shrink: 0;
  }

  .ep-nav .brand .brand-dot {
    width: 30px; height: 30px;
    background: linear-gradient(135deg, var(--rose) 0%, var(--peach) 100%);
    border-radius: 9px;
    display: flex; align-items: center; justify-content: center;
    color: white; font-size: 0.75rem;
    box-shadow: 0 3px 10px rgba(244,63,94,0.4);
  }

  .ep-nav .nav-links {
    display: flex; align-items: center; gap: 0.1rem;
    list-style: none; margin: 0; padding: 0; flex: 1;
  }

  .ep-nav .nav-links a {
    color: var(--text-2); text-decoration: none;
    font-size: 0.875rem; font-weight: 500;
    padding: 0.4rem 0.85rem; border-radius: 9px;
    transition: all 0.18s; white-space: nowrap;
  }

  .ep-nav .nav-links a:hover {
    color: var(--rose); background: var(--rose-ultra);
  }

  .ep-nav .user-area {
    margin-left: auto; flex-shrink: 0;
    position: relative; display: flex; align-items: center;
  }

  .ep-nav .user-pill {
    display: flex; align-items: center; gap: 0.55rem;
    background: var(--rose-ultra);
    border: 1.5px solid var(--rose-soft);
    border-radius: 50px;
    padding: 0.28rem 0.9rem 0.28rem 0.35rem;
    cursor: pointer; color: var(--text-2);
    font-size: 0.83rem; font-weight: 500;
    text-decoration: none;
    transition: box-shadow 0.18s, border-color 0.18s;
  }

  .ep-nav .user-pill:hover {
    border-color: var(--rose);
    box-shadow: 0 2px 14px rgba(244,63,94,0.18);
    color: var(--rose-dark);
  }

  .ep-nav .user-avatar {
    width: 28px; height: 28px; border-radius: 50%;
    background: linear-gradient(135deg, var(--rose), var(--mauve));
    color: white; font-size: 0.72rem; font-weight: 700;
    display: flex; align-items: center; justify-content: center;
    flex-shrink: 0;
  }

  .ep-nav .dropdown-panel {
    display: none;
    position: absolute; right: 0; top: calc(100% + 10px);
    background: white;
    border: 1px solid var(--border);
    border-radius: 14px; padding: 0.45rem;
    min-width: 165px;
    box-shadow: 0 10px 30px rgba(244,63,94,0.1), 0 2px 8px rgba(0,0,0,0.06);
  }

  .ep-nav .user-area:hover .dropdown-panel,
  .ep-nav .user-area:focus-within .dropdown-panel { display: block; }

  .ep-nav .dropdown-panel a {
    display: flex; align-items: center; gap: 0.5rem;
    padding: 0.5rem 0.75rem;
    color: var(--text-2); text-decoration: none;
    font-size: 0.85rem; border-radius: 9px;
    transition: background 0.14s, color 0.14s;
  }

  .ep-nav .dropdown-panel a:hover {
    background: var(--rose-ultra); color: var(--rose);
  }
</style>

<nav class="ep-nav">
  <a class="brand" href="${pageContext.request.contextPath}/admin/dashboard">
    Event Planner
  </a>

  <ul class="nav-links">
    <li><a href="${pageContext.request.contextPath}/admin/dashboard">Tableau de bord</a></li>
    <li><a href="${pageContext.request.contextPath}/admin/users">Employés</a></li>
    <li><a href="${pageContext.request.contextPath}/admin/categories">Catégories</a></li>
    <li><a href="${pageContext.request.contextPath}/admin/events">Événements</a></li>
    <li><a href="${pageContext.request.contextPath}/admin/assignments">Affectations</a></li>
  </ul>

  <div class="user-area" tabindex="0">
      <a class="user-pill" href="#">
        ${sessionScope.loggedUser.fullName}
      </a>
      <div class="dropdown-panel">
        <a href="${pageContext.request.contextPath}/logout">
         <i class="fas fa-sign-out-alt me-2"></i>Déconnexion
        </a>
      </div>
    </div>
</nav>
