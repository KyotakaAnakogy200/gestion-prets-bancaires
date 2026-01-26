<%@ page import="java.util.*, model.Client" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Liste des clients - LPM Banque</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <!-- VOTRE CSS PERSONNALISÉ -->
   
    
    <style>
        /* IMPORTANT: Ajouter un padding-top pour compenser la navbar fixe */
        .clients-container {
            padding-top: 85px;
            min-height: 100vh;
        }
        
        .clickable-row {
            cursor: pointer;
            transition: all 0.2s ease;
        }
        
        .clickable-row:hover {
            background-color: rgba(0, 82, 204, 0.05);
        }
        
        .avatar {
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .empty-state {
            padding: 3rem 1rem;
            text-align: center;
        }
    </style>
</head>

<body>
    <jsp:include page="layout/navbar.jsp"/>
    
    <!-- Conteneur principal avec padding pour la navbar fixe -->
    <div class="clients-container">
    <div class="container mt-4">
        <!-- Header -->
        <div class="page-header mb-4">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h2 class="fw-bold mb-2">
                        <i class="bi bi-people-fill text-primary me-2"></i>
                        Gestion des clients
                    </h2>
                    <p class="text-muted mb-0">
                        Gérez votre portefeuille client et leurs prêts
                    </p>
                </div>
                <a href="DashboardServlet" class="btn btn-outline-secondary">
                    <i class="bi bi-arrow-left me-1"></i> Retour dashboard
                </a>
            </div>
        </div>

        <!-- Barre de recherche et actions -->
        <div class="card border-0 shadow-sm mb-4">
            <div class="card-body">
                <div class="row align-items-center">
                    <div class="col-md-6 mb-3 mb-md-0">
                        <form method="get" action="ClientServlet" class="d-flex">
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0">
                                    <i class="bi bi-search"></i>
                                </span>
                                <input type="text" name="search" class="form-control" 
                                       placeholder="Rechercher par ID, ville ou code postal...">
                                <button class="btn btn-primary" type="submit">
                                    <i class="bi bi-search me-1"></i> Rechercher
                                </button>
                            </div>
                        </form>
                    </div>
                    <div class="col-md-6 text-md-end">
                        <a href="ClientServlet?action=showAdd" class="btn btn-success">
                            <i class="bi bi-person-plus me-1"></i> Nouveau client
                        </a>
                        
                    </div>
                </div>
            </div>
        </div>

        <!-- Tableau des clients -->
        <div class="card border-0 shadow-sm fade-in">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="ps-4">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="selectAll">
                                    </div>
                                </th>
                                <th>
                                    <div class="d-flex align-items-center gap-2">
                                        <span>ID Client</span>
                                        <i class="bi bi-sort-numeric-down text-muted"></i>
                                    </div>
                                </th>
                                <th>
                                    <div class="d-flex align-items-center gap-2">
                                        <span>Localisation</span>
                                        <i class="bi bi-geo-alt text-muted"></i>
                                    </div>
                                </th>
                                <th>
                                    <div class="d-flex align-items-center gap-2">
                                        <span>Revenu</span>
                                        <i class="bi bi-currency-euro text-muted"></i>
                                    </div>
                                </th>
                                <th>
                                    <div class="d-flex align-items-center gap-2">
                                        <span>Score crédit</span>
                                        <i class="bi bi-graph-up text-muted"></i>
                                    </div>
                                </th>
                                <th>
                                    <div class="d-flex align-items-center gap-2">
                                        <span>Niveau risque</span>
                                        <i class="bi bi-shield text-muted"></i>
                                    </div>
                                </th>
                                <th class="text-end pe-4">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                            List<Map<String, Object>> clientsWithRisque = (List<Map<String, Object>>) request.getAttribute("clientsWithRisque");
                            if (clientsWithRisque != null && !clientsWithRisque.isEmpty()) {
                                for (Map<String, Object> clientInfo : clientsWithRisque) {
                                    Client c = (Client) clientInfo.get("client");
                                    Double score = (Double) clientInfo.get("score");
                                    String risque = (String) clientInfo.get("risque");
                                    String badgeClass = (String) clientInfo.get("badgeClass");
                                    
                                    // Icône selon la ville
                                    String villeIcon = "bi-building";
                                    if (c.getVille().toLowerCase().contains("paris")) villeIcon = "bi-building-fill";
                                    else if (c.getVille().length() < 8) villeIcon = "bi-house";
                            %>
                            <tr class="clickable-row" 
                                onclick="window.location='PretServlet?idClient=<%=c.getIdClient()%>'"
                                data-href="PretServlet?idClient=<%=c.getIdClient()%>">
                                <td class="ps-4">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" value="<%= c.getIdClient() %>">
                                    </div>
                                </td>
                                
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="avatar bg-primary bg-opacity-10 text-primary rounded-circle p-2 me-3">
                                            <i class="bi bi-person-fill"></i>
                                        </div>
                                        <div>
                                            <div class="fw-bold">#<%= c.getIdClient() %></div>
                                            <small class="text-muted">ID Unique</small>
                                        </div>
                                    </div>
                                </td>
                                
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="avatar bg-info bg-opacity-10 text-info rounded-circle p-2 me-3">
                                            <i class="bi <%= villeIcon %>"></i>
                                        </div>
                                        <div>
                                            <div class="fw-bold"><%= c.getVille() %></div>
                                            <small class="text-muted"><%= c.getCp() %></small>
                                        </div>
                                    </div>
                                </td>
                                
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="avatar bg-success bg-opacity-10 text-success rounded-circle p-2 me-3">
                                            <i class="bi bi-cash-stack"></i>
                                        </div>
                                        <div>
                                            <div class="fw-bold"><%= String.format("%.0f", c.getRevenu()) %>€</div>
                                            <small class="text-muted">Mensuel</small>
                                        </div>
                                    </div>
                                </td>
                                
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="progress flex-grow-1 me-3" style="height: 8px;">
                                            <%
                                            double scoreValue = score != null ? score : 0;
                                            int scorePercent = (int) ((scoreValue / 1000) * 100);
                                            if (scorePercent > 100) scorePercent = 100;
                                            if (scorePercent < 0) scorePercent = 0;
                                            
                                            String progressClass = "bg-success";
                                            if (scorePercent < 30) progressClass = "bg-danger";
                                            else if (scorePercent < 70) progressClass = "bg-warning";
                                            %>
                                            <div class="progress-bar <%= progressClass %>" 
                                                 style="width: <%= scorePercent %>%">
                                            </div>
                                        </div>
                                        <div class="text-nowrap">
                                            <div class="fw-bold"><%= score != null ? String.format("%.0f", score) : "N/A" %></div>
                                            <small class="text-muted"><%= scorePercent %>%</small>
                                        </div>
                                    </div>
                                </td>
                                
                                <td>
                                    <span class="badge <%= badgeClass %> d-flex align-items-center gap-2 py-2 px-3">
                                        <i class="bi bi-shield<%= risque.equals("Faible") ? "-check" : risque.equals("Moyen") ? "-exclamation" : "-x" %>"></i>
                                        <%= risque %>
                                    </span>
                                </td>
                                
                                <td class="text-end pe-4">
                                    <div class="btn-group" role="group">
                                        <a class="btn btn-sm btn-outline-primary d-flex align-items-center"
                                           href="PretServlet?idClient=<%=c.getIdClient()%>"
                                           data-bs-toggle="tooltip" title="Voir portefeuille">
                                            <i class="bi bi-wallet2"></i>
                                        </a>
                                        
                                        <a href="ClientServlet?action=showEdit&id=<%=c.getIdClient()%>"
                                           class="btn btn-sm btn-outline-warning d-flex align-items-center"
                                           data-bs-toggle="tooltip" title="Modifier">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        
                                        <a href="ClientServlet?action=delete&id=<%=c.getIdClient()%>"
                                           onclick="return confirm('Êtes-vous sûr de vouloir supprimer le client #<%=c.getIdClient()%> ?')"
                                           class="btn btn-sm btn-outline-danger d-flex align-items-center"
                                           data-bs-toggle="tooltip" title="Supprimer">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <%
                                }
                            } else {
                            %>
                            <tr>
                                <td colspan="7" class="text-center py-5">
                                    <div class="empty-state">
                                        <i class="bi bi-people display-1 text-muted mb-3"></i>
                                        <h5 class="text-muted">Aucun client trouvé</h5>
                                        <p class="text-muted mb-4">Commencez par ajouter votre premier client</p>
                                        <a href="ClientServlet?action=showAdd" class="btn btn-primary">
                                            <i class="bi bi-person-plus me-1"></i> Ajouter un client
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <%
                            }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Statistiques -->
        <div class="row mt-4">
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 shadow-sm">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div class="bg-primary bg-opacity-10 rounded-2 p-2 me-3">
                                <i class="bi bi-people text-primary fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Clients totaux</h6>
                                <h3 class="mb-0"><%= clientsWithRisque != null ? clientsWithRisque.size() : 0 %></h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 shadow-sm">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div class="bg-success bg-opacity-10 rounded-2 p-2 me-3">
                                <i class="bi bi-shield-check text-success fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Risques faibles</h6>
                                <h3 class="mb-0" id="lowRiskCount">0</h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 shadow-sm">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div class="bg-warning bg-opacity-10 rounded-2 p-2 me-3">
                                <i class="bi bi-shield-exclamation text-warning fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Risques moyens</h6>
                                <h3 class="mb-0" id="mediumRiskCount">0</h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 shadow-sm">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div class="bg-danger bg-opacity-10 rounded-2 p-2 me-3">
                                <i class="bi bi-shield-x text-danger fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Risques élevés</h6>
                                <h3 class="mb-0" id="highRiskCount">0</h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </div> <!-- Fin du clients-container -->

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Tooltips
            var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
            var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl);
            });
            
            // Lignes cliquables
            document.querySelectorAll('.clickable-row').forEach(row => {
                const href = row.getAttribute('data-href') || row.querySelector('a[href]')?.href;
                if (href) {
                    row.addEventListener('click', function(e) {
                        if (!e.target.closest('a, button, input, .btn-group')) {
                            window.location = href;
                        }
                    });
                }
            });
            
            // Sélection multiple
            const selectAll = document.getElementById('selectAll');
            if (selectAll) {
                selectAll.addEventListener('change', function() {
                    const checkboxes = document.querySelectorAll('tbody .form-check-input');
                    checkboxes.forEach(checkbox => {
                        checkbox.checked = this.checked;
                    });
                });
            }
            
            // Calcul des statistiques de risque
            function calculateRiskStats() {
                let lowRisk = 0;
                let mediumRisk = 0;
                let highRisk = 0;
                
                document.querySelectorAll('.badge').forEach(badge => {
                    const text = badge.textContent.trim();
                    if (text.includes('Faible')) lowRisk++;
                    else if (text.includes('Moyen')) mediumRisk++;
                    else if (text.includes('Élevé')) highRisk++;
                });
                
                document.getElementById('lowRiskCount').textContent = lowRisk;
                document.getElementById('mediumRiskCount').textContent = mediumRisk;
                document.getElementById('highRiskCount').textContent = highRisk;
            }
            
            calculateRiskStats();
            
            // Animation d'entrée
            setTimeout(() => {
                document.querySelector('.fade-in').classList.add('active');
            }, 100);
        });
    </script>
    
    <jsp:include page="layout/footer.jsp"/>
</body>
</html>