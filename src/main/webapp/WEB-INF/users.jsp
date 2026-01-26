<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, model.Utilisateur" %>

<!DOCTYPE html>
<html>
<head>
    <title>Gestion des agents - LPM Banque</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <!-- VOTRE CSS PERSONNALISÉ -->
    
    
    <style>
        /* IMPORTANT: Ajouter un padding-top pour compenser la navbar fixe */
        .users-container {
            padding-top: 85px;
            min-height: 100vh;
        }
        
        .agent-card {
            transition: all 0.3s ease;
        }
        
        .agent-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>

<body>
    <jsp:include page="layout/navbar.jsp"/>

    <!-- Conteneur principal avec padding pour la navbar fixe -->
    <div class="users-container">
    <div class="container mt-4">
        <!-- Header -->
        <div class="page-header mb-4">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h2 class="fw-bold mb-2">
                        <i class="bi bi-people-fill text-primary me-2"></i>
                        Gestion des agents
                    </h2>
                    <p class="text-muted mb-0">
                        Gérez les utilisateurs du système LPM Banque
                    </p>
                </div>
                <a href="DashboardServlet" class="btn btn-outline-secondary">
                    <i class="bi bi-arrow-left me-1"></i> Retour dashboard
                </a>
            </div>
        </div>

        <%
            Utilisateur edit = (Utilisateur) request.getAttribute("agent");
            boolean editMode = (edit != null);
        %>

        <!-- FORMULAIRE -->
        <div class="card border-0 shadow-sm mb-4">
            <div class="card-header bg-transparent border-0">
                <h5 class="mb-0">
                    <i class="bi bi-person-plus text-primary me-2"></i>
                    <%= editMode ? "Modifier l'agent" : "Ajouter un agent" %>
                </h5>
            </div>
            <div class="card-body">
                <form method="post" action="UserServlet" class="row g-3">
                    <input type="hidden" name="action" value="<%= editMode ? "update" : "add" %>">
                    <% if (editMode) { %>
                    <input type="hidden" name="id" value="<%= edit.getIdUser() %>">
                    <% } %>

                    <div class="col-md-4">
                        <label class="form-label fw-semibold">
                            <i class="bi bi-person text-primary me-2"></i>
                            Login
                        </label>
                        <div class="input-group">
                            <span class="input-group-text bg-light border-end-0">
                                <i class="bi bi-person-badge"></i>
                            </span>
                            <input class="form-control" name="login"
                                   value="<%= editMode ? edit.getLogin() : "" %>"
                                   placeholder="Nom d'utilisateur" required>
                        </div>
                    </div>

                    <% if (!editMode) { %>
                    <div class="col-md-4">
                        <label class="form-label fw-semibold">
                            <i class="bi bi-key text-primary me-2"></i>
                            Mot de passe
                        </label>
                        <div class="input-group">
                            <span class="input-group-text bg-light border-end-0">
                                <i class="bi bi-shield-lock"></i>
                            </span>
                            <input type="password" class="form-control"
                                   name="password" placeholder="Mot de passe" required>
                        </div>
                    </div>
                    <% } %>

                    <div class="col-md-4">
                        <label class="form-label fw-semibold">
                            <i class="bi bi-geo-alt text-primary me-2"></i>
                            Ville
                        </label>
                        <div class="input-group">
                            <span class="input-group-text bg-light border-end-0">
                                <i class="bi bi-building"></i>
                            </span>
                            <input class="form-control" name="ville"
                                   value="<%= editMode ? edit.getVille() : "" %>"
                                   placeholder="Ville d'affectation" required>
                        </div>
                    </div>

                    <div class="col-12 text-end">
                        <button class="btn btn-success">
                            <i class="bi bi-check-circle me-1"></i>
                            <%= editMode ? "Modifier" : "Ajouter" %>
                        </button>
                        <a href="UserServlet" class="btn btn-outline-secondary">
                            <i class="bi bi-x-circle me-1"></i> Annuler
                        </a>
                    </div>
                </form>
            </div>
        </div>

        <!-- TABLE -->
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-transparent border-0">
                <div class="d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">
                        <i class="bi bi-list text-primary me-2"></i>
                        Liste des agents
                    </h5>
                    <span class="badge bg-primary">
                        <%
                            List<Utilisateur> agents = (List<Utilisateur>) request.getAttribute("agents");
                            int agentCount = agents != null ? agents.size() : 0;
                        %>
                        <%= agentCount %> agent<%= agentCount > 1 ? "s" : "" %>
                    </span>
                </div>
            </div>
            
            <div class="card-body p-0">
                <% if (agents == null || agents.isEmpty()) { %>
                    <div class="text-center py-5">
                        <i class="bi bi-people display-1 text-muted mb-3"></i>
                        <h5 class="text-muted">Aucun agent trouvé</h5>
                        <p class="text-muted mb-4">Commencez par ajouter votre premier agent</p>
                    </div>
                <% } else { %>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th class="ps-4">ID</th>
                                    <th>Login</th>
                                    <th>Ville</th>
                                    <th>Rôle</th>
                                    <th class="text-end pe-4">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Utilisateur a : agents) { %>
                                <tr class="agent-card">
                                    <td class="ps-4">
                                        <span class="fw-bold">#<%= a.getIdUser() %></span>
                                    </td>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="avatar bg-primary bg-opacity-10 text-primary rounded-circle p-2 me-3">
                                                <i class="bi bi-person-fill"></i>
                                            </div>
                                            <div>
                                                <div class="fw-bold"><%= a.getLogin() %></div>
                                                <small class="text-muted">Utilisateur</small>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="avatar bg-info bg-opacity-10 text-info rounded-circle p-2 me-3">
                                                <i class="bi bi-geo-alt"></i>
                                            </div>
                                            <div>
                                                <div class="fw-bold"><%= a.getVille() %></div>
                                                <small class="text-muted">Affectation</small>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="badge <%= "ADMIN".equals(a.getRole()) ? "bg-danger" : "bg-primary" %>">
                                            <i class="bi bi-shield<%= "ADMIN".equals(a.getRole()) ? "-check" : "" %> me-1"></i>
                                            <%= a.getRole() %>
                                        </span>
                                    </td>
                                    <td class="text-end pe-4">
                                        <div class="btn-group" role="group">
                                            <a href="UserServlet?action=edit&id=<%= a.getIdUser() %>"
                                               class="btn btn-sm btn-outline-warning d-flex align-items-center"
                                               data-bs-toggle="tooltip" title="Modifier">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <a href="UserServlet?action=delete&id=<%= a.getIdUser() %>"
                                               class="btn btn-sm btn-outline-danger d-flex align-items-center"
                                               onclick="return confirm('Supprimer l\'agent <%= a.getLogin() %> ?')"
                                               data-bs-toggle="tooltip" title="Supprimer">
                                                <i class="bi bi-trash"></i>
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } %>
            </div>
        </div>

        <!-- Information -->
        <div class="alert alert-info border-0 mt-4">
            <div class="d-flex">
                <i class="bi bi-info-circle fs-4 me-3"></i>
                <div>
                    <h6 class="alert-heading mb-1">Gestion des accès</h6>
                    <p class="mb-0">
                        Les agents ADMIN ont accès à toutes les fonctionnalités. 
                        Les agents utilisateurs standards ont un accès limité aux fonctionnalités client.
                    </p>
                </div>
            </div>
        </div>
    </div>
    </div> <!-- Fin du users-container -->

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Tooltips
            var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
            var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl);
            });
        });
    </script>
    
    <jsp:include page="layout/footer.jsp"/>
</body>
</html>