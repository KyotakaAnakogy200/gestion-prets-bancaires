<%@ page import="java.util.*, model.Client, model.Pret" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails Client - LPM Banque</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <!-- VOTRE CSS PERSONNALISÉ -->
   
    
    <style>
        /* IMPORTANT: Ajouter un padding-top pour compenser la navbar fixe */
        .details-container {
            padding-top: 85px;
            min-height: 100vh;
        }
        
        .client-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 12px;
        }
        
        .info-card {
            transition: all 0.3s ease;
        }
        
        .info-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }
        
        .score-meter {
            position: relative;
            width: 120px;
            height: 120px;
            margin: 0 auto;
        }
        
        .score-value {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            font-size: 2rem;
            font-weight: bold;
        }
        
        .timeline-item {
            position: relative;
            padding-left: 2rem;
            padding-bottom: 1.5rem;
        }
        
        .timeline-item::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0.5rem;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: #0052cc;
            border: 2px solid white;
            box-shadow: 0 0 0 3px rgba(0, 82, 204, 0.2);
        }
        
        .timeline-item::after {
            content: '';
            position: absolute;
            left: 5px;
            top: 1.5rem;
            bottom: 0;
            width: 2px;
            background: #dee2e6;
        }
        
        .timeline-item:last-child::after {
            display: none;
        }
    </style>
</head>

<body>
    <jsp:include page="layout/navbar.jsp"/>

    <!-- Conteneur principal avec padding pour la navbar fixe -->
    <div class="details-container">
    <%
        Client client = (Client) request.getAttribute("client");
        Double score = (Double) request.getAttribute("score");
        String risque = (String) request.getAttribute("risque");
        String badgeClass = (String) request.getAttribute("badgeClass");
        List<Pret> prets = (List<Pret>) request.getAttribute("prets");
        
        // Calcul des statistiques
        double totalMensuel = 0;
        int nbPrets = prets != null ? prets.size() : 0;
        double engagementTotal = 0;
        
        if (prets != null && !prets.isEmpty()) {
            for (Pret p : prets) {
                totalMensuel += p.getMensualite();
                engagementTotal += p.getMensualite() * p.getDuree();
            }
        }
    %>

    <div class="container mt-4">
        <% if (client == null) { %>
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="card border-0 shadow-sm">
                        <div class="card-body text-center py-5">
                            <i class="bi bi-person-x display-1 text-danger mb-3"></i>
                            <h4 class="mb-3">Client introuvable</h4>
                            <p class="text-muted mb-4">
                                Le client que vous cherchez n'existe pas ou a été supprimé.
                            </p>
                            <a href="ClientServlet" class="btn btn-primary">
                                <i class="bi bi-arrow-left me-1"></i> Retour à la liste
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        <% } else { %>
            <!-- Header -->
            <div class="client-header p-4 mb-4 shadow-sm">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <div class="d-flex align-items-center">
                            <div class="bg-white bg-opacity-20 rounded-3 p-3 me-3">
                                <i class="bi bi-person-fill display-5"></i>
                            </div>
                            <div>
                                <h2 class="fw-bold mb-1">Client #<%= client.getIdClient() %></h2>
                                <p class="mb-0 opacity-90">
                                    <i class="bi bi-building me-1"></i> <%= client.getVille() %> 
                                    <span class="ms-3">
                                        <i class="bi bi-cash-coin me-1"></i> <%= String.format("%.0f", client.getRevenu()) %>€/mois
                                    </span>
                                </p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 text-md-end">
                        <a href="PretServlet?idClient=<%= client.getIdClient() %>" 
                           class="btn btn-light me-2">
                            <i class="bi bi-wallet2 me-1"></i> Portefeuille
                        </a>
                        <a href="ClientServlet" class="btn btn-outline-light">
                            <i class="bi bi-arrow-left me-1"></i> Retour
                        </a>
                    </div>
                </div>
            </div>

            <!-- Cartes d'informations -->
            <div class="row g-4 mb-4">
                <!-- Informations personnelles -->
                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm info-card">
                        <div class="card-header bg-transparent border-0">
                            <h5 class="mb-0">
                                <i class="bi bi-person-badge text-primary me-2"></i>
                                Informations personnelles
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="list-group list-group-flush">
                                <div class="list-group-item border-0 px-0">
                                    <div class="d-flex justify-content-between">
                                        <span class="text-muted">ID Client</span>
                                        <span class="fw-bold">#<%= client.getIdClient() %></span>
                                    </div>
                                </div>
                                <div class="list-group-item border-0 px-0">
                                    <div class="d-flex justify-content-between">
                                        <span class="text-muted">Ville</span>
                                        <span class="fw-bold"><%= client.getVille() %></span>
                                    </div>
                                </div>
                                <div class="list-group-item border-0 px-0">
                                    <div class="d-flex justify-content-between">
                                        <span class="text-muted">Code postal</span>
                                        <span class="fw-bold"><%= client.getCp() %></span>
                                    </div>
                                </div>
                                <div class="list-group-item border-0 px-0">
                                    <div class="d-flex justify-content-between">
                                        <span class="text-muted">Revenu mensuel</span>
                                        <span class="fw-bold"><%= String.format("%.0f", client.getRevenu()) %>€</span>
                                    </div>
                                </div>
                                <div class="list-group-item border-0 px-0">
                                    <div class="d-flex justify-content-between">
                                        <span class="text-muted">Statut</span>
                                        <span class="badge bg-success">Actif</span>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="mt-4">
                                <a href="ClientServlet?action=showEdit&id=<%= client.getIdClient() %>" 
                                   class="btn btn-outline-primary w-100">
                                    <i class="bi bi-pencil me-1"></i> Modifier
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Score de risque -->
                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm info-card">
                        <div class="card-header bg-transparent border-0">
                            <h5 class="mb-0">
                                <i class="bi bi-graph-up text-primary me-2"></i>
                                Analyse de risque
                            </h5>
                        </div>
                        <div class="card-body text-center">
                            <div class="score-meter mb-3">
                                <svg width="120" height="120" viewBox="0 0 120 120">
                                    <circle cx="60" cy="60" r="54" fill="none" 
                                            stroke="#e9ecef" stroke-width="12"/>
                                    <%
                                        double scorePercent = score != null ? (score / 4.0) * 100 : 0;
                                        if (scorePercent > 100) scorePercent = 100;
                                        
                                        String strokeColor = "#10b981"; // Vert pour faible risque
                                        if (score != null && score > 2.3) strokeColor = "#ff5630"; // Rouge pour élevé
                                        else if (score != null && score > 1.5) strokeColor = "#ffab00"; // Orange pour moyen
                                    %>
                                    <circle cx="60" cy="60" r="54" fill="none" 
                                            stroke="<%= strokeColor %>" stroke-width="12"
                                            stroke-dasharray="<%= 2 * Math.PI * 54 %>"
                                            stroke-dashoffset="<%= (2 * Math.PI * 54) * (1 - scorePercent/100) %>"
                                            stroke-linecap="round" transform="rotate(-90 60 60)"/>
                                </svg>
                                <div class="score-value <%= score != null && score > 2.3 ? "text-danger" : score != null && score > 1.5 ? "text-warning" : "text-success" %>">
                                    <%= score != null ? String.format("%.1f", score) : "N/A" %>
                                </div>
                            </div>
                            
                            <h5 class="mb-3">
                                <span class="badge <%= badgeClass %> px-3 py-2">
                                    <i class="bi bi-shield<%= risque != null && risque.equals("Faible") ? "-check" : risque != null && risque.equals("Moyen") ? "-exclamation" : "-x" %> me-1"></i>
                                    <%= risque != null ? risque : "N/A" %>
                                </span>
                            </h5>
                            
                            <% if (score != null) { %>
                                <div class="mt-3">
                                    <% if (score <= 1.5) { %>
                                        <div class="alert alert-success border-0 small">
                                            <i class="bi bi-check-circle me-1"></i>
                                            Situation financière saine. Éligible à tous les prêts.
                                        </div>
                                    <% } else if (score <= 2.3) { %>
                                        <div class="alert alert-warning border-0 small">
                                            <i class="bi bi-exclamation-triangle me-1"></i>
                                            Situation à surveiller. Prêts avec conditions.
                                        </div>
                                    <% } else { %>
                                        <div class="alert alert-danger border-0 small">
                                            <i class="bi bi-x-circle me-1"></i>
                                            Situation à risque. Prêts limités et surveillés.
                                        </div>
                                    <% } %>
                                </div>
                            <% } %>
                        </div>
                    </div>
                </div>
                
                <!-- Synthèse financière -->
                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm info-card">
                        <div class="card-header bg-transparent border-0">
                            <h5 class="mb-0">
                                <i class="bi bi-cash-stack text-primary me-2"></i>
                                Synthèse financière
                            </h5>
                        </div>
                        <div class="card-body">
                            <div class="list-group list-group-flush">
                                <div class="list-group-item border-0 px-0">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <span class="text-muted">Prêts actifs</span>
                                        <span class="fw-bold"><%= nbPrets %></span>
                                    </div>
                                </div>
                                <div class="list-group-item border-0 px-0">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <span class="text-muted">Mensualité totale</span>
                                        <span class="fw-bold"><%= String.format("%.0f", totalMensuel) %>€</span>
                                    </div>
                                </div>
                                <div class="list-group-item border-0 px-0">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <span class="text-muted">Engagement total</span>
                                        <span class="fw-bold"><%= String.format("%.0f", engagementTotal) %>€</span>
                                    </div>
                                </div>
                                <div class="list-group-item border-0 px-0">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <span class="text-muted">Ratio mensualité/revenu</span>
                                        <span class="fw-bold <%= client.getRevenu() > 0 && (totalMensuel / client.getRevenu()) > 0.4 ? "text-danger" : "text-success" %>">
                                            <%= client.getRevenu() > 0 ? String.format("%.1f", (totalMensuel / client.getRevenu()) * 100) : "0" %>%
                                        </span>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="mt-4">
                                <a href="PretServlet?action=showForm&idClient=<%= client.getIdClient() %>" 
                                   class="btn btn-primary w-100">
                                    <i class="bi bi-plus-circle me-1"></i> Nouveau prêt
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Détails des prêts -->
            <div class="card border-0 shadow-sm mb-4">
                <div class="card-header bg-transparent border-0">
                    <div class="d-flex justify-content-between align-items-center">
                        <h5 class="mb-0">
                            <i class="bi bi-wallet2 text-primary me-2"></i>
                            Prêts du client
                        </h5>
                        <span class="badge bg-primary">
                            <%= nbPrets %> prêt<%= nbPrets > 1 ? "s" : "" %>
                        </span>
                    </div>
                </div>
                
                <div class="card-body">
                    <% if (prets == null || prets.isEmpty()) { %>
                        <div class="text-center py-5">
                            <i class="bi bi-wallet2 display-1 text-muted mb-3"></i>
                            <h5 class="text-muted mb-3">Aucun prêt enregistré</h5>
                            <p class="text-muted mb-4">
                                Ce client n'a pas encore de prêts. Vous pouvez en ajouter un maintenant.
                            </p>
                            <a href="PretServlet?action=showForm&idClient=<%= client.getIdClient() %>" 
                               class="btn btn-primary">
                                <i class="bi bi-plus-circle me-1"></i> Ajouter un prêt
                            </a>
                        </div>
                    <% } else { %>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle">
                                <thead class="table-light">
                                    <tr>
                                        <th>Type</th>
                                        <th>Taux</th>
                                        <th>Durée</th>
                                        <th>Mensualité</th>
                                        <th>Total</th>
                                        <th class="text-end">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (Pret pret : prets) { 
                                        double totalPret = pret.getMensualite() * pret.getDuree();
                                        double ratio = (pret.getMensualite() / client.getRevenu()) * 100;
                                    %>
                                    <tr>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <div class="bg-primary bg-opacity-10 rounded-2 p-2 me-3">
                                                    <i class="bi <%= pret.getType().toLowerCase().contains("immobilier") ? "bi-house" : "bi-car-front" %> text-primary"></i>
                                                </div>
                                                <div>
                                                    <div class="fw-bold"><%= pret.getType() %></div>
                                                    <small class="text-muted">ID: <%= pret.getIdPret() %></small>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="fw-bold"><%= String.format("%.2f", pret.getTaux()) %>%</span>
                                        </td>
                                        <td>
                                            <span class="fw-bold"><%= pret.getDuree() %> mois</span>
                                        </td>
                                        <td>
                                            <div>
                                                <span class="fw-bold"><%= String.format("%.0f", pret.getMensualite()) %>€</span>
                                                <div class="small text-muted">
                                                    <%= String.format("%.1f", ratio) %>% du revenu
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="fw-bold"><%= String.format("%.0f", totalPret) %>€</span>
                                        </td>
                                        <td class="text-end">
                                            <div class="btn-group btn-group-sm">
                                                <a href="#" class="btn btn-outline-primary">
                                                    <i class="bi bi-eye"></i>
                                                </a>
                                                <a href="#" class="btn btn-outline-warning">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                    <% } %>
                                </tbody>
                                <tfoot>
                                    <tr class="table-light">
                                        <td colspan="3" class="fw-bold">Totaux</td>
                                        <td class="fw-bold"><%= String.format("%.0f", totalMensuel) %>€</td>
                                        <td class="fw-bold"><%= String.format("%.0f", engagementTotal) %>€</td>
                                        <td></td>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>
                    <% } %>
                </div>
            </div>

            <!-- Timeline d'activité -->
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-transparent border-0">
                    <h5 class="mb-0">
                        <i class="bi bi-clock-history text-primary me-2"></i>
                        Activité récente
                    </h5>
                </div>
                <div class="card-body">
                    <div class="timeline">
                        <div class="timeline-item">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h6 class="fw-bold mb-1">Client créé</h6>
                                    <p class="text-muted mb-0">Date de création du profil</p>
                                </div>
                                <small class="text-muted">Il y a 3 mois</small>
                            </div>
                        </div>
                        
                        <% if (nbPrets > 0) { %>
                        <div class="timeline-item">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h6 class="fw-bold mb-1">Premier prêt accordé</h6>
                                    <p class="text-muted mb-0">Type: <%= prets.get(0).getType() %></p>
                                </div>
                                <small class="text-muted">Il y a 2 mois</small>
                            </div>
                        </div>
                        <% } %>
                        
                        <div class="timeline-item">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h6 class="fw-bold mb-1">Dernière mise à jour</h6>
                                    <p class="text-muted mb-0">Informations mises à jour</p>
                                </div>
                                <small class="text-muted">Aujourd'hui</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Actions -->
            <div class="d-flex justify-content-between mt-4">
                <div>
                    <a href="ClientServlet" class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left me-1"></i> Retour à la liste
                    </a>
                </div>
                <div class="d-flex gap-2">
                    <a href="ExportPdfServlet?idClient=<%= client.getIdClient() %>" 
                       class="btn btn-outline-primary">
                        <i class="bi bi-file-earmark-pdf me-1"></i> Exporter PDF
                    </a>
                    <a href="PretServlet?idClient=<%= client.getIdClient() %>" 
                       class="btn btn-primary">
                        <i class="bi bi-wallet2 me-1"></i> Voir portefeuille complet
                    </a>
                </div>
            </div>
        <% } %>
    </div>
    </div> <!-- Fin du details-container -->

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Animation des cartes
            document.querySelectorAll('.info-card').forEach((card, index) => {
                card.style.animationDelay = (index * 0.1) + 's';
                card.classList.add('fade-in');
            });
        });
    </script>
    
    <jsp:include page="layout/footer.jsp"/>
</body>
</html>