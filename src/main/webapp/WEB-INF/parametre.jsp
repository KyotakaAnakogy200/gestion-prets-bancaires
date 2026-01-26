<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Paramètres - LPM Banque</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        .settings-card {
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            border: none;
        }
        .settings-icon {
            width: 50px;
            height: 50px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin-right: 15px;
        }
        .option-card {
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 15px;
            transition: all 0.3s;
        }
        .option-card:hover {
            border-color: #0d6efd;
            box-shadow: 0 0 10px rgba(13, 110, 253, 0.1);
        }
    </style>
</head>
<body>
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10">
                <!-- En-tête -->
                <div class="text-center mb-5">
                    <div class="mb-3">
                        <i class="bi bi-gear-fill text-primary" style="font-size: 3rem;"></i>
                    </div>
                    <h1 class="mb-2">Paramètres</h1>
                    <p class="text-muted">Gérez vos préférences et paramètres de compte</p>
                    <div class="mt-3">
                        <span class="badge bg-primary fs-6">${user.role}</span>
                        <span class="badge bg-secondary ms-2">${user.login}</span>
                    </div>
                </div>
                
                <!-- Options principales -->
                <div class="row g-4 mb-4">
                    <div class="col-md-6">
                        <div class="option-card">
                            <div class="d-flex align-items-start">
                                <div class="settings-icon bg-primary bg-opacity-10 text-primary">
                                    <i class="bi bi-bell"></i>
                                </div>
                                <div>
                                    <h5 class="mb-1">Notifications</h5>
                                    <p class="text-muted small mb-3">Gérer vos préférences de notification</p>
                                    <button class="btn btn-outline-primary btn-sm" disabled>
                                        <i class="bi bi-sliders me-1"></i>
                                        Configurer
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="option-card">
                            <div class="d-flex align-items-start">
                                <div class="settings-icon bg-success bg-opacity-10 text-success">
                                    <i class="bi bi-shield-lock"></i>
                                </div>
                                <div>
                                    <h5 class="mb-1">Sécurité</h5>
                                    <p class="text-muted small mb-3">Paramètres de sécurité du compte</p>
                                    <button class="btn btn-outline-success btn-sm" disabled>
                                        <i class="bi bi-key me-1"></i>
                                        Sécuriser
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="option-card">
                            <div class="d-flex align-items-start">
                                <div class="settings-icon bg-warning bg-opacity-10 text-warning">
                                    <i class="bi bi-palette"></i>
                                </div>
                                <div>
                                    <h5 class="mb-1">Apparence</h5>
                                    <p class="text-muted small mb-3">Personnaliser l'interface</p>
                                    <button class="btn btn-outline-warning btn-sm" disabled>
                                        <i class="bi bi-brush me-1"></i>
                                        Personnaliser
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="option-card">
                            <div class="d-flex align-items-start">
                                <div class="settings-icon bg-info bg-opacity-10 text-info">
                                    <i class="bi bi-person-gear"></i>
                                </div>
                                <div>
                                    <h5 class="mb-1">Compte</h5>
                                    <p class="text-muted small mb-3">Gestion avancée du compte</p>
                                    <button class="btn btn-outline-info btn-sm" disabled>
                                        <i class="bi bi-gear-wide me-1"></i>
                                        Gérer
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Informations système -->
                <div class="card settings-card mb-4">
                    <div class="card-body">
                        <h5 class="card-title mb-3">
                            <i class="bi bi-info-circle me-2"></i>
                            Informations système
                        </h5>
                        <div class="row">
                            <div class="col-md-6">
                                <ul class="list-unstyled">
                                    <li class="mb-2">
                                        <i class="bi bi-check-circle text-success me-2"></i>
                                        <span class="text-muted">Statut:</span> 
                                        <span class="fw-bold">Actif</span>
                                    </li>
                                    <li class="mb-2">
                                        <i class="bi bi-calendar me-2"></i>
                                        <span class="text-muted">Session:</span> 
                                        <span class="fw-bold">En cours</span>
                                    </li>
                                </ul>
                            </div>
                            <div class="col-md-6">
                                <ul class="list-unstyled">
                                    <li class="mb-2">
                                        <i class="bi bi-shield-check me-2"></i>
                                        <span class="text-muted">Accès:</span> 
                                        <span class="fw-bold">Autorisé</span>
                                    </li>
                                    <li class="mb-2">
                                        <i class="bi bi-clock-history me-2"></i>
                                        <span class="text-muted">Dernière connexion:</span> 
                                        <span class="fw-bold">Aujourd'hui</span>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Boutons d'action -->
                <div class="card settings-card">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h5 class="mb-0">Actions</h5>
                                <p class="text-muted small mb-0">Navigation rapide</p>
                            </div>
                            <div class="btn-group">
                                <a href="ProfilServlet" class="btn btn-primary">
                                    <i class="bi bi-person-circle me-1"></i>
                                    Mon Profil
                                </a>
                                <a href="DashboardServlet" class="btn btn-outline-secondary">
                                    <i class="bi bi-house me-1"></i>
                                    Dashboard
                                </a>
                            </div>
                        </div>
                        
                        <!-- Message d'information -->
                        <div class="alert alert-info mt-4 mb-0">
                            <div class="d-flex">
                                <i class="bi bi-info-circle me-2" style="font-size: 1.2rem;"></i>
                                <div>
                                    <h6 class="alert-heading mb-1">Fonctionnalités à venir</h6>
                                    <p class="mb-0 small">Les paramètres avancés seront disponibles dans une future mise à jour.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Pied de page -->
                <div class="text-center mt-4 text-muted small">
                    <p class="mb-0">
                        <i class="bi bi-c-circle me-1"></i>
                        LPM Banque - Version 1.0
                    </p>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Animation simple pour les cartes
        document.addEventListener('DOMContentLoaded', function() {
            const optionCards = document.querySelectorAll('.option-card');
            optionCards.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-2px)';
                });
                card.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
            
            // Message pour les boutons désactivés
            const disabledButtons = document.querySelectorAll('button:disabled');
            disabledButtons.forEach(button => {
                button.addEventListener('click', function(e) {
                    e.preventDefault();
                    alert('Cette fonctionnalité sera disponible prochainement.');
                });
            });
        });
    </script>
</body>
</html>