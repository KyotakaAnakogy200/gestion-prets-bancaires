<%@ page import="java.util.*,model.Pret,service.PredictionService" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Portefeuille client - LPM Banque</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    
    <!-- VOTRE CSS PERSONNALISÉ -->
   
    
    <style>
        /* IMPORTANT: Ajouter un padding-top pour compenser la navbar fixe */
        .portfolio-container {
            padding-top: 85px;
            min-height: 100vh;
        }
        
        .portfolio-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 12px;
        }
        
        .summary-card {
            transition: all 0.3s ease;
            border-left: 4px solid;
        }
        
        .summary-card:hover {
            transform: translateY(-3px);
        }
        
        .pret-item {
            border-left: 4px solid #dee2e6;
            padding-left: 1rem;
            transition: all 0.3s ease;
        }
        
        .pret-item:hover {
            border-left-color: #0052cc;
            background-color: rgba(0, 82, 204, 0.05);
        }
        
        .bg-purple {
            background-color: #6f42c1 !important;
        }
        
        .bg-orange {
            background-color: #fd7e14 !important;
        }
    </style>
</head>

<body>
    <jsp:include page="layout/navbar.jsp"/>

    <!-- Conteneur principal avec padding pour la navbar fixe -->
    <div class="portfolio-container">
    <%
        PredictionService ps = new PredictionService();
        Double revenuObj = (Double) request.getAttribute("revenu");
        double revenu = revenuObj != null ? revenuObj : 0;
        List<Pret> prets = (List<Pret>) request.getAttribute("prets");
        Integer idClient = (Integer) request.getAttribute("idClient");
        
        // Calcul des totaux
        double totalMensuel = 0;
        int totalDuree = 0;
        double totalEngagement = 0;
        double tauxMoyen = 0;
        
        if (prets != null && !prets.isEmpty()) {
            for (Pret p : prets) {
                totalMensuel += p.getMensualite();
                totalDuree += p.getDuree();
                totalEngagement += p.getMensualite() * p.getDuree();
                tauxMoyen += p.getTaux();
            }
            tauxMoyen /= prets.size();
        }
        
        // Analyse des risques
        Map<String, Integer> risqueDistribution = new HashMap<>();
        risqueDistribution.put("Faible", 0);
        risqueDistribution.put("Moyen", 0);
        risqueDistribution.put("Élevé", 0);
        
        if (prets != null) {
            for (Pret p : prets) {
                String risque = ps.risquePret(revenu, p.getMensualite(), p.getDuree());
                risqueDistribution.put(risque, risqueDistribution.get(risque) + 1);
            }
        }
    %>

    <div class="container mt-4">
        <!-- Header du portefeuille -->
        <div class="portfolio-header p-4 mb-4 shadow-sm">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <div class="d-flex align-items-center">
                        <div class="bg-white bg-opacity-20 rounded-3 p-3 me-3">
                            <i class="bi bi-wallet2 display-6"></i>
                        </div>
                        <div>
                            <h2 class="fw-bold mb-1">Portefeuille client</h2>
                            <p class="mb-0 opacity-90">
                                <i class="bi bi-person me-1"></i> Client #<%= idClient %> 
                                <span class="ms-3">
                                    <i class="bi bi-cash-coin me-1"></i> Revenu : <%= String.format("%.0f", revenu) %>€/mois
                                </span>
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 text-md-end">
                    <a href="ExportPdfServlet?idClient=<%= idClient %>" 
                       class="btn btn-light me-2">
                        <i class="bi bi-file-earmark-pdf me-1"></i> PDF
                    </a>
                    <a href="ClientServlet" class="btn btn-outline-light">
                        <i class="bi bi-arrow-left me-1"></i> Retour clients
                    </a>
                </div>
            </div>
        </div>

        <!-- Cartes de synthèse -->
        <div class="row g-4 mb-4">
            <div class="col-lg-3 col-md-6">
                <div class="card summary-card border-start border-primary shadow-sm">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div class="bg-primary bg-opacity-10 rounded-2 p-2 me-3">
                                <i class="bi bi-wallet2 text-primary fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Prêts actifs</h6>
                                <h3 class="mb-0"><%= prets != null ? prets.size() : 0 %></h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-3 col-md-6">
                <div class="card summary-card border-start border-success shadow-sm">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div class="bg-success bg-opacity-10 rounded-2 p-2 me-3">
                                <i class="bi bi-cash-stack text-success fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Mensualité totale</h6>
                                <h3 class="mb-0"><%= String.format("%.0f", totalMensuel) %>€</h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-3 col-md-6">
                <div class="card summary-card border-start border-info shadow-sm">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div class="bg-info bg-opacity-10 rounded-2 p-2 me-3">
                                <i class="bi bi-clock text-info fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Durée moyenne</h6>
                                <h3 class="mb-0">
                                    <%= prets != null && !prets.isEmpty() ? totalDuree / prets.size() : 0 %> mois
                                </h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-3 col-md-6">
                <div class="card summary-card border-start border-warning shadow-sm">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div class="bg-warning bg-opacity-10 rounded-2 p-2 me-3">
                                <i class="bi bi-percent text-warning fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Taux moyen</h6>
                                <h3 class="mb-0"><%= String.format("%.2f", tauxMoyen) %>%</h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="row g-4">
            <!-- Liste des prêts -->
            <div class="col-lg-8">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-transparent border-0">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">
                                <i class="bi bi-list-check text-primary me-2"></i>
                                Détails des prêts
                            </h5>
                            <a href="PretServlet?action=showForm&idClient=<%= idClient %>" 
                               class="btn btn-primary btn-sm">
                                <i class="bi bi-plus-circle me-1"></i> Ajouter un prêt
                            </a>
                        </div>
                    </div>
                    
                    <div class="card-body">
                        <% if (prets == null || prets.isEmpty()) { %>
                            <div class="text-center py-5">
                                <i class="bi bi-wallet2 display-1 text-muted mb-3"></i>
                                <h5 class="text-muted">Aucun prêt enregistré</h5>
                                <p class="text-muted mb-4">Ce client n'a pas encore de prêts</p>
                                <a href="PretServlet?action=showForm&idClient=<%= idClient %>" 
                                   class="btn btn-primary">
                                    <i class="bi bi-plus-circle me-1"></i> Ajouter un prêt
                                </a>
                            </div>
                        <% } else { %>
                            <div class="list-group list-group-flush">
                                <% for (Pret p : prets) { 
                                    String risque = ps.risquePret(revenu, p.getMensualite(), p.getDuree());
                                    double ratio = (p.getMensualite() / revenu) * 100;
                                    
                                    // Couleur selon le type
                                    String typeColor = "primary";
                                    String typeIcon = "bi-wallet2";
                                    if (p.getType().toLowerCase().contains("immobilier")) {
                                        typeColor = "purple";
                                        typeIcon = "bi-house";
                                    } else if (p.getType().toLowerCase().contains("automobile")) {
                                        typeColor = "orange";
                                        typeIcon = "bi-car-front";
                                    }
                                %>
                                <div class="list-group-item border-0 py-3 pret-item">
                                    <div class="row align-items-center">
                                        <div class="col-auto">
                                            <div class="bg-<%= typeColor %> bg-opacity-10 rounded-3 p-2">
                                                <i class="bi <%= typeIcon %> text-<%= typeColor %> fs-3"></i>
                                            </div>
                                        </div>
                                        <div class="col">
                                            <div class="d-flex justify-content-between align-items-start">
                                                <div>
                                                    <h6 class="fw-bold mb-1">
                                                        <%= p.getType() %>
                                                        <span class="badge bg-<%= typeColor %> ms-2"><%= p.getType() %></span>
                                                    </h6>
                                                    <div class="d-flex flex-wrap gap-3 mt-2">
                                                        <div>
                                                            <small class="text-muted d-block">Taux</small>
                                                            <span class="fw-bold"><%= String.format("%.2f", p.getTaux()) %>%</span>
                                                        </div>
                                                        <div>
                                                            <small class="text-muted d-block">Durée</small>
                                                            <span class="fw-bold"><%= p.getDuree() %> mois</span>
                                                        </div>
                                                        <div>
                                                            <small class="text-muted d-block">Mensualité</small>
                                                            <span class="fw-bold"><%= String.format("%.0f", p.getMensualite()) %>€</span>
                                                        </div>
                                                        <div>
                                                            <small class="text-muted d-block">Ratio revenu</small>
                                                            <span class="fw-bold <%= ratio > 40 ? "text-danger" : ratio > 30 ? "text-warning" : "text-success" %>">
                                                                <%= String.format("%.1f", ratio) %>% 
                                                            </span>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="text-end">
                                                    <span class="badge <%= risque.equals("Faible") ? "bg-success" : risque.equals("Moyen") ? "bg-warning" : "bg-danger" %> d-flex align-items-center gap-1">
                                                        <i class="bi bi-shield<%= risque.equals("Faible") ? "-check" : risque.equals("Moyen") ? "-exclamation" : "-x" %>"></i>
                                                        <%= risque %>
                                                    </span>
                                                    <div class="mt-2">
                                                        <small class="text-muted">ID: <%= p.getIdPret() %></small>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <% } %>
                            </div>
                            
                            <!-- Total engagement -->
                            <div class="mt-4 p-3 bg-light rounded-3">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="mb-1">Engagement total</h6>
                                        <small class="text-muted">Montant total à rembourser</small>
                                    </div>
                                    <div class="text-end">
                                        <h4 class="text-primary mb-0"><%= String.format("%.0f", totalEngagement) %>€</h4>
                                        <small class="text-muted"><%= totalDuree %> mois</small>
                                    </div>
                                </div>
                            </div>
                        <% } %>
                    </div>
                </div>
            </div>
            
            <!-- Graphiques et analyse -->
            <div class="col-lg-4">
                <!-- Graphique des mensualités -->
                <div class="card shadow-sm border-0 mb-4">
                    <div class="card-header bg-transparent border-0">
                        <h6 class="mb-0">
                            <i class="bi bi-bar-chart text-primary me-2"></i>
                            Répartition des mensualités
                        </h6>
                    </div>
                    <div class="card-body">
                        <canvas id="chartMensualites" height="200"></canvas>
                    </div>
                </div>
                
                <!-- Analyse des risques -->
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-transparent border-0">
                        <h6 class="mb-0">
                            <i class="bi bi-shield-check text-primary me-2"></i>
                            Analyse des risques
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Faible</span>
                                <span class="fw-bold"><%= risqueDistribution.get("Faible") %></span>
                            </div>
                            <div class="progress" style="height: 8px;">
                                <div class="progress-bar bg-success" 
                                     style="width: <%= prets != null && !prets.isEmpty() ? (risqueDistribution.get("Faible") * 100.0 / prets.size()) : 0 %>%">
                                </div>
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Moyen</span>
                                <span class="fw-bold"><%= risqueDistribution.get("Moyen") %></span>
                            </div>
                            <div class="progress" style="height: 8px;">
                                <div class="progress-bar bg-warning" 
                                     style="width: <%= prets != null && !prets.isEmpty() ? (risqueDistribution.get("Moyen") * 100.0 / prets.size()) : 0 %>%">
                                </div>
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Élevé</span>
                                <span class="fw-bold"><%= risqueDistribution.get("Élevé") %></span>
                            </div>
                            <div class="progress" style="height: 8px;">
                                <div class="progress-bar bg-danger" 
                                     style="width: <%= prets != null && !prets.isEmpty() ? (risqueDistribution.get("Élevé") * 100.0 / prets.size()) : 0 %>%">
                                </div>
                            </div>
                        </div>
                        
                        <div class="alert alert-info border-0 mt-3">
                            <i class="bi bi-info-circle me-2"></i>
                            <small>
                                Le ratio mensualité/revenu ne devrait pas dépasser 40% pour un profil équilibré.
                            </small>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Actions -->
        <div class="d-flex justify-content-between mt-4">
            <div>
                <a href="ClientServlet" class="btn btn-outline-secondary">
                    <i class="bi bi-arrow-left me-1"></i> Retour aux clients
                </a>
            </div>
            <div class="d-flex gap-2">
                <a href="ExportPdfServlet?idClient=<%= idClient %>" 
                   class="btn btn-outline-primary">
                    <i class="bi bi-file-earmark-pdf me-1"></i> Exporter PDF
                </a>
                <a href="PretServlet?action=showForm&idClient=<%= idClient %>" 
                   class="btn btn-primary">
                    <i class="bi bi-plus-circle me-1"></i> Ajouter un prêt
                </a>
            </div>
        </div>
    </div>
    </div> <!-- Fin du portfolio-container -->

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Graphique des mensualités
            const chartMensualites = document.getElementById('chartMensualites');
            if (chartMensualites) {
                const labels = [];
                const dataMensualites = [];
                const backgroundColors = [];
                
                <%
                if (prets != null) {
                    for(Pret p : prets) {
                        String typeColor = "rgba(13, 110, 253, 0.8)";
                        if (p.getType().toLowerCase().contains("immobilier")) {
                            typeColor = "rgba(111, 66, 193, 0.8)";
                        } else if (p.getType().toLowerCase().contains("automobile")) {
                            typeColor = "rgba(253, 126, 20, 0.8)";
                        }
                %>
                labels.push("<%= p.getType() %>");
                dataMensualites.push(<%= p.getMensualite() %>);
                backgroundColors.push("<%= typeColor %>");
                <%
                    }
                }
                %>
                
                if (labels.length > 0) {
                    new Chart(chartMensualites, {
                        type: 'doughnut',
                        data: {
                            labels: labels,
                            datasets: [{
                                data: dataMensualites,
                                backgroundColor: backgroundColors,
                                borderWidth: 2,
                                borderColor: '#fff'
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            plugins: {
                                legend: {
                                    position: 'bottom',
                                    labels: {
                                        padding: 20,
                                        usePointStyle: true
                                    }
                                },
                                tooltip: {
                                    callbacks: {
                                        label: function(context) {
                                            return context.label + ': ' + context.parsed.toLocaleString() + '€';
                                        }
                                    }
                                }
                            },
                            cutout: '60%'
                        }
                    });
                }
            }
            
            // Animation des cartes
            document.querySelectorAll('.pret-item').forEach((item, index) => {
                item.style.animationDelay = (index * 0.1) + 's';
                item.classList.add('fade-in');
            });
        });
    </script>
    
    <jsp:include page="layout/footer.jsp"/>
</body>
</html>