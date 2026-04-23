<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.ac.esi.gameverseacademy.model.Mod" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>GameVerse Academy — Catalogue Mods</title>
    <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@500;600;700&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        :root {
            --bg:        #0a0e1a;
            --card:      #111827;
            --accent:    #38bdf8;
            --white:     #f0f4ff;
            --gray:      #6b7280;
            --danger:    #ef4444;
            --warning:   #facc15;
            --success:   #22c55e;
            --border:    #1f2d45;
        }
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg);
            color: var(--white);
            min-height: 100vh;
        }

        /* ── NAV ── */
        nav {
            background: rgba(17,24,39,0.95);
            backdrop-filter: blur(10px);
            padding: 1rem 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--border);
            position: sticky; top: 0; z-index: 1000;
        }
        .nav-links a {
            color: var(--white); text-decoration: none;
            margin-right: 25px; font-weight: 500;
            font-size: 0.9rem; transition: 0.3s;
        }
        .nav-links a:hover, .nav-links a.active { color: var(--accent); }
        .user-section { display: flex; align-items: center; gap: 15px; font-size: 0.9rem; }
        .logout-btn {
            background: rgba(239,68,68,0.1); color: #f87171;
            border: 1px solid #f87171; padding: 6px 14px;
            border-radius: 6px; cursor: pointer; transition: 0.3s;
            font-family: 'Inter', sans-serif;
        }
        .logout-btn:hover { background: #ef4444; color: white; }

        /* ── TOOLBAR ── */
        .container { max-width: 1300px; margin: 0 auto; padding: 40px 5%; }
        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 15px;
        }
        .header-title {
            font-family: 'Rajdhani', sans-serif;
            font-size: 2.4rem;
            font-weight: 700;
            margin: 0;
        }
        .header-title span { color: var(--accent); }

        .btn-add {
            background: var(--success); color: white;
            padding: 12px 24px; border-radius: 8px;
            text-decoration: none; font-weight: 700;
            font-size: 0.9rem; display: flex;
            align-items: center; gap: 8px; transition: 0.3s;
        }
        .btn-add:hover { background: #16a34a; }

        /* ── FLASH ── */
        .flash {
            padding: 12px 18px; border-radius: 8px;
            margin-bottom: 20px; font-size: 0.9rem;
            display: flex; align-items: center; gap: 10px;
        }
        .flash-success { background: rgba(34,197,94,0.15); border: 1px solid var(--success); color: #86efac; }
        .flash-error   { background: rgba(239,68,68,0.15); border: 1px solid var(--danger);  color: #fca5a5; }

        /* ── GRID ── */
        .mods-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 24px;
        }

        /* ── CARD ── */
        .mod-card {
            background: var(--card);
            border-radius: 14px;
            overflow: hidden;
            border: 1px solid var(--border);
            transition: transform 0.3s, border-color 0.3s, box-shadow 0.3s;
        }
        .mod-card:hover {
            transform: translateY(-6px);
            border-color: var(--accent);
            box-shadow: 0 12px 40px rgba(56,189,248,0.1);
        }

        /* ── BANNIERE ── */
        .card-banner {
            height: 160px;
            position: relative;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 5rem;
        }

        /* Couleurs par catégorie */
        .banner-graphismes  { background: linear-gradient(135deg, #0d1b2a, #1a3a5c); }
        .banner-gameplay    { background: linear-gradient(135deg, #1a0a2e, #2d1b4e); }
        .banner-personnages { background: linear-gradient(135deg, #1a0a0a, #3d1515); }
        .banner-maps        { background: linear-gradient(135deg, #0a1a0a, #1a3510); }
        .banner-sons        { background: linear-gradient(135deg, #1a1a0a, #3d3510); }
        .banner-interface   { background: linear-gradient(135deg, #0a0a1a, #1a1a3d); }
        .banner-autre       { background: linear-gradient(135deg, #0f1923, #1a3040); }
        .banner-default     { background: linear-gradient(135deg, #111827, #1f2d45); }

        .card-badge {
            position: absolute;
            top: 12px; right: 12px;
            padding: 3px 10px; border-radius: 20px;
            font-size: 0.7rem; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.5px;
        }
        .badge-graphismes  { background: rgba(56,189,248,0.2);  color: #7dd3fc; border: 1px solid #38bdf8; }
        .badge-gameplay    { background: rgba(168,85,247,0.2);  color: #c084fc; border: 1px solid #a855f7; }
        .badge-personnages { background: rgba(239,68,68,0.2);   color: #f87171; border: 1px solid #ef4444; }
        .badge-maps        { background: rgba(34,197,94,0.2);   color: #4ade80; border: 1px solid #22c55e; }
        .badge-sons        { background: rgba(250,204,21,0.2);  color: #fde047; border: 1px solid #facc15; }
        .badge-interface   { background: rgba(249,115,22,0.2);  color: #fb923c; border: 1px solid #f97316; }
        .badge-autre       { background: rgba(107,114,128,0.2); color: #9ca3af; border: 1px solid #6b7280; }

        /* ── BODY CARD ── */
        .card-body { padding: 18px; }

        .game-title {
            font-family: 'Rajdhani', sans-serif;
            font-size: 1.25rem; font-weight: 700;
            margin-bottom: 4px;
        }
        .author-text { color: var(--gray); font-size: 0.78rem; margin-bottom: 10px; }

        .card-meta {
            display: flex; gap: 12px; flex-wrap: wrap;
            color: #94a3b8; font-size: 0.78rem;
            margin-bottom: 14px; align-items: center;
        }

        .status-pill { padding:2px 9px; border-radius:20px; font-size:0.7rem; font-weight:700; }
        .status-pending  { background:rgba(250,204,21,0.15); color:var(--warning); }
        .status-approved { background:rgba(34,197,94,0.15);  color:#86efac; }
        .status-rejected { background:rgba(239,68,68,0.15);  color:#fca5a5; }

        /* ── BOUTONS ── */
        .admin-actions { display: flex; gap: 8px; margin-bottom: 10px; }
        .btn-action {
            flex: 1; padding: 8px; border-radius: 6px;
            font-size: 0.78rem; font-weight: 600; cursor: pointer;
            display: flex; justify-content: center; align-items: center;
            gap: 5px; text-decoration: none; transition: 0.25s;
        }
        .btn-update { background: rgba(250,204,21,0.1); color: var(--warning); border: 1px solid var(--warning); }
        .btn-update:hover { background: var(--warning); color: #000; }
        .btn-delete { background: rgba(239,68,68,0.1); color: #f87171; border: 1px solid #f87171; }
        .btn-delete:hover { background: var(--danger); color: white; }

        .download-btn {
            width: 100%; background: var(--accent); color: #0a0e1a;
            border: none; padding: 10px; border-radius: 8px;
            font-weight: 700; cursor: pointer; transition: 0.3s;
            font-size: 0.88rem; font-family: 'Inter', sans-serif;
        }
        .download-btn:hover { background: #7dd3fc; }

        /* ── EMPTY ── */
        .empty-state {
            grid-column: 1/-1; text-align: center;
            padding: 60px; color: var(--gray);
        }
        .empty-state i { font-size: 3rem; display: block; margin-bottom: 15px; }
    </style>
</head>
<body>

<%
    HttpSession sess = request.getSession(false);
    String flashSuccess = null, flashError = null;
    if (sess != null) {
        flashSuccess = (String) sess.getAttribute("flashSuccess");
        flashError   = (String) sess.getAttribute("flashError");
        sess.removeAttribute("flashSuccess");
        sess.removeAttribute("flashError");
    }
    String currentUser = (sess != null && sess.getAttribute("user") != null)
                       ? sess.getAttribute("user").toString() : "Visiteur";
    List<Mod> mods = (List<Mod>) request.getAttribute("mods");
%>

<nav>
    <div class="nav-links">
        <a href="index.html">Accueil</a>
        <a href="<%= request.getContextPath() %>/mods" class="active">Mods</a>
        <a href="jeux.jsp">Jeux</a>
    </div>
    <div class="user-section">
        <i class="bi bi-person-circle"></i>
        <span><%= currentUser %></span>
        <form action="<%= request.getContextPath() %>/LogoutController" method="post" style="display:inline;">
            <button type="submit" class="logout-btn">Déconnexion</button>
        </form>
    </div>
</nav>

<div class="container">

    <%-- Flash messages --%>
    <% if (flashSuccess != null) { %>
        <div class="flash flash-success"><i class="bi bi-check-circle"></i> <%= flashSuccess %></div>
    <% } %>
    <% if (flashError != null) { %>
        <div class="flash flash-error"><i class="bi bi-exclamation-circle"></i> <%= flashError %></div>
    <% } %>

    <div class="toolbar">
        <h1 class="header-title">🎮 Catalogue des <span>Mods</span></h1>
        <a href="<%= request.getContextPath() %>/addMod" class="btn-add">
            <i class="bi bi-plus-lg"></i> Ajouter un Mod
        </a>
    </div>

    <div class="mods-grid">
    <%
        if (mods != null && !mods.isEmpty()) {
            for (Mod mod : mods) {
                String title    = (mod.getTitle()    != null) ? mod.getTitle()    : "Sans titre";
                String category = (mod.getCategory() != null) ? mod.getCategory() : "Autre";
                String catLower = category.toLowerCase();

                // Emoji par catégorie
                String emoji = "🎮";
                if      (catLower.contains("graphismes"))  emoji = "🖼️";
                else if (catLower.contains("gameplay"))    emoji = "⚔️";
                else if (catLower.contains("personnages")) emoji = "👤";
                else if (catLower.contains("maps"))        emoji = "🗺️";
                else if (catLower.contains("sons"))        emoji = "🎵";
                else if (catLower.contains("interface"))   emoji = "🖥️";

                // Classe bannière
                String bannerClass = "banner-default";
                if      (catLower.contains("graphismes"))  bannerClass = "banner-graphismes";
                else if (catLower.contains("gameplay"))    bannerClass = "banner-gameplay";
                else if (catLower.contains("personnages")) bannerClass = "banner-personnages";
                else if (catLower.contains("maps"))        bannerClass = "banner-maps";
                else if (catLower.contains("sons"))        bannerClass = "banner-sons";
                else if (catLower.contains("interface"))   bannerClass = "banner-interface";
                else                                       bannerClass = "banner-autre";

                // Classe badge
                String badgeClass = "badge-autre";
                if      (catLower.contains("graphismes"))  badgeClass = "badge-graphismes";
                else if (catLower.contains("gameplay"))    badgeClass = "badge-gameplay";
                else if (catLower.contains("personnages")) badgeClass = "badge-personnages";
                else if (catLower.contains("maps"))        badgeClass = "badge-maps";
                else if (catLower.contains("sons"))        badgeClass = "badge-sons";
                else if (catLower.contains("interface"))   badgeClass = "badge-interface";

                // Statut
                String statusCss = "status-pending";
                String statusTxt = "⏳ En attente";
                if ("approved".equals(mod.getStatus())) { statusCss = "status-approved"; statusTxt = "✅ Approuvé"; }
                if ("rejected".equals(mod.getStatus())) { statusCss = "status-rejected"; statusTxt = "❌ Rejeté"; }

                // Prix
                String priceDisplay = mod.getPrice() > 0
                    ? String.format("%.2f €", mod.getPrice()) : "Gratuit";
    %>
        <div class="mod-card">
            <%-- Bannière colorée avec emoji --%>
            <div class="card-banner <%= bannerClass %>">
                <%= emoji %>
                <span class="card-badge <%= badgeClass %>"><%= category %></span>
            </div>

            <div class="card-body">
                <div class="game-title"><%= title %></div>
                <div class="author-text">Par <strong><%= mod.getAuthor() %></strong></div>

                <div class="card-meta">
                    <span><i class="bi bi-download"></i> <%= mod.getDownloads() %></span>
                    <span><i class="bi bi-tag"></i> #<%= mod.getId() %></span>
                    <% if (mod.getVersion() != null && !mod.getVersion().isEmpty()) { %>
                        <span><i class="bi bi-code-slash"></i> v<%= mod.getVersion() %></span>
                    <% } %>
                    <span><i class="bi bi-currency-euro"></i> <%= priceDisplay %></span>
                    <span class="status-pill <%= statusCss %>"><%= statusTxt %></span>
                </div>

                <div class="admin-actions">
                    <a href="<%= request.getContextPath() %>/updateMod?id=<%= mod.getId() %>"
                       class="btn-action btn-update">
                        <i class="bi bi-pencil"></i> Éditer
                    </a>
                    <form action="<%= request.getContextPath() %>/deleteMod" method="post"
                          style="flex:1;"
                          onsubmit="return confirm('Supprimer ce mod ?');">
                        <input type="hidden" name="id" value="<%= mod.getId() %>">
                        <button type="submit" class="btn-action btn-delete" style="width:100%">
                            <i class="bi bi-trash"></i> Retirer
                        </button>
                    </form>
                </div>

                <form action="<%= request.getContextPath() %>/downloadMod" method="post">
                    <input type="hidden" name="id" value="<%= mod.getId() %>">
                    <button type="submit" class="download-btn">
                        <i class="bi bi-download"></i> Télécharger
                    </button>
                </form>
            </div>
        </div>
    <%
        }
    } else {
    %>
        <div class="empty-state">
            <i class="bi bi-inbox"></i>
            <p>Aucun mod disponible.</p>
        </div>
    <% } %>
    </div>
</div>

</body>
</html>