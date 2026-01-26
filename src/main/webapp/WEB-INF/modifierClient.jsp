<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.Client" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier Client - LPM Banque</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <!-- VOTRE CSS PERSONNALISÉ -->
  
    
    <style>
        /* IMPORTANT: Ajouter un padding-top pour compenser la navbar fixe */
        .edit-container {
            padding-top: 85px;
            min-height: 100vh;
        }
        
        .form-card {
            max-width: 600px;
            margin: 0 auto;
        }
        
        .client-avatar {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            color: white;
            font-size: 2rem;
        }
        
        .form-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
        }
        
        .input-with-icon {
            padding-left: 3rem;
        }
    </style>
</head>

<body>
    <jsp:include page="layout/navbar.jsp"/>

    <!-- Conteneur principal avec padding pour la navbar fixe -->
    <div class="edit-container">
    <%
        Client c = (Client) request.getAttribute("client");
    %>

    <div class="container mt-4">
        <% if (c == null) { %>
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="card border-0 shadow-sm">
                        <div class="card-body text-center py-5">
                            <i class="bi bi-person-x display-1 text-danger mb-3"></i>
                            <h4 class="mb-3">Client introuvable</h4>
                            <p class="text-muted mb-4">
                                Le client que vous essayez de modifier n'existe pas ou a été supprimé.
                            </p>
                            <a href="ClientServlet" class="btn btn-primary">
                                <i class="bi bi-arrow-left me-1"></i> Retour à la liste
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        <% } else { %>
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <!-- Header -->
                    <div class="page-header mb-4">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h2 class="fw-bold mb-2">
                                    <i class="bi bi-pencil-square text-primary me-2"></i>
                                    Modifier le client
                                </h2>
                                <p class="text-muted mb-0">
                                    Mettez à jour les informations du client #<%= c.getIdClient() %>
                                </p>
                            </div>
                            <a href="ClientServlet" class="btn btn-outline-secondary">
                                <i class="bi bi-x-lg me-1"></i> Annuler
                            </a>
                        </div>
                    </div>

                    <!-- Carte du client -->
                    <div class="card border-0 shadow-sm mb-4">
                        <div class="card-body">
                            <div class="row align-items-center">
                                <div class="col-md-3 text-center">
                                    <div class="client-avatar">
                                        <i class="bi bi-person-fill"></i>
                                    </div>
                                    <div class="mt-2">
                                        <span class="badge bg-primary">ID: <%= c.getIdClient() %></span>
                                    </div>
                                </div>
                                <div class="col-md-9">
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <small class="text-muted d-block">Ville actuelle</small>
                                            <h6 class="mb-0"><%= c.getVille() %></h6>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <small class="text-muted d-block">Code postal actuel</small>
                                            <h6 class="mb-0"><%= c.getCp() %></h6>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <small class="text-muted d-block">Revenu actuel</small>
                                            <h6 class="mb-0"><%= String.format("%.0f", c.getRevenu()) %>€/mois</h6>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <small class="text-muted d-block">Statut</small>
                                            <span class="badge bg-success">Actif</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Formulaire de modification -->
                    <div class="card border-0 shadow-sm form-card">
                        <div class="card-header bg-transparent border-0">
                            <h5 class="mb-0">
                                <i class="bi bi-gear text-primary me-2"></i>
                                Informations à modifier
                            </h5>
                        </div>
                        <div class="card-body">
                            <form method="post" action="ClientServlet" id="editClientForm">
                                <input type="hidden" name="action" value="update">
                                <input type="hidden" name="id" value="<%= c.getIdClient() %>">
                                
                                <!-- Ville -->
                                <div class="mb-4">
                                    <label class="form-label fw-bold mb-3">
                                        <i class="bi bi-geo-alt text-primary me-2"></i>
                                        Ville
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light border-end-0">
                                            <i class="bi bi-building"></i>
                                        </span>
                                        <input type="text" name="ville" class="form-control" 
                                               value="<%= c.getVille() %>" required
                                               placeholder="Entrez la ville">
                                    </div>
                                    <div class="form-text">
                                        Ville de résidence principale du client
                                    </div>
                                </div>
                                
                                <!-- Code postal -->
                                <div class="mb-4">
                                    <label class="form-label fw-bold mb-3">
                                        <i class="bi bi-mailbox text-primary me-2"></i>
                                        Code postal
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light border-end-0">
                                            <i class="bi bi-postcard"></i>
                                        </span>
                                        <input type="text" name="cp" class="form-control" 
                                               value="<%= c.getCp() %>" required
                                               placeholder="Code postal">
                                    </div>
                                </div>
                                
                                <!-- Revenu -->
                                <div class="mb-4">
                                    <label class="form-label fw-bold mb-3">
                                        <i class="bi bi-cash-stack text-primary me-2"></i>
                                        Revenu mensuel
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light border-end-0">
                                            <i class="bi bi-currency-euro"></i>
                                        </span>
                                        <input type="number" step="0.01" name="revenu" class="form-control" 
                                               value="<%= c.getRevenu() %>" required
                                               placeholder="Revenu mensuel">
                                        <span class="input-group-text bg-light border-start-0">€/mois</span>
                                    </div>
                                    <div class="form-text">
                                        Revenu mensuel net après impôts
                                    </div>
                                </div>
                                
                                <!-- Boutons d'action -->
                                <div class="d-flex justify-content-between pt-3 border-top">
                                    <a href="ClientServlet" class="btn btn-outline-secondary">
                                        <i class="bi bi-arrow-left me-1"></i> Retour
                                    </a>
                                    <div class="d-flex gap-2">
                                        <button type="button" class="btn btn-outline-danger" 
                                                onclick="confirmDelete(<%= c.getIdClient() %>)">
                                            <i class="bi bi-trash me-1"></i> Supprimer
                                        </button>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="bi bi-check-circle me-1"></i> Enregistrer
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                    
                    <!-- Section de prédiction -->
                    <div class="card border-0 shadow-sm mt-4">
                        <div class="card-header bg-transparent border-0">
                            <h6 class="mb-0">
                                <i class="bi bi-graph-up text-warning me-2"></i>
                                Impact sur le score de risque
                            </h6>
                        </div>
                        <div class="card-body">
                            <div class="alert alert-warning border-0">
                                <div class="d-flex">
                                    <i class="bi bi-exclamation-triangle-fill fs-4 me-3"></i>
                                    <div>
                                        <h6 class="alert-heading">Modification en cours</h6>
                                        <p class="mb-0">
                                            La modification des informations du client affectera son score de risque. 
                                            Le nouveau score sera calculé automatiquement après enregistrement.
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>
    </div>
    </div> <!-- Fin du edit-container -->

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function confirmDelete(clientId) {
            if (confirm('Êtes-vous sûr de vouloir supprimer ce client ? Cette action est irréversible.')) {
                window.location.href = 'ClientServlet?action=delete&id=' + clientId;
            }
        }
        
        // Validation du formulaire
        document.getElementById('editClientForm').addEventListener('submit', function(e) {
            const revenu = this.querySelector('input[name="revenu"]');
            if (revenu.value <= 0) {
                e.preventDefault();
                alert('Le revenu doit être supérieur à 0');
                revenu.focus();
            }
        });
        
        // Animation d'entrée
        document.addEventListener('DOMContentLoaded', function() {
            const formCard = document.querySelector('.form-card');
            if (formCard) {
                formCard.classList.add('fade-in');
            }
        });
    </script>
    
    <jsp:include page="layout/footer.jsp"/>
</body>
</html>