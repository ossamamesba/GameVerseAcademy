<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.ac.esi.gameverseacademy.model.Mod" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>GameVerse Academy — Modifier le Mod</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        /* ─── identique à addMod.jsp ─────────────────────────────────────── */
        :root {
            --bg-dark:   #0f172a;
            --card-bg:   #1e293b;
            --accent:    #38bdf8;
            --warning:   #facc15;
            --text-white:#f8fafc;
            --text-gray: #94a3b8;
            --success:   #22c55e;
            --danger:    #ef4444;
            --border:    #334155;
        }
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family:'Inter',sans-serif; background:var(--bg-dark); color:var(--text-white); min-height:100vh; }
        nav {
            background:var(--card-bg); padding:1rem 5%;
            display:flex; justify-content:space-between; align-items:center;
            border-bottom:1px solid var(--border); position:sticky; top:0; z-index:1000;
        }
        .nav-brand { font-weight:700; font-size:1.1rem; color:var(--accent); text-decoration:none; }
        .nav-links a { color:var(--text-white); text-decoration:none; margin-left:20px; font-size:0.9rem; transition:0.3s; }
        .nav-links a:hover { color:var(--accent); }

        .page-wrapper { max-width:780px; margin:50px auto; padding:0 20px 60px; }
        .page-title   { font-size:1.8rem; margin-bottom:8px; }
        .page-subtitle { color:var(--text-gray); margin-bottom:35px; font-size:0.9rem; }

        .mod-id-badge {
            display: inline-block;
            background: rgba(56,189,248,0.1);
            color: var(--accent);
            border: 1px solid var(--accent);
            border-radius: 20px;
            padding: 3px 12px;
            font-size: 0.75rem;
            font-weight: 700;
            margin-bottom: 25px;
        }

        .alert { padding:12px 18px; border-radius:8px; margin-bottom:25px; font-size:0.9rem; display:flex; align-items:center; gap:10px; }
        .alert-error   { background:rgba(239,68,68,0.15);  border:1px solid var(--danger);  color:#fca5a5; }

        form { background:var(--card-bg); border-radius:16px; padding:35px; border:1px solid var(--border); }
        .form-grid { display:grid; grid-template-columns:1fr 1fr; gap:22px; }
        .form-group { display:flex; flex-direction:column; }
        .form-group.full { grid-column:1/-1; }

        label { font-size:0.78rem; font-weight:600; text-transform:uppercase; letter-spacing:1px; color:var(--text-gray); margin-bottom:8px; }
        input, select, textarea {
            background:#0f172a; border:1px solid var(--border); border-radius:8px;
            color:var(--text-white); padding:12px 14px; font-size:0.95rem;
            font-family:'Inter',sans-serif; transition:border-color 0.25s; width:100%;
        }
        input:focus, select:focus, textarea:focus { outline:none; border-color:var(--accent); }
        textarea { resize:vertical; min-height:110px; }
        select option { background:#1e293b; }

        /* Badge statut dans le titre */
        .status-pill {
            display: inline-block;
            padding: 3px 10px; border-radius: 20px; font-size: 0.75rem; font-weight: 700; margin-left: 10px;
        }
        .status-pending  { background:rgba(250,204,21,0.15); color:var(--warning); border:1px solid var(--warning); }
        .status-approved { background:rgba(34,197,94,0.15);  color:#86efac;        border:1px solid var(--success); }
        .status-rejected { background:rgba(239,68,68,0.15);  color:#fca5a5;        border:1px solid var(--danger); }

        .form-footer { display:flex; gap:15px; margin-top:30px; justify-content:flex-end; }
        .btn { padding:12px 28px; border-radius:8px; font-weight:700; font-size:0.95rem; cursor:pointer; border:none; transition:0.25s; text-decoration:none; display:inline-flex; align-items:center; gap:8px; }
        .btn-warning   { background:var(--warning); color:#000; }
        .btn-warning:hover { background:#fde047; }
        .btn-secondary { background:transparent; border:1px solid var(--border); color:var(--text-gray); }
        .btn-secondary:hover { background:#334155; color:var(--text-white); }

        @media (max-width:600px) { .form-grid { grid-template-columns:1fr; } }
    </style>
</head>
<body>

<%
    Mod mod = (Mod) request.getAttribute("mod");
    if (mod == null) { response.sendRedirect(request.getContextPath() + "/mods"); return; }

    String statusLabel = "pending".equals(mod.getStatus()) ? "⏳ En attente"
                       : "approved".equals(mod.getStatus()) ? "✅ Approuvé"
                       : "❌ Rejeté";
    String statusCss   = "pending".equals(mod.getStatus()) ? "status-pending"
                       : "approved".equals(mod.getStatus()) ? "status-approved"
                       : "status-rejected";
%>

<nav>
    <a href="<%= request.getContextPath() %>/mods" class="nav-brand">🎮 GameVerse Academy</a>
    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/mods"><i class="bi bi-grid"></i> Catalogue</a>
        <a href="<%= request.getContextPath() %>/addMod"><i class="bi bi-plus-circle"></i> Ajouter</a>
    </div>
</nav>

<div class="page-wrapper">
    <h1 class="page-title">
        ✏️ Modifier le Mod
        <span class="status-pill <%= statusCss %>"><%= statusLabel %></span>
    </h1>
    <p class="page-subtitle">Modifiez les champs souhaités puis enregistrez.</p>

    <div class="mod-id-badge"><i class="bi bi-tag"></i> ID #<%= mod.getId() %></div>

    <%-- Affichage erreur éventuelle --%>
    <% String error = (String) request.getAttribute("error");
       if (error != null) { %>
        <div class="alert alert-error"><i class="bi bi-exclamation-circle"></i> <%= error %></div>
    <% } %>

    <form action="<%= request.getContextPath() %>/updateMod" method="post">
        <input type="hidden" name="id" value="<%= mod.getId() %>">

        <div class="form-grid">

            <div class="form-group">
                <label for="title">Titre *</label>
                <input type="text" id="title" name="title" required
                       value="<%= mod.getTitle() != null ? mod.getTitle() : "" %>">
            </div>

            <div class="form-group">
                <label for="author">Auteur *</label>
                <input type="text" id="author" name="author" required
                       value="<%= mod.getAuthor() != null ? mod.getAuthor() : "" %>">
            </div>

            <div class="form-group">
                <label for="category">Catégorie</label>
                <select id="category" name="category">
                    <% String cat = mod.getCategory() != null ? mod.getCategory() : ""; %>
                    <option value="Graphismes"    <%= "Graphismes".equals(cat)    ? "selected":"" %>>🖼️ Graphismes</option>
                    <option value="Gameplay"      <%= "Gameplay".equals(cat)      ? "selected":"" %>>🎮 Gameplay</option>
                    <option value="Personnages"   <%= "Personnages".equals(cat)   ? "selected":"" %>>👤 Personnages</option>
                    <option value="Maps"          <%= "Maps".equals(cat)          ? "selected":"" %>>🗺️ Maps</option>
                    <option value="Sons & Musique"<%= "Sons & Musique".equals(cat)? "selected":"" %>>🎵 Sons & Musique</option>
                    <option value="Interface"     <%= "Interface".equals(cat)     ? "selected":"" %>>🖥️ Interface</option>
                    <option value="Autre"         <%= "Autre".equals(cat)         ? "selected":"" %>>⚙️ Autre</option>
                </select>
            </div>

            <div class="form-group">
                <label for="gameTarget">Jeu cible</label>
                <input type="text" id="gameTarget" name="gameTarget"
                       value="<%= mod.getGameTarget() != null ? mod.getGameTarget() : "" %>">
            </div>

            <div class="form-group">
                <label for="version">Version</label>
                <input type="text" id="version" name="version"
                       value="<%= mod.getVersion() != null ? mod.getVersion() : "" %>">
            </div>

            <div class="form-group">
                <label for="price">Prix (€)</label>
                <input type="number" id="price" name="price" min="0" step="0.01"
                       value="<%= mod.getPrice() %>">
            </div>

            <div class="form-group">
                <label for="status">Statut (modération)</label>
                <select id="status" name="status">
                    <% String st = mod.getStatus() != null ? mod.getStatus() : "pending"; %>
                    <option value="pending"  <%= "pending".equals(st)  ? "selected":"" %>>⏳ En attente</option>
                    <option value="approved" <%= "approved".equals(st) ? "selected":"" %>>✅ Approuvé</option>
                    <option value="rejected" <%= "rejected".equals(st) ? "selected":"" %>>❌ Rejeté</option>
                </select>
            </div>

            <div class="form-group full">
                <label for="description">Description</label>
                <textarea id="description" name="description"><%= mod.getDescription() != null ? mod.getDescription() : "" %></textarea>
            </div>

        </div>

        <div class="form-footer">
            <a href="<%= request.getContextPath() %>/mods" class="btn btn-secondary">
                <i class="bi bi-x-lg"></i> Annuler
            </a>
            <button type="submit" class="btn btn-warning">
                <i class="bi bi-save"></i> Sauvegarder les modifications
            </button>
        </div>
    </form>
</div>

</body>
</html>