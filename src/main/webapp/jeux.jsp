<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GameVerse Academy — Jeux</title>
    <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@500;600;700&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        :root {
            --bg:       #0a0e1a;
            --card:     #111827;
            --card2:    #1a2235;
            --accent:   #38bdf8;
            --orange:   #f97316;
            --green:    #22c55e;
            --purple:   #a855f7;
            --white:    #f0f4ff;
            --gray:     #6b7280;
            --border:   #1f2d45;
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

        /* ── HERO ── */
        .hero {
            padding: 60px 5% 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
            border-bottom: 1px solid var(--border);
        }
        .hero-title {
            font-family: 'Rajdhani', sans-serif;
            font-size: 2.8rem;
            font-weight: 700;
            line-height: 1.1;
        }
        .hero-title span { color: var(--accent); }
        .hero-sub {
            color: var(--gray);
            font-size: 0.95rem;
            margin-top: 8px;
        }

        /* ── FILTRES ── */
        .filters-bar {
            padding: 25px 5%;
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            align-items: center;
            border-bottom: 1px solid var(--border);
        }
        .filter-btn {
            padding: 7px 16px;
            border-radius: 20px;
            font-size: 0.82rem;
            font-weight: 500;
            cursor: pointer;
            border: 1px solid var(--border);
            background: transparent;
            color: var(--gray);
            transition: 0.25s;
            font-family: 'Inter', sans-serif;
        }
        .filter-btn:hover, .filter-btn.active {
            border-color: var(--accent);
            color: var(--accent);
            background: rgba(56,189,248,0.08);
        }
        .search-input {
            margin-left: auto;
            padding: 8px 16px;
            border-radius: 8px;
            background: var(--card);
            border: 1px solid var(--border);
            color: var(--white);
            font-size: 0.85rem;
            width: 200px;
            font-family: 'Inter', sans-serif;
        }
        .search-input:focus { outline: none; border-color: var(--accent); }

        /* ── GRID ── */
        .container { max-width: 1300px; margin: 0 auto; padding: 40px 5%; }
        .games-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 24px;
        }

        /* ── CARD ── */
        .game-card {
            background: var(--card);
            border-radius: 14px;
            overflow: hidden;
            border: 1px solid var(--border);
            transition: transform 0.3s, border-color 0.3s, box-shadow 0.3s;
            cursor: pointer;
        }
        .game-card:hover {
            transform: translateY(-6px);
            border-color: var(--accent);
            box-shadow: 0 12px 40px rgba(56,189,248,0.1);
        }

        .card-banner {
            height: 160px;
            position: relative;
            overflow: hidden;
        }
        .card-banner-bg {
            width: 100%; height: 100%;
            display: flex; align-items: center; justify-content: center;
            font-size: 5rem;
        }
        .card-badge {
            position: absolute;
            top: 12px; right: 12px;
            padding: 3px 10px;
            border-radius: 20px;
            font-size: 0.7rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .badge-rpg     { background: rgba(168,85,247,0.2); color: #c084fc; border: 1px solid #a855f7; }
        .badge-action  { background: rgba(249,115,22,0.2); color: #fb923c; border: 1px solid #f97316; }
        .badge-sport   { background: rgba(34,197,94,0.2);  color: #4ade80; border: 1px solid #22c55e; }
        .badge-fps     { background: rgba(239,68,68,0.2);  color: #f87171; border: 1px solid #ef4444; }
        .badge-sandbox { background: rgba(56,189,248,0.2); color: #7dd3fc; border: 1px solid #38bdf8; }
        .badge-horror  { background: rgba(107,114,128,0.2);color: #9ca3af; border: 1px solid #6b7280; }

        .card-body { padding: 18px; }
        .game-title {
            font-family: 'Rajdhani', sans-serif;
            font-size: 1.25rem;
            font-weight: 700;
            margin-bottom: 4px;
        }
        .game-studio {
            color: var(--gray);
            font-size: 0.78rem;
            margin-bottom: 10px;
        }
        .game-desc {
            color: #94a3b8;
            font-size: 0.82rem;
            line-height: 1.5;
            margin-bottom: 14px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        .card-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .mods-count {
            font-size: 0.8rem;
            color: var(--accent);
            display: flex;
            align-items: center;
            gap: 5px;
        }
        .btn-voir-mods {
            padding: 6px 14px;
            background: rgba(56,189,248,0.1);
            color: var(--accent);
            border: 1px solid var(--accent);
            border-radius: 6px;
            font-size: 0.78rem;
            font-weight: 600;
            text-decoration: none;
            transition: 0.25s;
        }
        .btn-voir-mods:hover { background: var(--accent); color: #0a0e1a; }

        /* ── STATS BAR ── */
        .stats-bar {
            display: flex;
            gap: 30px;
            padding: 20px 5%;
            border-bottom: 1px solid var(--border);
            flex-wrap: wrap;
        }
        .stat-item { text-align: center; }
        .stat-num {
            font-family: 'Rajdhani', sans-serif;
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--accent);
        }
        .stat-label { font-size: 0.75rem; color: var(--gray); }

        /* ── EMPTY ── */
        .empty { text-align: center; padding: 60px; color: var(--gray); }
        .empty i { font-size: 3rem; display: block; margin-bottom: 15px; }
    </style>
</head>
<body>

<nav>
    <div class="nav-links">
        <a href="index.html">Accueil</a>
        <a href="<%= request.getContextPath() %>/mods">Mods</a>
        <a href="jeux.jsp" class="active">Jeux</a>
    </div>
    <div class="user-section">
        <i class="bi bi-person-circle"></i>
        <span><%= session.getAttribute("user") != null ? session.getAttribute("user").toString() : "Visiteur" %></span>
        <form action="<%= request.getContextPath() %>/LogoutController" method="post" style="display:inline;">
            <button type="submit" class="logout-btn">Déconnexion</button>
        </form>
    </div>
</nav>

<!-- STATS -->
<div class="stats-bar">
    <div class="stat-item">
        <div class="stat-num">12</div>
        <div class="stat-label">Jeux compatibles</div>
    </div>
    <div class="stat-item">
        <div class="stat-num">500+</div>
        <div class="stat-label">Mods disponibles</div>
    </div>
    <div class="stat-item">
        <div class="stat-num">6</div>
        <div class="stat-label">Genres</div>
    </div>
    <div class="stat-item">
        <div class="stat-num">50K+</div>
        <div class="stat-label">Téléchargements</div>
    </div>
</div>

<!-- HERO -->
<div class="hero">
    <div>
        <h1 class="hero-title">🎮 Catalogue des <span>Jeux</span></h1>
        <p class="hero-sub">Découvrez les jeux compatibles avec les mods GameVerse Academy</p>
    </div>
</div>

<!-- FILTRES -->
<div class="filters-bar">
    <button class="filter-btn active" onclick="filterGames('all', this)">Tous</button>
    <button class="filter-btn" onclick="filterGames('rpg', this)">⚔️ RPG</button>
    <button class="filter-btn" onclick="filterGames('action', this)">💥 Action</button>
    <button class="filter-btn" onclick="filterGames('fps', this)">🔫 FPS</button>
    <button class="filter-btn" onclick="filterGames('sandbox', this)">🧱 Sandbox</button>
    <button class="filter-btn" onclick="filterGames('sport', this)">⚽ Sport</button>
    <button class="filter-btn" onclick="filterGames('horror', this)">👻 Horreur</button>
    <input class="search-input" type="text" placeholder="🔍 Rechercher un jeu..."
           oninput="searchGames(this.value)">
</div>

<!-- GRILLE -->
<div class="container">
    <div class="games-grid" id="gamesGrid">

        <!-- RPG -->
        <div class="game-card" data-genre="rpg">
            <div class="card-banner">
                <div class="card-banner-bg" style="background: linear-gradient(135deg,#1a0a2e,#2d1b4e);">🏔️</div>
                <span class="card-badge badge-rpg">RPG</span>
            </div>
            <div class="card-body">
                <div class="game-title">The Elder Scrolls V: Skyrim</div>
                <div class="game-studio">Bethesda Game Studios • 2011</div>
                <div class="game-desc">Jeu de rôle en monde ouvert se déroulant dans la province nordique de Bordeciel.</div>
                <div class="card-footer">
                    <span class="mods-count"><i class="bi bi-puzzle"></i> 150+ mods</span>
                    <a href="<%= request.getContextPath() %>/mods?cat=Graphismes" class="btn-voir-mods">Voir les mods</a>
                </div>
            </div>
        </div>

        <!-- RPG -->
        <div class="game-card" data-genre="rpg">
            <div class="card-banner">
                <div class="card-banner-bg" style="background: linear-gradient(135deg,#1a0500,#3d1200);">🔥</div>
                <span class="card-badge badge-rpg">RPG</span>
            </div>
            <div class="card-body">
                <div class="game-title">Dark Souls III</div>
                <div class="game-studio">FromSoftware • 2016</div>
                <div class="game-desc">Action-RPG difficile et exigeant dans un monde sombre et mystérieux.</div>
                <div class="card-footer">
                    <span class="mods-count"><i class="bi bi-puzzle"></i> 80+ mods</span>
                    <a href="<%= request.getContextPath() %>/mods?cat=Gameplay" class="btn-voir-mods">Voir les mods</a>
                </div>
            </div>
        </div>

        <!-- RPG -->
        <div class="game-card" data-genre="rpg">
            <div class="card-banner">
                <div class="card-banner-bg" style="background: linear-gradient(135deg,#0a1628,#1e3a5f);">🌙</div>
                <span class="card-badge badge-rpg">RPG</span>
            </div>
            <div class="card-body">
                <div class="game-title">Elden Ring</div>
                <div class="game-studio">FromSoftware • 2022</div>
                <div class="game-desc">Action-RPG en monde ouvert conçu avec George R.R. Martin.</div>
                <div class="card-footer">
                    <span class="mods-count"><i class="bi bi-puzzle"></i> 60+ mods</span>
                    <a href="<%= request.getContextPath() %>/mods?cat=Sons+%26+Musique" class="btn-voir-mods">Voir les mods</a>
                </div>
            </div>
        </div>

        <!-- ACTION -->
        <div class="game-card" data-genre="action">
            <div class="card-banner">
                <div class="card-banner-bg" style="background: linear-gradient(135deg,#0f1923,#1a3040);">🌆</div>
                <span class="card-badge badge-action">Action</span>
            </div>
            <div class="card-body">
                <div class="game-title">GTA V</div>
                <div class="game-studio">Rockstar Games • 2013</div>
                <div class="game-desc">Jeu d'action en monde ouvert se déroulant à Los Santos, inspiré de Los Angeles.</div>
                <div class="card-footer">
                    <span class="mods-count"><i class="bi bi-puzzle"></i> 200+ mods</span>
                    <a href="<%= request.getContextPath() %>/mods?cat=Gameplay" class="btn-voir-mods">Voir les mods</a>
                </div>
            </div>
        </div>

        <!-- ACTION -->
        <div class="game-card" data-genre="action">
            <div class="card-banner">
                <div class="card-banner-bg" style="background: linear-gradient(135deg,#0d1f0d,#1a3a1a);">🌿</div>
                <span class="card-badge badge-action">Action</span>
            </div>
            <div class="card-body">
                <div class="game-title">The Witcher 3</div>
                <div class="game-studio">CD Projekt Red • 2015</div>
                <div class="game-desc">RPG d'action dans un monde fantastique ouvert aux choix moraux complexes.</div>
                <div class="card-footer">
                    <span class="mods-count"><i class="bi bi-puzzle"></i> 90+ mods</span>
                    <a href="<%= request.getContextPath() %>/mods?cat=Graphismes" class="btn-voir-mods">Voir les mods</a>
                </div>
            </div>
        </div>

        <!-- FPS -->
        <div class="game-card" data-genre="fps">
            <div class="card-banner">
                <div class="card-banner-bg" style="background: linear-gradient(135deg,#1a0a0a,#3d1515);">💀</div>
                <span class="card-badge badge-fps">FPS</span>
            </div>
            <div class="card-body">
                <div class="game-title">DOOM Eternal</div>
                <div class="game-studio">id Software • 2020</div>
                <div class="game-desc">FPS ultra-rapide où vous incarnez le Doom Slayer face aux forces des enfers.</div>
                <div class="card-footer">
                    <span class="mods-count"><i class="bi bi-puzzle"></i> 40+ mods</span>
                    <a href="<%= request.getContextPath() %>/mods?cat=Sons+%26+Musique" class="btn-voir-mods">Voir les mods</a>
                </div>
            </div>
        </div>

        <!-- SANDBOX -->
        <div class="game-card" data-genre="sandbox">
            <div class="card-banner">
                <div class="card-banner-bg" style="background: linear-gradient(135deg,#0a1a0a,#1a3510);">🌳</div>
                <span class="card-badge badge-sandbox">Sandbox</span>
            </div>
            <div class="card-body">
                <div class="game-title">Minecraft</div>
                <div class="game-studio">Mojang Studios • 2011</div>
                <div class="game-desc">Jeu de survie et de construction en monde ouvert avec des blocs.</div>
                <div class="card-footer">
                    <span class="mods-count"><i class="bi bi-puzzle"></i> 300+ mods</span>
                    <a href="<%= request.getContextPath() %>/mods?cat=Maps" class="btn-voir-mods">Voir les mods</a>
                </div>
            </div>
        </div>

        <!-- SPORT -->
        <div class="game-card" data-genre="sport">
            <div class="card-banner">
                <div class="card-banner-bg" style="background: linear-gradient(135deg,#0a1a0a,#0a2a0a);">⚽</div>
                <span class="card-badge badge-sport">Sport</span>
            </div>
            <div class="card-body">
                <div class="game-title">EA Sports FC 25</div>
                <div class="game-studio">EA Sports • 2024</div>
                <div class="game-desc">Simulation de football avec les meilleures licences du monde réel.</div>
                <div class="card-footer">
                    <span class="mods-count"><i class="bi bi-puzzle"></i> 50+ mods</span>
                    <a href="<%= request.getContextPath() %>/mods?cat=Personnages" class="btn-voir-mods">Voir les mods</a>
                </div>
            </div>
        </div>

        <!-- HORROR -->
        <div class="game-card" data-genre="horror">
            <div class="card-banner">
                <div class="card-banner-bg" style="background: linear-gradient(135deg,#0a0a0a,#1a1a1a);">👻</div>
                <span class="card-badge badge-horror">Horreur</span>
            </div>
            <div class="card-body">
                <div class="game-title">Resident Evil 4</div>
                <div class="game-studio">Capcom • 2023</div>
                <div class="game-desc">Survival horror en TPS — remake du classique culte de 2005.</div>
                <div class="card-footer">
                    <span class="mods-count"><i class="bi bi-puzzle"></i> 35+ mods</span>
                    <a href="<%= request.getContextPath() %>/mods?cat=Personnages" class="btn-voir-mods">Voir les mods</a>
                </div>
            </div>
        </div>

    </div>
</div>

<script>
    function filterGames(genre, btn) {
        document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        document.querySelectorAll('.game-card').forEach(card => {
            if (genre === 'all' || card.dataset.genre === genre) {
                card.style.display = 'block';
            } else {
                card.style.display = 'none';
            }
        });
    }

    function searchGames(query) {
        const q = query.toLowerCase();
        document.querySelectorAll('.game-card').forEach(card => {
            const title = card.querySelector('.game-title').textContent.toLowerCase();
            const studio = card.querySelector('.game-studio').textContent.toLowerCase();
            card.style.display = (title.includes(q) || studio.includes(q)) ? 'block' : 'none';
        });
    }
</script>

</body>
</html>