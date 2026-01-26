<%@ page import="java.util.*, model.Pret, model.Client" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tous les prêts - LPM Banque</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <!-- VOTRE CSS PERSONNALISÉ -->
   
    
    <style>
        /* IMPORTANT: Ajouter un padding-top pour compenser la navbar fixe */
        .all-prets-container {
            padding-top: 85px;
            min-height: 100vh;
        }
        
        .pret-card {
            transition: all 0.3s ease;
            border-left: 4px solid;
        }
        
        .pret-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        }
        
        .stat-badge {
            font-size: 0.75rem;
            padding: 0.25rem 0.75rem;
        }
        
        .type-badge {
            font-size: 0.7rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .progress-thin {
            height: 6px;
            border-radius: 3px;
        }
    </style>
</head>

<body>
    <jsp:include page="layout/navbar.jsp"/>

    <!-- Conteneur principal avec padding pour la navbar fixe -->
    <div class="all-prets-container">
    <%
        List<Map<String, Object>> pretsDetails = (List<Map<String, Object>>) request.getAttribute("pretsDetails");
        boolean isAdmin = request.getAttribute("isAdmin") != null ? (Boolean) request.getAttribute("isAdmin") : false;
    %>

    <div class="container mt-4">
        <!-- Header -->
        <div class="page-header mb-5">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h2 class="fw-bold mb-2">
                        <i class="bi bi-wallet2 text-primary me-2"></i>
                        Tous les prêts
                    </h2>
                    <p class="text-muted mb-0">
                        Vue complète de l'ensemble des prêts accordés
                    </p>
                </div>
                <div class="d-flex gap-2">
                    <a href="DashboardServlet" class="btn btn-outline-secondary">
                        <i class="bi bi-speedometer2 me-1"></i> Dashboard
                    </a>
                    <a href="ClientServlet" class="btn btn-primary">
                        <i class="bi bi-people me-1"></i> Voir clients
                    </a>
                </div>
            </div>
        </div>

        <!-- Statistiques rapides -->
        <div class="row mb-4">
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-primary bg-opacity-10">
                    <div class="card-body py-3">
                        <div class="d-flex align-items-center">
                            <div class="bg-primary bg-opacity-25 rounded-2 p-2 me-3">
                                <i class="bi bi-wallet2 text-primary fs-4"></i>
                            </div>
                            <div>
                                <h4 class="mb-0"><%= pretsDetails != null ? pretsDetails.size() : 0 %></h4>
                                <small class="text-muted">Total prêts</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-success bg-opacity-10">
                    <div class="card-body py-3">
                        <div class="d-flex align-items-center">
                            <div class="bg-success bg-opacity-25 rounded-2 p-2 me-3">
                                <i class="bi bi-check-circle text-success fs-4"></i>
                            </div>
                            <div>
                                <h4 class="mb-0">
                                    <% 
                                        int faibles = 0;
                                        if (pretsDetails != null) {
                                            for (Map<String, Object> detail : pretsDetails) {
                                                if ("Faible".equals(detail.get("risque"))) faibles++;
                                            }
                                        }
                                    %>
                                    <%= faibles %>
                                </h4>
                                <small class="text-muted">Risques faibles</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-warning bg-opacity-10">
                    <div class="card-body py-3">
                        <div class="d-flex align-items-center">
                            <div class="bg-warning bg-opacity-25 rounded-2 p-2 me-3">
                                <i class="bi bi-exclamation-triangle text-warning fs-4"></i>
                            </div>
                            <div>
                                <h4 class="mb-0">
                                    <% 
                                        int eleves = 0;
                                        if (pretsDetails != null) {
                                            for (Map<String, Object> detail : pretsDetails) {
                                                if ("Élevé".equals(detail.get("risque"))) eleves++;
                                            }
                                        }
                                    %>
                                    <%= eleves %>
                                </h4>
                                <small class="text-muted">Risques élevés</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-3 col-md-6 mb-3">
                <div class="card border-0 bg-info bg-opacity-10">
                    <div class="card-body py-3">
                        <div class="d-flex align-items-center">
                            <div class="bg-info bg-opacity-25 rounded-2 p-2 me-3">
                                <i class="bi bi-currency-euro text-info fs-4"></i>
                            </div>
                            <div>
                                <h4 class="mb-0">
                                    <% 
                                        double totalMensuel = 0;
                                        if (pretsDetails != null) {
                                            for (Map<String, Object> detail : pretsDetails) {
                                                Pret p = (Pret) detail.get("pret");
                                                totalMensuel += p.getMensualite();
                                            }
                                        }
                                    %>
                                    <%= String.format("%.0f", totalMensuel) %>€
                                </h4>
                                <small class="text-muted">Total mensuel</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Tableau des prêts -->
        <div class="card shadow-sm border-0">
            <div class="card-header bg-transparent border-0">
                <div class="d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">
                        <i class="bi bi-list-check text-primary me-2"></i>
                        Liste des prêts
                    </h5>
                    <div class="d-flex gap-2">
                        <div class="input-group input-group-sm" style="width: 250px;">
                            <span class="input-group-text bg-transparent">
                                <i class="bi bi-search"></i>
                            </span>
                            <input type="text" class="form-control" placeholder="Rechercher...">
                        </div>
                        <div class="dropdown">
                            <button class="btn btn-outline-secondary btn-sm dropdown-toggle" 
                                    type="button" data-bs-toggle="dropdown">
                                <i class="bi bi-filter me-1"></i> Filtrer
                            </button>
                            <ul class="dropdown-menu">
                                <li><a class="dropdown-item" href="#">Tous</a></li>
                                <li><a class="dropdown-item" href="#">Risque faible</a></li>
                                <li><a class="dropdown-item" href="#">Risque moyen</a></li>
                                <li><a class="dropdown-item" href="#">Risque élevé</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="card-body p-0">
                <% if (pretsDetails == null || pretsDetails.isEmpty()) { %>
                    <div class="text-center py-5">
                        <i class="bi bi-wallet2 display-1 text-muted mb-3"></i>
                        <h5 class="text-muted">Aucun prêt trouvé</h5>
                        <p class="text-muted mb-4">Commencez par ajouter des prêts à vos clients</p>
                        <a href="ClientServlet" class="btn btn-primary">
                            <i class="bi bi-people me-1"></i> Voir les clients
                        </a>
                    </div>
                <% } else { %>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th class="ps-4">
                                        <div class="form-check">
                                            <input class="form-check-input" type="checkbox">
                                        </div>
                                    </th>
                                    <th>Prêt</th>
                                    <th>Client</th>
                                    <th>Détails</th>
                                    <th>Ratio</th>
                                    <th>Risque</th>
                                    <th class="text-end pe-4">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Map<String, Object> detail : pretsDetails) { 
                                    Pret pret = (Pret) detail.get("pret");
                                    Client client = (Client) detail.get("client");
                                    String risque = (String) detail.get("risque");
                                    String badgeClass = "bg-secondary";
                                    
                                    if ("Faible".equals(risque)) badgeClass = "bg-success";
                                    else if ("Moyen".equals(risque)) badgeClass = "bg-warning";
                                    else if ("Élevé".equals(risque)) badgeClass = "bg-danger";
                                    
                                    double ratioMensualite = 0;
                                    if (client.getRevenu() > 0) {
                                        ratioMensualite = (pret.getMensualite() / client.getRevenu()) * 100;
                                    }
                                    
                                    // Type badge
                                    String typeBadgeClass = "bg-primary";
                                    if (pret.getType().toLowerCase().contains("immobilier")) typeBadgeClass = "bg-purple";
                                    else if (pret.getType().toLowerCase().contains("automobile")) typeBadgeClass = "bg-info";
                                %>
                                <tr class="border-bottom pret-card">
                                    <td class="ps-4">
                                        <div class="form-check">
                                            <input class="form-check-input" type="checkbox">
                                        </div>
                                    </td>
                                    
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="avatar bg-primary bg-opacity-10 text-primary rounded-circle p-2 me-3">
                                                <i class="bi bi-wallet2"></i>
                                            </div>
                                            <div>
                                                <div class="fw-bold">Prêt #<%= pret.getIdPret() %></div>
                                                <div>
                                                    <span class="badge <%= typeBadgeClass %> type-badge">
                                                        <%= pret.getType() %>
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                    </td>
                                    
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="avatar bg-info bg-opacity-10 text-info rounded-circle p-2 me-3">
                                                <i class="bi bi-person"></i>
                                            </div>
                                            <div>
                                                <div class="fw-bold">Client #<%= client.getIdClient() %></div>
                                                <small class="text-muted">
                                                    <i class="bi bi-geo-alt"></i> <%= client.getVille() %>
                                                </small>
                                            </div>
                                        </div>
                                    </td>
                                    
                                    <td>
                                        <div class="row g-1">
                                            <div class="col-12">
                                                <small class="text-muted">Taux</small>
                                                <div class="fw-bold"><%= String.format("%.2f", pret.getTaux()) %>%</div>
                                            </div>
                                            <div class="col-6">
                                                <small class="text-muted">Durée</small>
                                                <div class="fw-bold"><%= pret.getDuree() %> mois</div>
                                            </div>
                                            <div class="col-6">
                                                <small class="text-muted">Mensualité</small>
                                                <div class="fw-bold"><%= String.format("%.0f", pret.getMensualite()) %>€</div>
                                            </div>
                                        </div>
                                    </td>
                                    
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="progress flex-grow-1 me-3 progress-thin">
                                                <%
                                                    String progressClass = "bg-success";
                                                    if (ratioMensualite > 40) progressClass = "bg-danger";
                                                    else if (ratioMensualite > 30) progressClass = "bg-warning";
                                                %>
                                                <div class="progress-bar <%= progressClass %>" 
                                                     style="width: <%= ratioMensualite > 100 ? 100 : ratioMensualite %>%">
                                                </div>
                                            </div>
                                            <div class="text-nowrap">
                                                <div class="fw-bold"><%= String.format("%.1f", ratioMensualite) %>%</div>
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
                                            <a href="PretServlet?idClient=<%= client.getIdClient() %>" 
                                               class="btn btn-sm btn-outline-primary d-flex align-items-center"
                                               data-bs-toggle="tooltip" title="Portefeuille client">
                                                <i class="bi bi-wallet2"></i>
                                            </a>
                                            <a href="ClientServlet?action=showDetails&id=<%= client.getIdClient() %>" 
                                               class="btn btn-sm btn-outline-info d-flex align-items-center"
                                               data-bs-toggle="tooltip" title="Voir client">
                                                <i class="bi bi-person"></i>
                                            </a>
                                            <% if (isAdmin) { %>
                                            <a href="#" 
                                               class="btn btn-sm btn-outline-warning d-flex align-items-center"
                                               data-bs-toggle="tooltip" title="Modifier">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <% } %>
                                        </div>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                    
                    <!-- Pagination -->
                    <div class="card-footer bg-transparent border-0">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <span class="text-muted">
                                    Affichage de <strong><%= pretsDetails.size() %></strong> prêts
                                </span>
                            </div>
                            <nav>
                                <ul class="pagination pagination-sm mb-0">
                                    <li class="page-item disabled">
                                        <a class="page-link" href="#">
                                            <i class="bi bi-chevron-left"></i>
                                        </a>
                                    </li>
                                    <li class="page-item active"><a class="page-link" href="#">1</a></li>
                                    <li class="page-item"><a class="page-link" href="#">2</a></li>
                                    <li class="page-item"><a class="page-link" href="#">3</a></li>
                                    <li class="page-item">
                                        <a class="page-link" href="#">
                                            <i class="bi bi-chevron-right"></i>
                                        </a>
                                    </li>
                                </ul>
                            </nav>
                        </div>
                    </div>
                <% } %>
            </div>
        </div>
        
        <!-- Boutons d'action -->
        <div class="d-flex justify-content-between mt-4">
            <div>
                <a href="DashboardServlet" class="btn btn-outline-secondary">
                    <i class="bi bi-arrow-left me-1"></i> Retour au dashboard
                </a>
            </div>
            <div class="d-flex gap-2">
                <a href="#" class="btn btn-outline-primary">
                    <i class="bi bi-download me-1"></i> Exporter
                </a>
                <a href="#" class="btn btn-primary">
                    <i class="bi bi-plus-circle me-1"></i> Nouveau prêt
                </a>
            </div>
        </div>
    </div>
    </div> <!-- Fin du all-prets-container -->

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Tooltips
            var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
            var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl);
            });
            
            // Animation d'entrée des lignes
            document.querySelectorAll('tbody tr').forEach((row, index) => {
                row.style.animationDelay = (index * 0.05) + 's';
                row.classList.add('fade-in');
            });
        });
    </script>
    
    <jsp:include page="layout/footer.jsp"/>
</body>
</html>