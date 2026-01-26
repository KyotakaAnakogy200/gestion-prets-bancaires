<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, model.Utilisateur" %>

<%-- SUPPRIMEZ LA DIRECTIVE contentType - Elle est déjà dans les pages qui incluent la navbar --%>
<%@ page import="java.util.*, model.Utilisateur" %>

<%
Utilisateur user = (Utilisateur) session.getAttribute("user");
pageContext.setAttribute("user", user);
String currentPage = request.getServletPath();
%>

<nav class="navbar navbar-expand-lg navbar-light shadow-sm">
    <div class="container">
        <!-- Logo et marque -->
        <a class="navbar-brand d-flex align-items-center" href="DashboardServlet">
            <img src="assets/img/logo-lpm.png"
                 height="56"
                 class="bg-white p-1 rounded-3 shadow-sm me-2"
                 alt="LPM Banque">
            <strong class="text-gradient">LPM Banque</strong>
            <span class="badge bg-primary ms-2 fs-6">PRO</span>
        </a>

        <!-- Bouton hamburger mobile -->
        <button class="navbar-toggler" type="button" 
                data-bs-toggle="collapse" data-bs-target="#navbarMain"
                aria-controls="navbarMain" aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Menu principal -->
        <div class="collapse navbar-collapse" id="navbarMain">
            <ul class="navbar-nav ms-auto align-items-center">
                
                <!-- Dashboard -->
                <li class="nav-item">
                    <a class="nav-link ${currentPage.contains('dashboard') ? 'active' : ''}" 
                       href="DashboardServlet">
                        <img src="assets/img/icon-dashboard.png" height="20" 
                             alt="Dashboard" class="me-2">
                        <span>Dashboard</span>
                    </a>
                </li>

                <!-- Clients -->
                <li class="nav-item">
                    <a class="nav-link ${currentPage.contains('client') ? 'active' : ''}" 
                       href="ClientServlet">
                        <img src="assets/img/icon-clients.png" height="20" 
                             alt="Clients" class="me-2">
                        <span>Clients</span>
                        <c:if test="${requestScope.nbClients != null}">
                            <span class="badge bg-primary rounded-pill ms-1">
                                ${requestScope.nbClients}
                            </span>
                        </c:if>
                    </a>
                </li>

                <!-- Prêts -->
                <li class="nav-item">
                    <a class="nav-link ${currentPage.contains('pret') ? 'active' : ''}" 
                       href="PretServlet">
                        <img src="assets/img/icon-prets.png" height="20" 
                             alt="Prêts" class="me-2">
                        <span>Prêts</span>
                        <c:if test="${requestScope.nbPrets != null}">
                            <span class="badge bg-success rounded-pill ms-1">
                                ${requestScope.nbPrets}
                            </span>
                        </c:if>
                    </a>
                </li>

                <!-- Utilisateurs (Admin seulement) -->
                <c:if test="${user.role == 'ADMIN'}">
                    <li class="nav-item">
                        <a class="nav-link ${currentPage.contains('user') ? 'active' : ''}" 
                           href="UserServlet">
                            <img src="assets/img/icon-users.png" height="20" 
                                 alt="Utilisateurs" class="me-2">
                            <span>Utilisateurs</span>
                        </a>
                    </li>
                </c:if>

                <!-- Séparateur -->
                <li class="nav-item mx-2 d-none d-lg-block">
                    <div class="vr" style="height: 24px; opacity: 0.3;"></div>
                </li>

                <!-- Info utilisateur -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle d-flex align-items-center" 
                       href="#" role="button" data-bs-toggle="dropdown"
                       aria-expanded="false">
                        <div class="me-2">
                            <small class="d-block text-muted">Connecté en tant que</small>
                            <strong>${user.login}</strong>
                        </div>
                        <span class="badge ${user.role == 'ADMIN' ? 'bg-danger' : 'bg-primary'} ms-1">
                            ${user.role}
                        </span>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end shadow-lg border-0">
                        <li>
                            <a class="dropdown-item" href="ProfilServlet">
                                <i class="bi bi-person-circle me-2"></i>
                                Mon profil
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="ParametreServlet">
                                <i class="bi bi-gear me-2"></i>
                                Paramètres
                            </a>
                        </li>
                        <li><hr class="dropdown-divider"></li>
                        <li>
                            <a class="dropdown-item text-danger" href="LogoutServlet">
                                <img src="assets/img/icon-logout.png" height="16" 
                                     alt="Déconnexion" class="me-2">
                                Déconnexion
                            </a>
                        </li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Script pour navbar scroll -->
<script>
document.addEventListener('DOMContentLoaded', function() {
    const navbar = document.querySelector('.navbar');
    
    window.addEventListener('scroll', function() {
        if (window.scrollY > 50) {
            navbar.classList.add('scrolled');
        } else {
            navbar.classList.remove('scrolled');
        }
    });
    
    // Activer le tooltip Bootstrap si présent
    if (typeof bootstrap !== 'undefined') {
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
        var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });
    }
});
</script>