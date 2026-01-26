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
        .settings-header {
            background: linear-gradient(135deg, #198754 0%, #157347 100%);
            color: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
        }
        .option-card {
            border: 1px solid #dee2e6;
            border-radius: 10px;
            padding: 25px;
            margin-bottom: 20px;
            transition: all 0.3s;
        }
        .option-card:hover {
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            border-color: #198754;
        }
        .settings-icon {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            margin-right: 20px;
        }
    </style>
</head>
<body>
    <div class="container mt-4">
        <!-- En-tête -->
        <div class="settings-header">
            <div class="row align-items-center">
                <div class="col-md-2 text-center">
                    <i class="bi bi-gear-fill" style="font-size: 3rem;"></i>
                </div>
                <div class="col-md-10">
                    <h1 class="mb-2">Paramètres</h1>
                    <p class="mb-0 opacity-75">Personnalisez votre expérience LPM Banque</p>
                    <div class="mt-3">
                        <span class="badge bg-light text-dark fs-6">${user.role}</span>
                        <span class="badge bg-white text-primary ms-2 fs-6">${user.login}</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Options principales -->
        <div class="row g-4">
            <!-- Notifications -->
            <div class="col-md-6">
                <div class="option-card">
                    <div class="d-flex align-items-start">
                        <div class="settings-icon bg-primary bg-opacity-10 text-primary">
                            <i class="bi bi-bell"></i>
                        </div>
                        <div class="flex-grow-1">
                            <h5 class="mb-2">Notifications</h5>
                            <p class="text-muted small mb-3">
                                Configurez comment vous recevez les alertes et notifications importantes.
                            </p>
                            <div class="form-check form-switch mb-2">
                                <input class="form-check-input" type="checkbox" id="notifEmail" disabled>
                                <label class="form-check-label" for="notifEmail">
                                    Notifications par email
                                </label>
                            </div>
                            <div class="form-check form-switch mb-2">
                                <input class="form-check-input" type="checkbox" id="notifApp" disabled checked>
                                <label class="form-check-label" for="notifApp">
                                    Notifications dans l'application
                                </label>
                            </div>
                            <button class="btn btn-outline-primary btn-sm mt-2" disabled>
                                <i class="bi bi-sliders me-1"></i>
                                Plus d'options
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Sécurité -->
            <div class="col-md-6">
                <div class="option-card">
                    <div class="d-flex align-items-start">
                        <div class="settings-icon bg-success bg-opacity-10 text-success">
                            <i class="bi bi-shield-lock"></i>
                        </div>
                        <div class="flex-grow-1">
                            <h5 class="mb-2">Sécurité</h5>
                            <p class="text-muted small mb-3">
                                Gérez la sécurité de votre compte et vos options d'authentification.
                            </p>
                            <div class="alert alert-warning small mb-3">
                                <i class="bi bi-exclamation-triangle me-1"></i>
                                La modification du mot de passe nécessite une configuration avancée.
                            </div>
                            <button class="btn btn-outline-success btn-sm" disabled>
                                <i class="bi bi-key me-1"></i>
                                Changer le mot de passe
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Apparence -->
            <div class="col-md-6">
                <div class="option-card">
                    <div class="d-flex align-items-start">
                        <div class="settings-icon bg-warning bg-opacity-10 text-warning">
                            <i class="bi bi-palette"></i>
                        </div>
                        <div class="flex-grow-1">
                            <h5 class="mb-2">Apparence</h5>
                            <p class="text-muted small mb-3">
                                Personnalisez l'apparence de l'interface selon vos préférences.
                            </p>
                            <div class="mb-3">
                                <label class="form-label small">Thème</label>
                                <select class="form-select form-select-sm" disabled>
                                    <option value="light" selected>Clair</option>
                                    <option value="dark">Sombre</option>
                                    <option value="auto">Automatique</option>
                                </select>
                            </div>
                            <button class="btn btn-outline-warning btn-sm" disabled>
                                <i class="bi bi-brush me-1"></i>
                                Personnaliser
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Compte -->
            <div class="col-md-6">
                <div class="option-card">
                    <div class="d-flex align-items-start">
                        <div class="settings-icon bg-info bg-opacity-10 text-info">
                            <i class="bi bi-person-gear"></i>
                        </div>
                        <div class="flex-grow-1">
                            <h5 class="mb-2">Compte</h5>
                            <p class="text-muted small mb-3">
                                Options avancées de gestion de votre compte utilisateur.
                            </p>
                            <div class="alert alert-info small mb-3">
                                <i class="bi bi-info-circle me-1"></i>
                                Ces options seront disponibles dans une future version.
                            </div>
                            <button class="btn btn-outline-info btn-sm" disabled>
                                <i class="bi bi-gear-wide me-1"></i>
                                Gérer le compte
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Informations système -->
        <div class="option-card mt-4">
            <h5 class="text-secondary mb-3">
                <i class="bi bi-info-circle me-2"></i>
                Informations système
            </h5>
            <div class="row">
                <div class="col-md-6">
                    <div class="mb-3">
                        <label class="form-label small text-muted">Statut du compte</label>
                        <div class="d-flex align-items-center">
                            <div class="bg-success rounded-circle me-2" style="width: 10px; height: 10px;"></div>
                            <span class="fw-bold">Actif et vérifié</span>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small text-muted">Niveau d'accès</label>
                        <div>
                            <span class="badge ${user.role == 'ADMIN' ? 'bg-danger' : 'bg-primary'}">
                                ${user.role} PRIVILEGES
                            </span>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="mb-3">
                        <label class="form-label small text-muted">Session actuelle</label>
                        <div class="d-flex align-items-center">
                            <div class="bg-success rounded-circle me-2" style="width: 10px; height: 10px;"></div>
                            <span class="fw-bold">Connecté depuis aujourd'hui</span>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small text-muted">Version</label>
                        <div>
                            <span class="badge bg-secondary">LPM Banque v1.0</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Navigation -->
        <div class="d-flex justify-content-between mt-4">
            <div>
                <a href="ProfilServlet" class="btn btn-primary">
                    <i class="bi bi-person-circle me-1"></i>
                    Mon Profil
                </a>
            </div>
            <div>
                <a href="DashboardServlet" class="btn btn-outline-secondary">
                    <i class="bi bi-house me-1"></i>
                    Retour au Dashboard
                </a>
            </div>
        </div>

        <!-- Message final -->
        <div class="alert alert-light border mt-5 text-center">
            <p class="mb-0 small text-muted">
                <i class="bi bi-tools me-1"></i>
                Les paramètres avancés seront disponibles après l'extension de la base de données.
            </p>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Animation pour les cartes
            const optionCards = document.querySelectorAll('.option-card');
            optionCards.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-3px)';
                });
                card.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });

            // Message pour les éléments désactivés
            const disabledElements = document.querySelectorAll('button:disabled, select:disabled, input:disabled');
            disabledElements.forEach(element => {
                element.addEventListener('click', function(e) {
                    e.preventDefault();
                    alert('Cette fonctionnalité nécessite une structure de base de données étendue.\n\nPour activer ces options, ajoutez les champs manquants dans la table utilisateurs.');
                });
            });

            // Afficher les informations de l'utilisateur
            console.log('Utilisateur connecté:', '${user.login}');
            console.log('Rôle:', '${user.role}');
        });
    </script>
</body>
</html>