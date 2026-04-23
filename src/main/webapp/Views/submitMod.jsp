<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="ma.ac.esi.gameverseacademy.model.Mod" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>GameVerse Academy — Ajouter un Mod</title>
    <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@500;600;700&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        :root {
            --bg:      #0a0e1a;
            --card:    #111827;
            --card2:   #1a2235;
            --accent:  #38bdf8;
            --white:   #f0f4ff;
            --gray:    #6b7280;
            --success: #22c55e;
            --danger:  #ef4444;
            --warning: #facc15;
            --border:  #1f2d45;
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

        /* ── PAGE ── */
        .page-wrapper {
            max-width: 860px;
            margin: 50px auto;
            padding: 0 20px 80px;
        }

        .page-header { margin-bottom: 35px; }
        .page-title {
            font-family: 'Rajdhani', sans-serif;
            font-size: 2.4rem;
            font-weight: 700;
        }
        .page-title span { color: var(--accent); }
        .page-sub { color: var(--gray); font-size: 0.9rem; margin-top: 6px; }

        /* ── ALERT ── */
        .alert {
            padding: 14px 18px; border-radius: 10px;
            margin-bottom: 25px; font-size: 0.9rem;
            display: flex; align-items: center; gap: 10px;
        }
        .alert-error   { background: rgba(239,68,68,0.12); border: 1px solid var(--danger);  color: #fca5a5; }
        .alert-success { background: rgba(34,197,94,0.12);  border: 1px solid var(--success); color: #86efac; }

        /* ── FORM ── */
        form {
            background: var(--card);
            border-radius: 18px;
            padding: 40px;
            border: 1px solid var(--border);
        }

        .form-section {
            margin-bottom: 30px;
            padding-bottom: 30px;
            border-bottom: 1px solid var(--border);
        }
        .form-section:last-of-type { border-bottom: none; margin-bottom: 0; }

        .section-title {
            font-family: 'Rajdhani', sans-serif;
            font-size: 1rem;
            font-weight: 600;
            color: var(--accent);
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        .form-group { display: flex; flex-direction: column; }
        .form-group.full { grid-column: 1 / -1; }

        label {
            font-size: 0.78rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: var(--gray);
            margin-bottom: 8px;
        }
        label .required { color: var(--accent); margin-left: 3px; }

        input, select, textarea {
            background: var(--bg);
            border: 1px solid var(--border);
            border-radius: 10px;
            color: var(--white);
            padding: 13px 16px;
            font-size: 0.93rem;
            font-family: 'Inter', sans-serif;
            transition: border-color 0.25s, box-shadow 0.25s;
            width: 100%;
        }
        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(56,189,248,0.1);
        }
        input::placeholder, textarea::placeholder { color: #374151; }
        textarea { resize: vertical; min-height: 120px; }
        select option { background: #111827; }

        /* ── PREVIEW BANNIÈRE ── */
        .preview-section {
            background: var(--card2);
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 25px;
            border: 1px solid var(--border);
            display: flex;
            align-items: center;
            gap: 20px;
        }
        .preview-banner {
            width: 80px; height: 80px;
            border-radius: 10px;
            display: flex; align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            transition: 0.3s;
            background: linear-gradient(135deg, #111827, #1f2d45);
        }
        .preview-info { flex: 1; }
        .preview-title {
            font-family: 'Rajdhani', sans-serif;
            font-size: 1.2rem; font-weight: 700;
            color: var(--white);
        }
        .preview-cat {
            font-size: 0.75rem; color: var(--accent);
            margin-top: 4px;
        }

        /* ── FOOTER ── */
        .form-footer {
            display: flex; gap: 15px;
            margin-top: 35px;
            justify-content: flex-end;
        }
        .btn {
            padding: 13px 30px; border-radius: 10px;
            font-weight: 700; font-size: 0.95rem;
            cursor: pointer; border: none; transition: 0.25s;
            text-decoration: none; display: inline-flex;
            align-items: center; gap: 8px;
            font-family: 'Inter', sans-serif;
        }
        .btn-primary   { background: var(--accent); color: #0a0e1a; }
        .btn-primary:hover { background: #7dd3fc; transform: translateY(-1px); }
        .btn-secondary {
            background: transparent;
            border: 1px solid var(--border);
            color: var(--gray);
        }
        .btn-secondary:hover { background: var(--card2); color: var(--white); }

        @media (max-width: 600px) {
            .form-grid { grid-template-columns: 1fr; }
            form { padding: 24px; }
        }
    </style>
</head>
<body>

<%
    HttpSession sess = request.getSession(false);
    String currentUser = (sess != null && sess.getAttribute("user") != null)
                       ? sess.getAttribute("user").toString() : "Visiteur";
    Mod mod = (Mod) request.getAttribute("mod");
%>

<nav>
    <div class="nav-links">
        <a href="index.html">Accueil</a>
        <a href="<%= request.getContextPath() %>/mods">Mods</a>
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

<div class="page-wrapper">

    <div class="page-header">
        <h1 class="page-title">➕ Ajouter un <span>Mod</span></h1>
        <p class="page-sub">Remplissez les informations de votre mod avant publication.</p>
    </div>

    <%-- Erreur --%>
    <% String error = (String) request.getAttribute("error");
       if (error != null) { %>
        <div class="alert alert-error"><i class="bi bi-exclamation-circle"></i> <%= error %></div>
    <% } %>

    <%-- Prévisualisation live --%>
    <div class="preview-section">
        <div class="preview-banner" id="previewBanner">🎮</div>
        <div class="preview-info">
            <div class="preview-title" id="previewTitle">Titre du mod...</div>
            <div class="preview-cat" id="previewCat">Catégorie • Auteur</div>
        </div>
    </div>

    <form action="<%= request.getContextPath() %>/addMod" method="post">

        <%-- SECTION 1 : Informations principales --%>
        <div class="form-section">
            <div class="section-title"><i class="bi bi-info-circle"></i> Informations principales</div>
            <div class="form-grid">

                <div class="form-group">
                    <label>Titre <span class="required">*</span></label>
                    <input type="text" name="title" id="inputTitle" required
                           placeholder="Ex : Skyrim HD Overhaul"
                           value="<%= mod != null && mod.getTitle() != null ? mod.getTitle() : "" %>">
                </div>

                <div class="form-group">
                    <label>Auteur <span class="required">*</span></label>
                    <input type="text" name="author" id="inputAuthor" required
                           placeholder="Votre pseudo"
                           value="<%= mod != null && mod.getAuthor() != null ? mod.getAuthor() : "" %>">
                </div>

                <div class="form-group">
                    <label>Catégorie</label>
                    <select name="category" id="inputCat">
                        <% String cat = (mod != null && mod.getCategory() != null) ? mod.getCategory() : ""; %>
                        <option value="Graphismes"     <%= "Graphismes".equals(cat)     ? "selected":"" %>>🖼️ Graphismes</option>
                        <option value="Gameplay"       <%= "Gameplay".equals(cat)       ? "selected":"" %>>⚔️ Gameplay</option>
                        <option value="Personnages"    <%= "Personnages".equals(cat)    ? "selected":"" %>>👤 Personnages</option>
                        <option value="Maps"           <%= "Maps".equals(cat)           ? "selected":"" %>>🗺️ Maps</option>
                        <option value="Sons & Musique" <%= "Sons & Musique".equals(cat) ? "selected":"" %>>🎵 Sons & Musique</option>
                        <option value="Interface"      <%= "Interface".equals(cat)      ? "selected":"" %>>🖥️ Interface</option>
                        <option value="Autre"          <%= "Autre".equals(cat)          ? "selected":"" %>>⚙️ Autre</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Jeu cible</label>
                    <input type="text" name="gameTarget"
                           placeholder="Ex : Skyrim, GTA V, Minecraft…"
                           value="<%= mod != null && mod.getGameTarget() != null ? mod.getGameTarget() : "" %>">
                </div>

                <div class="form-group full">
                    <label>Description</label>
                    <textarea name="description"
                              placeholder="Décrivez les fonctionnalités de votre mod..."><%= mod != null && mod.getDescription() != null ? mod.getDescription() : "" %></textarea>
                </div>

            </div>
        </div>

        <%-- SECTION 2 : Détails techniques --%>
        <div class="form-section">
            <div class="section-title"><i class="bi bi-gear"></i> Détails techniques</div>
            <div class="form-grid">

                <div class="form-group">
                    <label>Version</label>
                    <input type="text" name="version"
                           placeholder="Ex : 1.0.0"
                           value="<%= mod != null && mod.getVersion() != null ? mod.getVersion() : "" %>">
                </div>

                <div class="form-group">
                    <label>Prix (€)</label>
                    <input type="number" name="price" min="0" step="0.01"
                           placeholder="0.00 = Gratuit"
                           value="<%= mod != null ? mod.getPrice() : "0.00" %>">
                </div>

                <div class="form-group">
                    <label>Statut</label>
                    <select name="status">
                        <% String st = (mod != null && mod.getStatus() != null) ? mod.getStatus() : "pending"; %>
                        <option value="pending"  <%= "pending".equals(st)  ? "selected":"" %>>⏳ En attente de validation</option>
                        <option value="approved" <%= "approved".equals(st) ? "selected":"" %>>✅ Approuvé</option>
                        <option value="rejected" <%= "rejected".equals(st) ? "selected":"" %>>❌ Rejeté</option>
                    </select>
                </div>

            </div>
        </div>

        <div class="form-footer">
            <a href="<%= request.getContextPath() %>/mods" class="btn btn-secondary">
                <i class="bi bi-arrow-left"></i> Annuler
            </a>
            <button type="submit" class="btn btn-primary">
                <i class="bi bi-send"></i> Publier le Mod
            </button>
        </div>

    </form>
</div>

<script>
    const emojis = {
        'Graphismes':     '🖼️',
        'Gameplay':       '⚔️',
        'Personnages':    '👤',
        'Maps':           '🗺️',
        'Sons & Musique': '🎵',
        'Interface':      '🖥️',
        'Autre':          '⚙️'
    };
    const gradients = {
        'Graphismes':     'linear-gradient(135deg,#0d1b2a,#1a3a5c)',
        'Gameplay':       'linear-gradient(135deg,#1a0a2e,#2d1b4e)',
        'Personnages':    'linear-gradient(135deg,#1a0a0a,#3d1515)',
        'Maps':           'linear-gradient(135deg,#0a1a0a,#1a3510)',
        'Sons & Musique': 'linear-gradient(135deg,#1a1a0a,#3d3510)',
        'Interface':      'linear-gradient(135deg,#0a0a1a,#1a1a3d)',
        'Autre':          'linear-gradient(135deg,#0f1923,#1a3040)'
    };

    const titleInput  = document.getElementById('inputTitle');
    const authorInput = document.getElementById('inputAuthor');
    const catSelect   = document.getElementById('inputCat');
    const previewTitle  = document.getElementById('previewTitle');
    const previewCat    = document.getElementById('previewCat');
    const previewBanner = document.getElementById('previewBanner');

    function updatePreview() {
        const t   = titleInput.value  || 'Titre du mod...';
        const a   = authorInput.value || 'Auteur';
        const cat = catSelect.value;
        previewTitle.textContent  = t;
        previewCat.textContent    = cat + ' • ' + a;
        previewBanner.textContent = emojis[cat] || '🎮';
        previewBanner.style.background = gradients[cat] || 'linear-gradient(135deg,#111827,#1f2d45)';
    }

    titleInput.addEventListener('input',  updatePreview);
    authorInput.addEventListener('input', updatePreview);
    catSelect.addEventListener('change',  updatePreview);
    updatePreview();
</script>

</body>
</html>