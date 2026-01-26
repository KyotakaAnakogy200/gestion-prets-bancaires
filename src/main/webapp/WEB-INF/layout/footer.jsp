<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<footer class="footer mt-5">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-4 text-lg-start text-center mb-4 mb-lg-0">
                <a href="DashboardServlet" class="navbar-brand d-inline-flex align-items-center mb-3">
                    <img src="assets/img/logo-lpm.png" height="40" 
                         class="bg-white p-1 rounded-2 shadow-sm me-2" alt="LPM">
                    <strong class="text-gradient fs-5">LPM Banque</strong>
                </a>
                <p class="text-muted mb-0">
                    Système de gestion bancaire professionnel
                </p>
            </div>
            
            <div class="col-lg-4 text-center mb-4 mb-lg-0">
                <div class="d-flex justify-content-center gap-4">
                    <a href="#" class="text-muted text-decoration-none hover-primary">
                        <i class="bi bi-file-text fs-5"></i>
                        <div class="small">Documentation</div>
                    </a>
                    <a href="#" class="text-muted text-decoration-none hover-primary">
                        <i class="bi bi-question-circle fs-5"></i>
                        <div class="small">Support</div>
                    </a>
                    <a href="#" class="text-muted text-decoration-none hover-primary">
                        <i class="bi bi-shield-check fs-5"></i>
                        <div class="small">Sécurité</div>
                    </a>
                </div>
            </div>
            
            <div class="col-lg-4 text-lg-end text-center">
                <p class="text-muted mb-2">
                    © 2024 LPM Banque. Tous droits réservés.
                </p>
                <p class="text-muted small">
                    <i class="bi bi-c-circle me-1"></i>
                    Version 2.1.0 • 
                    <span class="badge bg-success bg-opacity-10 text-success ms-2">
                        <i class="bi bi-check-circle me-1"></i>
                        Système actif
                    </span>
                </p>
            </div>
        </div>
    </div>
</footer>

<style>
.hover-primary:hover {
    color: var(--primary-color) !important;
    transform: translateY(-2px);
    transition: all var(--transition-fast);
}
</style>