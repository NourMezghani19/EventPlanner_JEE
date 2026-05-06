<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
  :root {
    --p-mauve: #c084fc;
    --p-pink:  #f472b6;
    --p-blue:  #38bdf8;
    --p-mauve-light: rgba(192, 132, 252, 0.15);
  }

  .ep-nav {
    position: fixed; top: 15px; left: 20px; right: 20px; z-index: 1000;
    height: 65px;
    /* Dégradé léger en fond de navbar */
    background: rgba(255, 255, 255, 0.85);
    backdrop-filter: blur(15px);
    border: 1px solid rgba(255, 255, 255, 0.4);
    border-radius: 20px;
    display: flex; align-items: center;
    padding: 0 1.5rem;
    box-shadow: 0 10px 30px rgba(192, 132, 252, 0.1);
  }

  .ep-nav .brand {
    font-family: 'Playfair Display', serif;
    font-size: 1.3rem; font-weight: 800;
    background: linear-gradient(135deg, var(--p-mauve), var(--p-blue));
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    text-decoration: none;
    display: flex; align-items: center; gap: 10px;
  }

  /* Petit logo stylisé */
  .brand-icon {
    width: 35px; height: 35px;
    background: linear-gradient(135deg, var(--p-mauve), var(--p-pink));
    border-radius: 10px;
    display: flex; align-items: center; justify-content: center;
    color: white; font-size: 0.9rem;
  }

  .ep-nav .nav-links {
    display: flex; gap: 0.5rem; list-style: none; margin: 0 0 0 2rem; padding: 0;
  }

  .ep-nav .nav-links a {
    color: #475569; text-decoration: none;
    font-size: 0.85rem; font-weight: 600;
    padding: 0.6rem 1.2rem; border-radius: 14px;
    transition: all 0.3s ease;
  }

  .ep-nav .nav-links a:hover, .ep-nav .nav-links a.active {
    background: linear-gradient(135deg, var(--p-mauve-light), rgba(56, 189, 248, 0.1));
    color: var(--p-mauve);
  }

  .user-area { margin-left: auto; }

  .user-pill {
    background: linear-gradient(135deg, white, #fdfcfd);
    border: 1px solid rgba(192, 132, 252, 0.2);
    padding: 0.35rem 0.35rem 0.35rem 1rem;
    border-radius: 50px;
    display: flex; align-items: center; gap: 10px;
    cursor: pointer; transition: all 0.3s;
    text-decoration: none;
  }

  .user-pill:hover {
    box-shadow: 0 5px 15px rgba(192, 132, 252, 0.2);
    transform: translateY(-1px);
  }

  .user-name { font-size: 0.8rem; font-weight: 700; color: #1e293b; }

  .avatar-wrap {
    width: 32px; height: 32px; border-radius: 50%;
    background: linear-gradient(135deg, var(--p-pink), var(--p-blue));
    color: white; display: flex; align-items: center; justify-content: center;
    font-weight: bold; font-size: 0.8rem;
  }
</style>

<nav class="ep-nav">
    <a class="brand" href="#">
        EventPlanner
    </a>

    <ul class="nav-links">
        <li><a href="${pageContext.request.contextPath}/employee/planning" class="active">
            Mon Planning
        </a></li>
    </ul>

    <div class="user-area">
        <div class="dropdown">
            <a class="user-pill" href="#" data-bs-toggle="dropdown">
                <span class="user-name">${sessionScope.loggedUser.fullName}</span>
                <div class="avatar-wrap">${sessionScope.loggedUser.fullName.substring(0,1)}</div>
            </a>
            <ul class="dropdown-menu dropdown-menu-end shadow-sm border-0 mt-3" style="border-radius: 15px;">
                <li><hr class="dropdown-divider opacity-50"></li>
                <li><a class="dropdown-item py-2 text-danger" href="${pageContext.request.contextPath}/logout">
                    <i class="fas fa-sign-out-alt me-2"></i>Déconnexion
                </a></li>
            </ul>
        </div>
    </div>
</nav>