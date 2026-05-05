<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - Event Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'DM Sans', sans-serif;
            min-height: 100vh;
            display: flex;
            background: #f9f7f4;
        }

        /* ─── LEFT PANEL ─── */
        .left-panel {
            flex: 1;
            position: relative;
            overflow: hidden;
            min-height: 100vh;
        }

        .left-panel img.bg-photo {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center;
        }

        .left-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(
                160deg,
                rgba(15, 12, 41, 0.55) 0%,
                rgba(48, 43, 99, 0.45) 50%,
                rgba(118, 75, 162, 0.65) 100%
            );
        }

        .left-content {
            position: relative;
            z-index: 2;
            height: 100%;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 3rem;
        }

        .brand-logo {
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .brand-logo span {
            color: white;
            font-family: 'Playfair Display', serif;
            font-size: 1.3rem;
            font-weight: 700;
        }

        .left-headline { color: white; }

        .left-headline h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(2rem, 3.5vw, 3rem);
            font-weight: 700;
            line-height: 1.2;
            margin-bottom: 1rem;
        }

        .left-headline h1 em {
            font-style: italic;
            color: rgba(255,255,255,0.72);
        }

        .left-headline p {
            font-size: 0.97rem;
            font-weight: 300;
            color: rgba(255,255,255,0.72);
            line-height: 1.65;
            max-width: 360px;
        }

        /* ─── RIGHT PANEL ─── */
        .right-panel {
            width: 700px;
            min-width: 420px;
            background: #fafaf8;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 3.5rem 3rem;
            position: relative;
            overflow: hidden;
        }

        .right-panel::before {
            content: '';
            position: absolute;
            top: -80px; right: -80px;
            width: 300px; height: 220px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(124,92,191,0.07) 0%, transparent 70%);
        }

        .right-panel::after {
            content: '';
            position: absolute;
            bottom: -60px; left: -60px;
            width: 180px; height: 180px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(124,92,191,0.07) 0%, transparent 70%);
        }

        .login-heading { margin-bottom: 2.2rem; }

        .login-heading h2 {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            font-weight: 700;
            color: #1a1530;
            margin-bottom: 0.4rem;
        }

        .divider {
            width: 40px; height: 3px;
            background: #7c5cbf;
            border-radius: 2px;
            margin: 0.75rem 0 1rem;
        }

        .login-heading p {
            font-size: 0.88rem;
            color: #8b8a9b;
            font-weight: 300;
        }

        /* Fields */
        .field-wrap { position: relative; margin-bottom: 1.2rem; }

        .field-wrap label {
            display: block;
            font-size: 0.8rem;
            font-weight: 500;
            color: #4a4858;
            margin-bottom: 0.45rem;
            letter-spacing: 0.02em;
        }

        .field-wrap input {
            width: 100%;
            padding: 0.85rem 1rem 0.85rem 2.6rem;
            border: 1.5px solid #e8e6f0;
            border-radius: 12px;
            font-family: 'DM Sans', sans-serif;
            font-size: 0.92rem;
            color: #1a1530;
            background: white;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        .field-wrap input:focus {
            border-color: #7c5cbf;
            box-shadow: 0 0 0 3px rgba(124,92,191,0.12);
        }

        .field-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #c0bdd4;
            font-size: 0.82rem;
            pointer-events: none;
            margin-top: 0.7rem;
        }

        .btn-login {
            width: 100%;
            padding: 0.9rem;
            background: #7c5cbf;
            color: white;
            border: none;
            border-radius: 12px;
            font-family: 'DM Sans', sans-serif;
            font-size: 0.95rem;
            font-weight: 500;
            cursor: pointer;
            margin-top: 0.6rem;
            margin-bottom: 1.8rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.6rem;
            transition: opacity 0.2s, transform 0.15s;
        }

        .btn-login:hover {
            opacity: 0.88;
            transform: translateY(-1px);
        }

        .btn-login:active { transform: translateY(0); }

        /* Error alert */
        .ep-alert {
            background: #fff0f0;
            border: 1.5px solid #ffd6d6;
            border-radius: 10px;
            color: #c0392b;
            padding: 0.75rem 1rem;
            font-size: 0.87rem;
            margin-bottom: 1.2rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        @media (max-width: 768px) {
            .left-panel { display: none; }
            .right-panel { width: 100%; min-width: unset; padding: 2.5rem 1.8rem; }
        }
    </style>
</head>
<body>

    <!-- ════ LEFT PANEL ════ -->
    <div class="left-panel">
        <img class="bg-photo"
             src="https://images.unsplash.com/photo-1519167758481-83f550bb49b3?w=1200&q=80"
             alt="Événement">
        <div class="left-overlay"></div>

        <div class="left-content">
            <div class="brand-logo">
                <span>Event Planner</span>
            </div>

            <div class="left-headline">
                <h1>Gérez vos<br>équipes<br><em>sans effort.</em></h1>
                <p>Organisez, affectez et coordonnez votre personnel événementiel depuis une seule plateforme centralisée.</p>
            </div>

            <div></div>
        </div>
    </div>

    <!-- ════ RIGHT PANEL ════ -->
    <div class="right-panel">

        <div class="login-heading">
            <h2>Bienvenue</h2>
            <div class="divider"></div>
            <p>Connectez-vous pour accéder à votre espace de gestion.</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
        <div class="ep-alert">
            <i class="fas fa-exclamation-circle"></i>
            <%= request.getAttribute("error") %>
        </div>
        <% } %>

        <form method="post" action="${pageContext.request.contextPath}/login">
            <div class="field-wrap">
                <label for="email">Email</label>
                <input type="email" id="email" name="email"
                       placeholder="Entrez votre email" required autofocus>
                <span class="field-icon"><i class="fas fa-envelope"></i></span>
            </div>

            <div class="field-wrap">
                <label for="password">Mot de passe</label>
                <input type="password" id="password" name="password"
                       placeholder="Entrez votre mot de passe" required>
                <span class="field-icon"><i class="fas fa-lock"></i></span>
            </div>

            <button type="submit" class="btn-login">
                <i class="fas fa-sign-in-alt"></i>
                Se connecter
            </button>
        </form>

    </div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
