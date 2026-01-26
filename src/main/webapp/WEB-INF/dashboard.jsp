<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, model.Utilisateur" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard – Gestion des Prêts Bancaires LPM</title>
      
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    
    <!-- VOTRE CSS PERSONNALISÉ -->
    
    
    <style>
        /* Styles supplémentaires spécifiques au dashboard */
        .welcome-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            position: relative;
            overflow: hidden;
        }
        
        .welcome-card::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 1px, transparent 1px);
            background-size: 20px 20px;
            opacity: 0.3;
        }
        
        .stat-trend {
            font-size: 0.875rem;
            display: flex;
            align-items: center;
            gap: 0.25rem;
        }
        
        .stat-trend.up {
            color: #10b981;
        }
        
        .stat-trend.down {
            color: #ff5630;
        }
        
        .quick-action-card {
            border-left: 4px solid;
            transition: all 0.3s ease;
        }
        
        .quick-action-card:hover {
            transform: translateX(8px);
        }
        
        .risk-indicator {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            display: inline-block;
            margin-right: 6px;
        }
        
        .risk-low { background-color: #10b981; }
        .risk-medium { background-color: #ffab00; }
        .risk-high { background-color: #ff5630; }
        
        .activity-timeline {
            position: relative;
            padding-left: 1.5rem;
        }
        
        .activity-timeline::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            bottom: 0;
            width: 2px;
            background: linear-gradient(to bottom, #0052cc, #00b8d9);
        }
        
        .activity-item {
            position: relative;
            padding-bottom: 1.5rem;
        }
        
        .activity-item::before {
            content: '';
            position: absolute;
            left: -1.7rem;
            top: 0.25rem;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: #0052cc;
            border: 2px solid white;
            box-shadow: 0 0 0 3px #dee7ff;
        }
        
        @keyframes loading {
            0% { background-position: 200% 0; }
            100% { background-position: -200% 0; }
        }
        
        /* Animation pour les cartes */
        @keyframes cardEntrance {
            from {
                opacity: 0;
                transform: translateY(30px) scale(0.9);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }
        
        .card-entrance {
            animation: cardEntrance 0.6s cubic-bezier(0.4, 0, 0.2, 1) forwards;
        }
        
        /* Délais d'animation pour chaque carte */
        .card-entrance:nth-child(1) { animation-delay: 0.1s; }
        .card-entrance:nth-child(2) { animation-delay: 0.2s; }
        .card-entrance:nth-child(3) { animation-delay: 0.3s; }
        .card-entrance:nth-child(4) { animation-delay: 0.4s; }
        
        /* IMPORTANT: Ajouter un padding-top pour compenser la navbar fixe */
        .dashboard-container {
            padding-top: 85px;
            min-height: 100vh;
        }
    </style>
</head>

<body>
    <!-- Inclusion de la navbar -->
    <jsp:include page="layout/navbar.jsp"/>

    <!-- Conteneur principal avec padding pour la navbar fixe -->
    <div class="dashboard-container">
    <%
        Utilisateur currentUser = (Utilisateur) session.getAttribute("user");
        boolean isAdmin = currentUser != null && "ADMIN".equals(currentUser.getRole());
        
        // Récupération des données pour les graphiques
        Map<String,Integer> risques = (Map<String,Integer>) request.getAttribute("risques");
        if (risques == null) {
            risques = new HashMap<>();
            risques.put("Faible", 0);
            risques.put("Moyen", 0);
            risques.put("Élevé", 0);
        }
        
        // Données du dashboard
        Integer nbClients = (Integer) request.getAttribute("nbClients");
        Integer nbPrets = (Integer) request.getAttribute("nbPrets");
        if (nbClients == null) nbClients = 0;
        if (nbPrets == null) nbPrets = 0;
        
        // Formatage de la date
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("EEEE d MMMM yyyy", java.util.Locale.FRANCE);
        String dateFormatted = sdf.format(new java.util.Date());
        
        // Calcul des tendances (simulées pour l'exemple)
        int clientTrend = 12;
        int pretTrend = 8;
    %>

    <div class="container mt-4">
        <!-- SECTION BIENVENUE ET STATISTIQUES -->
        <div class="row mb-5">
            <div class="col-12">
                <div class="welcome-card card border-0 shadow-lg overflow-hidden">
                    <div class="card-body p-4 p-lg-5">
                        <div class="row align-items-center">
                            <div class="col-lg-8">
                                <h1 class="display-6 fw-bold mb-3">
                                    Bonjour, <span class="text-warning"><%= currentUser != null ? currentUser.getLogin() : "Utilisateur" %></span> 👋
                                </h1>
                                <p class="lead mb-4 opacity-90">
                                    Bienvenue sur votre tableau de bord LPM Banque. 
                                    Voici un aperçu de votre activité aujourd'hui.
                                </p>
                                <div class="d-flex flex-wrap gap-3">
                                    <span class="badge bg-white text-primary px-3 py-2">
                                        <i class="bi bi-calendar-check me-2"></i>
                                        <%= dateFormatted %>
                                    </span>
                                    <span class="badge bg-white text-success px-3 py-2">
                                        <i class="bi bi-clock-history me-2"></i>
                                        Dernière connexion : Aujourd'hui
                                    </span>
                                </div>
                            </div>
                            <div class="col-lg-4 text-lg-end text-center mt-4 mt-lg-0">
                                <div class="bg-white bg-opacity-20 rounded-3 p-4 d-inline-block">
                                    <i class="bi bi-graph-up-arrow display-1 text-white"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- CARTES DE STATISTIQUES PRINCIPALES -->
        <div class="row g-4 mb-5">
            <!-- Carte Clients -->
            <div class="col-xl-3 col-lg-4 col-md-6">
                <div class="card stat-card shadow-hover border-0 card-entrance">
                    <div class="card-body d-flex flex-column align-items-center">
                        <div class="position-relative mb-3">
                            <div class="bg-primary bg-opacity-10 rounded-3 p-3">
                                <img src="assets/img/icon-clients.png" height="56" 
                                     class="rounded-2" alt="Clients">
                            </div>
                            <div class="position-absolute top-0 end-0 translate-middle badge bg-primary rounded-circle p-2 shadow-sm">
                                <i class="bi bi-arrow-up-right fs-6"></i>
                            </div>
                        </div>
                        <h6 class="stat-label text-uppercase">Clients actifs</h6>
                        <h2 class="stat-number text-primary mb-2">
                            <%= nbClients %>
                        </h2>
                        <div class="stat-trend up mb-3">
                            <i class="bi bi-arrow-up-right"></i>
                            +<%= clientTrend %>% ce mois-ci
                        </div>
                        <a href="ClientServlet" class="btn btn-outline-primary btn-sm px-4 py-2">
                            <i class="bi bi-eye me-1"></i> Voir les clients
                        </a>
                    </div>
                </div>
            </div>
            
            <!-- Carte Prêts -->
            <div class="col-xl-3 col-lg-4 col-md-6">
                <div class="card stat-card shadow-hover border-0 card-entrance">
                    <div class="card-body d-flex flex-column align-items-center">
                        <div class="position-relative mb-3">
                            <div class="bg-success bg-opacity-10 rounded-3 p-3">
                                <img src="assets/img/icon-prets.png" height="56" 
                                     class="rounded-2" alt="Prêts">
                            </div>
                            <div class="position-absolute top-0 end-0 translate-middle badge bg-success rounded-circle p-2 shadow-sm">
                                <i class="bi bi-graph-up fs-6"></i>
                            </div>
                        </div>
                        <h6 class="stat-label text-uppercase">Prêts en cours</h6>
                        <h2 class="stat-number text-success mb-2">
                            <%= nbPrets %>
                        </h2>
                        <div class="stat-trend up mb-3">
                            <i class="bi bi-arrow-up-right"></i>
                            +<%= pretTrend %>% ce mois-ci
                        </div>
                        <a href="PretServlet" class="btn btn-outline-success btn-sm px-4 py-2">
                            <i class="bi bi-list-check me-1"></i> Explorer les prêts
                        </a>
                    </div>
                </div>
            </div>
            
            <!-- Carte Agents (Admin seulement) -->
            <% if (isAdmin) { %>
            <div class="col-xl-3 col-lg-4 col-md-6">
                <div class="card stat-card shadow-hover border-0 card-entrance">
                    <div class="card-body d-flex flex-column align-items-center">
                        <div class="position-relative mb-3">
                            <div class="bg-warning bg-opacity-10 rounded-3 p-3">
                                <img src="assets/img/icon-users.png" height="56" 
                                     class="rounded-2" alt="Agents">
                            </div>
                            <div class="position-absolute top-0 end-0 translate-middle badge bg-warning rounded-circle p-2 shadow-sm">
                                <i class="bi bi-shield-check fs-6"></i>
                            </div>
                        </div>
                        <h6 class="stat-label text-uppercase">Agents</h6>
                        <h2 class="stat-number text-warning mb-2" id="agentCount">-</h2>
                        <div class="stat-trend mb-3 text-muted">
                            <i class="bi bi-dash-circle"></i>
                            Administration système
                        </div>
                        <a href="UserServlet" class="btn btn-outline-warning btn-sm px-4 py-2">
                            <i class="bi bi-people me-1"></i> Gérer les agents
                        </a>
                    </div>
                </div>
            </div>
            <% } %>
            
            <!-- Carte Performance -->
            <div class="col-xl-3 col-lg-4 col-md-6">
                <div class="card stat-card shadow-hover border-0 card-entrance">
                    <div class="card-body d-flex flex-column align-items-center">
                        <div class="position-relative mb-3">
                            <div class="bg-info bg-opacity-10 rounded-3 p-3">
                                <i class="bi bi-speedometer2 display-6 text-info"></i>
                            </div>
                            <div class="position-absolute top-0 end-0 translate-middle badge bg-info rounded-circle p-2 shadow-sm">
                                <i class="bi bi-lightning-charge fs-6"></i>
                            </div>
                        </div>
                        <h6 class="stat-label text-uppercase">Performance</h6>
                        <h2 class="stat-number text-info mb-2">94%</h2>
                        <div class="progress w-75 mb-3" style="height: 8px;">
                            <div class="progress-bar bg-info" style="width: 94%"></div>
                        </div>
                        <a href="#" class="btn btn-outline-info btn-sm px-4 py-2">
                            <i class="bi bi-graph-up-arrow me-1"></i> Voir les rapports
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- SECTION ACCÈS RAPIDE -->
        <div class="row mb-5">
            <div class="col-12">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-transparent border-0 pb-2">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">
                                <i class="bi bi-lightning-charge-fill text-warning me-2"></i>
                                Accès rapide
                            </h5>
                            <span class="badge bg-primary bg-opacity-10 text-primary">
                                <i class="bi bi-clock me-1"></i>
                                Actions fréquentes
                            </span>
                        </div>
                    </div>
                    <div class="card-body pt-3">
                        <div class="row g-3">
                            <div class="col-lg-3 col-md-6">
                                <a href="ClientServlet?action=showAdd" 
                                   class="card quick-action-card border-start border-success shadow-sm h-100 text-decoration-none">
                                    <div class="card-body">
                                        <div class="d-flex align-items-start">
                                            <div class="bg-success bg-opacity-10 rounded-2 p-2 me-3">
                                                <i class="bi bi-person-plus-fill text-success fs-4"></i>
                                            </div>
                                            <div>
                                                <h6 class="fw-bold mb-1">Nouveau client</h6>
                                                <p class="text-muted small mb-0">Ajouter un client au système</p>
                                            </div>
                                        </div>
                                    </div>
                                </a>
                            </div>
                            
                            <div class="col-lg-3 col-md-6">
                                <a href="PretServlet" 
                                   class="card quick-action-card border-start border-info shadow-sm h-100 text-decoration-none">
                                    <div class="card-body">
                                        <div class="d-flex align-items-start">
                                            <div class="bg-info bg-opacity-10 rounded-2 p-2 me-3">
                                                <i class="bi bi-wallet2 text-info fs-4"></i>
                                            </div>
                                            <div>
                                                <h6 class="fw-bold mb-1">Portefeuille prêts</h6>
                                                <p class="text-muted small mb-0">Gérer tous les prêts</p>
                                            </div>
                                        </div>
                                    </div>
                                </a>
                            </div>
                            
                            <% if (isAdmin) { %>
                            <div class="col-lg-3 col-md-6">
                                <a href="UserServlet" 
                                   class="card quick-action-card border-start border-warning shadow-sm h-100 text-decoration-none">
                                    <div class="card-body">
                                        <div class="d-flex align-items-start">
                                            <div class="bg-warning bg-opacity-10 rounded-2 p-2 me-3">
                                                <i class="bi bi-shield-lock text-warning fs-4"></i>
                                            </div>
                                            <div>
                                                <h6 class="fw-bold mb-1">Administration</h6>
                                                <p class="text-muted small mb-0">Gérer les utilisateurs</p>
                                            </div>
                                        </div>
                                    </div>
                                </a>
                            </div>
                            <% } %>
                            
                            <div class="col-lg-3 col-md-6">
                                <a href="#" 
                                   class="card quick-action-card border-start border-primary shadow-sm h-100 text-decoration-none">
                                    <div class="card-body">
                                        <div class="d-flex align-items-start">
                                            <div class="bg-primary bg-opacity-10 rounded-2 p-2 me-3">
                                                <i class="bi bi-graph-up-arrow text-primary fs-4"></i>
                                            </div>
                                            <div>
                                                <h6 class="fw-bold mb-1">Rapports</h6>
                                                <p class="text-muted small mb-0">Analyses détaillées</p>
                                            </div>
                                        </div>
                                    </div>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- SECTION ANALYSE ET GRAPHIQUES -->
        <div class="row g-4 mb-5">
            <!-- Graphique des risques -->
            <div class="col-lg-8">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-header bg-transparent border-0">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">
                                <i class="bi bi-pie-chart-fill text-primary me-2"></i>
                                Répartition des risques
                            </h5>
                            <div class="dropdown">
                                <button class="btn btn-sm btn-outline-secondary dropdown-toggle" 
                                        type="button" data-bs-toggle="dropdown">
                                    Cette semaine
                                </button>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="#">Aujourd'hui</a></li>
                                    <li><a class="dropdown-item" href="#">Cette semaine</a></li>
                                    <li><a class="dropdown-item" href="#">Ce mois</a></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-md-7">
                                <div class="chart-container" style="height: 300px;">
                                    <canvas id="chartRisques"></canvas>
                                </div>
                            </div>
                            <div class="col-md-5">
                                <div class="d-flex flex-column gap-3">
                                    <div class="d-flex align-items-center justify-content-between p-3 rounded-3" 
                                         style="background: rgba(54, 179, 126, 0.1);">
                                        <div class="d-flex align-items-center">
                                            <span class="risk-indicator risk-low"></span>
                                            <span class="fw-bold">Faible</span>
                                        </div>
                                        <div class="text-end">
                                            <h4 class="mb-0 text-success"><%= risques.get("Faible") %></h4>
                                            <small class="text-muted">clients</small>
                                        </div>
                                    </div>
                                    
                                    <div class="d-flex align-items-center justify-content-between p-3 rounded-3" 
                                         style="background: rgba(255, 171, 0, 0.1);">
                                        <div class="d-flex align-items-center">
                                            <span class="risk-indicator risk-medium"></span>
                                            <span class="fw-bold">Moyen</span>
                                        </div>
                                        <div class="text-end">
                                            <h4 class="mb-0 text-warning"><%= risques.get("Moyen") %></h4>
                                            <small class="text-muted">clients</small>
                                        </div>
                                    </div>
                                    
                                    <div class="d-flex align-items-center justify-content-between p-3 rounded-3" 
                                         style="background: rgba(255, 86, 48, 0.1);">
                                        <div class="d-flex align-items-center">
                                            <span class="risk-indicator risk-high"></span>
                                            <span class="fw-bold">Élevé</span>
                                        </div>
                                        <div class="text-end">
                                            <h4 class="mb-0 text-danger"><%= risques.get("Élevé") %></h4>
                                            <small class="text-muted">clients</small>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Analyse et informations -->
            <div class="col-lg-4">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-header bg-transparent border-0">
                        <h5 class="mb-0">
                            <i class="bi bi-info-circle-fill text-info me-2"></i>
                            Analyse & Informations
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="mb-4">
                            <h6 class="fw-bold mb-3">📊 Vue d'ensemble</h6>
                            <p class="text-muted mb-3">
                                Cette analyse est basée sur le dataset CSV importé et séparé
                                en tables <strong>clients</strong> et <strong>prêts</strong>.
                            </p>
                            <div class="alert alert-info border-0">
                                <i class="bi bi-lightbulb me-2"></i>
                                <strong>Insight :</strong> 
                                <%= nbClients != null && nbClients > 50 ? "Portefeuille diversifié" : "Portefeuille en croissance" %>
                            </div>
                        </div>
                        
                        <div class="mb-4">
                            <h6 class="fw-bold mb-3">⚙️ Fonctionnalités clés</h6>
                            <ul class="list-unstyled">
                                <li class="mb-2">
                                    <i class="bi bi-check-circle-fill text-success me-2"></i>
                                    Score calculé par IA métier
                                </li>
                                <li class="mb-2">
                                    <i class="bi bi-check-circle-fill text-success me-2"></i>
                                    Risque Faible / Moyen / Élevé
                                </li>
                                <li class="mb-2">
                                    <i class="bi bi-check-circle-fill text-success me-2"></i>
                                    Portefeuille client individualisé
                                </li>
                                <li class="mb-2">
                                    <i class="bi bi-check-circle-fill text-success me-2"></i>
                                    Export PDF automatique
                                </li>
                                <li>
                                    <i class="bi bi-check-circle-fill text-success me-2"></i>
                                    Interface responsive
                                </li>
                            </ul>
                        </div>
                        
                        <div class="d-grid">
                            <a href="#" class="btn btn-outline-primary">
                                <i class="bi bi-file-text me-1"></i>
                                Documentation technique
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- SECTION ACTIVITÉ RÉCENTE -->
        <div class="row g-4">
            <!-- Activité récente -->
            <div class="col-lg-6">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-transparent border-0">
                        <h5 class="mb-0">
                            <i class="bi bi-activity text-primary me-2"></i>
                            Activité récente
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="activity-timeline">
                            <!-- Activité 1 -->
                            <div class="activity-item">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div>
                                        <h6 class="fw-bold mb-1">Nouveau client ajouté</h6>
                                        <p class="text-muted mb-1">Client #<%= nbClients + 1 %> - Paris</p>
                                        <small class="text-muted">
                                            <i class="bi bi-clock me-1"></i>
                                            Il y a 2 heures
                                        </small>
                                    </div>
                                    <span class="badge bg-success bg-opacity-10 text-success">Complété</span>
                                </div>
                            </div>
                            
                            <!-- Activité 2 -->
                            <div class="activity-item">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div>
                                        <h6 class="fw-bold mb-1">Prêt approuvé</h6>
                                        <p class="text-muted mb-1">Prêt immobilier - 250 000€</p>
                                        <small class="text-muted">
                                            <i class="bi bi-clock me-1"></i>
                                            Il y a 5 heures
                                        </small>
                                    </div>
                                    <span class="badge bg-success bg-opacity-10 text-success">Approuvé</span>
                                </div>
                            </div>
                            
                            <!-- Activité 3 -->
                            <div class="activity-item">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div>
                                        <h6 class="fw-bold mb-1">Analyse de risque</h6>
                                        <p class="text-muted mb-1">Client #45 - Score mis à jour</p>
                                        <small class="text-muted">
                                            <i class="bi bi-clock me-1"></i>
                                            Aujourd'hui, 09:30
                                        </small>
                                    </div>
                                    <span class="badge bg-info bg-opacity-10 text-info">Analyse</span>
                                </div>
                            </div>
                            
                            <!-- Activité 4 -->
                            <div class="activity-item">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div>
                                        <h6 class="fw-bold mb-1">Export PDF généré</h6>
                                        <p class="text-muted mb-1">Portefeuille client #32</p>
                                        <small class="text-muted">
                                            <i class="bi bi-clock me-1"></i>
                                            Hier, 16:45
                                        </small>
                                    </div>
                                    <span class="badge bg-warning bg-opacity-10 text-warning">Export</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="text-center mt-4">
                            <a href="#" class="btn btn-outline-secondary btn-sm">
                                <i class="bi bi-arrow-clockwise me-1"></i>
                                Voir toute l'activité
                            </a>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Performance système -->
            <div class="col-lg-6">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-transparent border-0">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">
                                <i class="bi bi-speedometer2 text-success me-2"></i>
                                Performance système
                            </h5>
                            <span class="badge bg-success">
                                <i class="bi bi-check-circle me-1"></i>
                                Optimal
                            </span>
                        </div>
                    </div>
                    <div class="card-body">
                        <!-- Indicateur CPU -->
                        <div class="mb-4">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="fw-bold">Utilisation CPU</span>
                                <span class="text-success">24%</span>
                            </div>
                            <div class="progress" style="height: 10px;">
                                <div class="progress-bar bg-success" style="width: 24%"></div>
                            </div>
                        </div>
                        
                        <!-- Indicateur Mémoire -->
                        <div class="mb-4">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="fw-bold">Mémoire RAM</span>
                                <span class="text-info">68%</span>
                            </div>
                            <div class="progress" style="height: 10px;">
                                <div class="progress-bar bg-info" style="width: 68%"></div>
                            </div>
                        </div>
                        
                        <!-- Indicateur Base de données -->
                        <div class="mb-4">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="fw-bold">Base de données</span>
                                <span class="text-primary">42%</span>
                            </div>
                            <div class="progress" style="height: 10px;">
                                <div class="progress-bar bg-primary" style="width: 42%"></div>
                            </div>
                        </div>
                        
                        <!-- Statistiques système -->
                        <div class="row text-center mt-4">
                            <div class="col-4">
                                <div class="p-3 rounded-3 bg-primary bg-opacity-10">
                                    <h4 class="text-primary mb-0">0.2s</h4>
                                    <small class="text-muted">Latence</small>
                                </div>
                            </div>
                            <div class="col-4">
                                <div class="p-3 rounded-3 bg-success bg-opacity-10">
                                    <h4 class="text-success mb-0">99.8%</h4>
                                    <small class="text-muted">Disponibilité</small>
                                </div>
                            </div>
                            <div class="col-4">
                                <div class="p-3 rounded-3 bg-info bg-opacity-10">
                                    <h4 class="text-info mb-0">1.2K</h4>
                                    <small class="text-muted">Requêtes/jour</small>
                                </div>
                            </div>
                        </div>
                        
                        <div class="text-center mt-4">
                            <a href="#" class="btn btn-outline-success btn-sm">
                                <i class="bi bi-graph-up-arrow me-1"></i>
                                Surveillance avancée
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </div> <!-- Fin du dashboard-container -->

    <!-- SCRIPTS JAVASCRIPT -->
    <!-- Bootstrap Bundle avec Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
document.addEventListener('DOMContentLoaded', function () {

    // ===== GRAPH RISQUES (CORRIGÉ) =====
    const chartRisques = document.getElementById('chartRisques');

    if (chartRisques) {
        const ctx = chartRisques.getContext('2d');

        const risqueData = {
            "Faible": <%= risques.get("Faible") != null ? risques.get("Faible") : 0 %>,
            "Moyen": <%= risques.get("Moyen") != null ? risques.get("Moyen") : 0 %>,
            "Élevé": <%= risques.get("Élevé") != null ? risques.get("Élevé") : 0 %>
        };

        new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: ['Faible', 'Moyen', 'Élevé'],
                datasets: [{
                    data: [
                        risqueData["Faible"],
                        risqueData["Moyen"],
                        risqueData["Élevé"]
                    ],
                    backgroundColor: [
                        'rgba(54, 179, 126, 0.8)',
                        'rgba(255, 171, 0, 0.8)',
                        'rgba(255, 86, 48, 0.8)'
                    ],
                    borderColor: [
                        'rgba(54, 179, 126, 1)',
                        'rgba(255, 171, 0, 1)',
                        'rgba(255, 86, 48, 1)'
                    ],
                    borderWidth: 2,
                    hoverOffset: 15
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '70%',
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            padding: 20,
                            usePointStyle: true,
                            pointStyle: 'circle'
                        }
                    },
                    tooltip: {
                        callbacks: {
                            label: function (context) {
                                return context.label + ': ' + context.parsed + ' clients';
                            }
                        }
                    }
                },
                animation: {
                    animateScale: true,
                    animateRotate: true,
                    duration: 1500
                }
            }
        });
    }

});
</script>

<script>
            
            // ANIMATIONS ET INTERACTIONS
            
            // Effet de particules pour la carte de bienvenue
            const welcomeCard = document.querySelector('.welcome-card');
            if (welcomeCard) {
                welcomeCard.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-5px)';
                    this.style.boxShadow = '0 20px 40px rgba(0, 0, 0, 0.2)';
                });
                
                welcomeCard.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                    this.style.boxShadow = '';
                });
            }
            
            // Animation pour les cartes statistiques
            const statCards = document.querySelectorAll('.stat-card');
            statCards.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    const number = this.querySelector('.stat-number');
                    if (number) {
                        number.style.transform = 'scale(1.1)';
                    }
                });
                
                card.addEventListener('mouseleave', function() {
                    const number = this.querySelector('.stat-number');
                    if (number) {
                        number.style.transform = 'scale(1)';
                    }
                });
            });
            
            // Mise à jour dynamique du compteur d'agents (simulation)
            const agentCountElement = document.getElementById('agentCount');
            if (agentCountElement) {
                let count = 0;
                const target = 5; // Valeur simulée
                const interval = setInterval(() => {
                    agentCountElement.textContent = count;
                    count++;
                    if (count > target) {
                        clearInterval(interval);
                    }
                }, 100);
            }
            
            // Effet de chargement initial
            document.body.style.opacity = '0';
            setTimeout(() => {
                document.body.style.transition = 'opacity 0.5s ease';
                document.body.style.opacity = '1';
            }, 100);
        });
        
        // FONCTIONS UTILITAIRES
        
        // Rafraîchissement des données
        function refreshDashboard() {
            const refreshBtn = document.querySelector('[onclick="refreshDashboard()"]');
            if (refreshBtn) {
                refreshBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Rafraîchissement...';
                refreshBtn.disabled = true;
            }
            
            // Simulation de rafraîchissement
            setTimeout(() => {
                if (refreshBtn) {
                    refreshBtn.innerHTML = '<i class="bi bi-arrow-clockwise me-1"></i>Rafraîchi';
                    refreshBtn.disabled = false;
                    
                    // Réactiver après 2 secondes
                    setTimeout(() => {
                        refreshBtn.innerHTML = '<i class="bi bi-arrow-clockwise me-1"></i>Rafraîchir';
                    }, 2000);
                }
                
                // Toast de confirmation
                showToast('Dashboard rafraîchi avec succès', 'success');
            }, 1500);
        }
        
        // Fonction pour afficher les toasts
        function showToast(message, type = 'info') {
            const types = {
                success: { bg: 'bg-success', icon: 'bi-check-circle' },
                error: { bg: 'bg-danger', icon: 'bi-x-circle' },
                warning: { bg: 'bg-warning', icon: 'bi-exclamation-circle' },
                info: { bg: 'bg-info', icon: 'bi-info-circle' }
            };
            
            const toast = `
                <div class="position-fixed bottom-0 end-0 p-3" style="z-index: 1060">
                    <div class="toast show" role="alert">
                        <div class="toast-header ${types[type].bg} text-white">
                            <i class="bi ${types[type].icon} me-2"></i>
                            <strong class="me-auto">Notification</strong>
                            <button type="button" class="btn-close btn-close-white" onclick="this.closest('.toast').remove()"></button>
                        </div>
                        <div class="toast-body">
                            ${message}
                        </div>
                    </div>
                </div>
            `;
            
            document.body.insertAdjacentHTML('beforeend', toast);
            
            // Auto-remove après 3 secondes
            setTimeout(() => {
                const toastElement = document.querySelector('.toast:last-child');
                if (toastElement) {
                    toastElement.remove();
                }
            }, 3000);
        }
    </script>

    <!-- Inclusion du footer -->
    <jsp:include page="layout/footer.jsp"/>
</body>
</html>