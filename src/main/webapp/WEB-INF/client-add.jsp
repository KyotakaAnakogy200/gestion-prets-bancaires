<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nouveau Client - LPM Banque</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <!-- VOTRE CSS PERSONNALISÉ -->
   
    
    <style>
        /* IMPORTANT: Ajouter un padding-top pour compenser la navbar fixe */
        .creation-container {
            padding-top: 85px;
            min-height: 100vh;
        }
        
        .creation-card {
            max-width: 600px;
            margin: 0 auto;
        }
        
        .step-indicator {
            display: flex;
            justify-content: space-between;
            margin-bottom: 2rem;
            position: relative;
        }
        
        .step-indicator::before {
            content: '';
            position: absolute;
            top: 15px;
            left: 0;
            right: 0;
            height: 2px;
            background: #dee2e6;
            z-index: 1;
        }
        
        .step {
            position: relative;
            z-index: 2;
            text-align: center;
            flex: 1;
        }
        
        .step-circle {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: #dee2e6;
            color: #6c757d;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 0.5rem;
            font-weight: bold;
        }
        
        .step.active .step-circle {
            background: #0052cc;
            color: white;
        }
        
        .step-label {
            font-size: 0.875rem;
            color: #6c757d;
        }
        
        .step.active .step-label {
            color: #0052cc;
            font-weight: 600;
        }
        
        .form-section {
            display: none;
        }
        
        .form-section.active {
            display: block;
            animation: fadeIn 0.5s ease;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .info-card {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-left: 4px solid #0052cc;
        }
    </style>
</head>

<body>
    <jsp:include page="layout/navbar.jsp"/>

    <!-- Conteneur principal avec padding pour la navbar fixe -->
    <div class="creation-container">
    <%
        String error = (String) request.getAttribute("error");
        String ville = (String) request.getAttribute("ville");
        String cp = (String) request.getAttribute("cp");
        String revenu = (String) request.getAttribute("revenu");
    %>

    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <!-- Header -->
                <div class="page-header mb-4">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h2 class="fw-bold mb-2">
                                <i class="bi bi-person-plus text-primary me-2"></i>
                                Nouveau client
                            </h2>
                            <p class="text-muted mb-0">
                                Ajoutez un nouveau client à votre portefeuille
                            </p>
                        </div>
                        <a href="ClientServlet" class="btn btn-outline-secondary">
                            <i class="bi bi-x-lg me-1"></i> Annuler
                        </a>
                    </div>
                </div>

                <!-- Indicateur d'étapes -->
                <div class="step-indicator">
                    <div class="step active" data-step="1">
                        <div class="step-circle">1</div>
                        <div class="step-label">Informations</div>
                    </div>
                    <div class="step" data-step="2">
                        <div class="step-circle">2</div>
                        <div class="step-label">Vérification</div>
                    </div>
                    <div class="step" data-step="3">
                        <div class="step-circle">3</div>
                        <div class="step-label">Confirmation</div>
                    </div>
                </div>

                <!-- Messages d'erreur -->
                <% if (error != null) { %>
                    <div class="alert alert-danger border-0 shadow-sm mb-4">
                        <div class="d-flex align-items-center">
                            <i class="bi bi-exclamation-triangle-fill fs-4 me-3"></i>
                            <div>
                                <h6 class="alert-heading mb-1">Erreur de validation</h6>
                                <p class="mb-0"><%= error %></p>
                            </div>
                        </div>
                    </div>
                <% } %>

                <!-- Formulaire -->
                <div class="card border-0 shadow-sm creation-card">
                    <div class="card-body p-4">
                        <form method="post" action="ClientServlet" id="addClientForm">
                            <input type="hidden" name="action" value="add">
                            
                            <!-- Étape 1: Informations de base -->
                            <div class="form-section active" id="step1">
                                <div class="mb-4">
                                    <h5 class="fw-bold mb-4">
                                        <i class="bi bi-person-badge text-primary me-2"></i>
                                        Informations personnelles
                                    </h5>
                                    
                                    <!-- Ville -->
                                    <div class="mb-4">
                                        <label class="form-label fw-semibold">
                                            <i class="bi bi-geo-alt text-primary me-2"></i>
                                            Ville de résidence
                                        </label>
                                        <div class="input-group">
                                            <span class="input-group-text bg-light border-end-0">
                                                <i class="bi bi-building"></i>
                                            </span>
                                            <input type="text" name="ville" class="form-control" 
                                                   value="<%= ville != null ? ville : "" %>" 
                                                   placeholder="Ex: Paris" required>
                                        </div>
                                        <div class="form-text">
                                            Ville principale de résidence du client
                                        </div>
                                    </div>
                                    
                                    <!-- Code postal -->
                                    <div class="mb-4">
                                        <label class="form-label fw-semibold">
                                            <i class="bi bi-mailbox text-primary me-2"></i>
                                            Code postal
                                        </label>
                                        <div class="input-group">
                                            <span class="input-group-text bg-light border-end-0">
                                                <i class="bi bi-postcard"></i>
                                            </span>
                                            <input type="text" name="cp" class="form-control" 
                                                   value="<%= cp != null ? cp : "" %>" 
                                                   placeholder="Ex: 75001" required>
                                        </div>
                                    </div>
                                    
                                    <!-- Revenu -->
                                    <div class="mb-4">
                                        <label class="form-label fw-semibold">
                                            <i class="bi bi-cash-stack text-primary me-2"></i>
                                            Revenu mensuel net
                                        </label>
                                        <div class="input-group">
                                            <span class="input-group-text bg-light border-end-0">
                                                <i class="bi bi-currency-euro"></i>
                                            </span>
                                            <input type="number" step="0.01" name="revenu" class="form-control" 
                                                   value="<%= revenu != null ? revenu : "" %>" 
                                                   placeholder="Ex: 2500.00" required>
                                            <span class="input-group-text bg-light border-start-0">€/mois</span>
                                        </div>
                                        <div class="form-text">
                                            Revenu mensuel net après impôts et charges
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="d-flex justify-content-end">
                                    <button type="button" class="btn btn-primary" onclick="nextStep()">
                                        Suivant <i class="bi bi-arrow-right ms-1"></i>
                                    </button>
                                </div>
                            </div>
                            
                            <!-- Étape 2: Vérification -->
                            <div class="form-section" id="step2">
                                <div class="mb-4">
                                    <h5 class="fw-bold mb-4">
                                        <i class="bi bi-check-circle text-primary me-2"></i>
                                        Vérification
                                    </h5>
                                    
                                    <div class="card info-card border-0 mb-4">
                                        <div class="card-body">
                                            <h6 class="fw-bold mb-3">Récapitulatif</h6>
                                            <div class="row">
                                                <div class="col-md-6 mb-3">
                                                    <small class="text-muted d-block">Ville</small>
                                                    <div id="reviewVille" class="fw-bold">-</div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <small class="text-muted d-block">Code postal</small>
                                                    <div id="reviewCp" class="fw-bold">-</div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <small class="text-muted d-block">Revenu mensuel</small>
                                                    <div id="reviewRevenu" class="fw-bold">- €</div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <small class="text-muted d-block">Statut</small>
                                                    <span class="badge bg-success">Nouveau client</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <div class="alert alert-info border-0">
                                        <div class="d-flex">
                                            <i class="bi bi-info-circle fs-4 me-3"></i>
                                            <div>
                                                <h6 class="alert-heading mb-1">Score de risque estimé</h6>
                                                <p class="mb-0">
                                                    Le score de risque sera calculé automatiquement après l'enregistrement. 
                                                    Pour un revenu de <span id="estimatedScore" class="fw-bold">-</span>, 
                                                    le risque initial est estimé comme <span id="estimatedRisk" class="fw-bold">-</span>.
                                                </p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="d-flex justify-content-between">
                                    <button type="button" class="btn btn-outline-secondary" onclick="prevStep()">
                                        <i class="bi bi-arrow-left me-1"></i> Retour
                                    </button>
                                    <button type="button" class="btn btn-primary" onclick="nextStep()">
                                        Confirmer <i class="bi bi-check-lg ms-1"></i>
                                    </button>
                                </div>
                            </div>
                            
                            <!-- Étape 3: Confirmation -->
                            <div class="form-section" id="step3">
                                <div class="text-center py-4">
                                    <div class="mb-4">
                                        <div class="bg-primary bg-opacity-10 rounded-circle p-4 d-inline-block mb-3">
                                            <i class="bi bi-person-check text-primary display-4"></i>
                                        </div>
                                        <h4 class="fw-bold mb-3">Prêt à créer le client</h4>
                                        <p class="text-muted mb-4">
                                            Vérifiez une dernière fois les informations ci-dessous avant de finaliser la création.
                                        </p>
                                    </div>
                                    
                                    <div class="card border-0 bg-light mb-4">
                                        <div class="card-body">
                                            <div class="row text-start">
                                                <div class="col-md-6 mb-3">
                                                    <small class="text-muted d-block">Ville</small>
                                                    <div id="confirmVille" class="fw-bold">-</div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <small class="text-muted d-block">Code postal</small>
                                                    <div id="confirmCp" class="fw-bold">-</div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <small class="text-muted d-block">Revenu mensuel</small>
                                                    <div id="confirmRevenu" class="fw-bold">- €</div>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <small class="text-muted d-block">ID Client</small>
                                                    <div class="fw-bold">Nouveau</div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <div class="form-check mb-4">
                                        <input class="form-check-input" type="checkbox" id="confirmCheck" required>
                                        <label class="form-check-label" for="confirmCheck">
                                            Je confirme que les informations ci-dessus sont exactes
                                        </label>
                                    </div>
                                </div>
                                
                                <div class="d-flex justify-content-between">
                                    <button type="button" class="btn btn-outline-secondary" onclick="prevStep()">
                                        <i class="bi bi-arrow-left me-1"></i> Modifier
                                    </button>
                                    <button type="submit" class="btn btn-success">
                                        <i class="bi bi-check-circle me-1"></i> Créer le client
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
                
                <!-- Information supplémentaire -->
                <div class="card border-0 shadow-sm mt-4">
                    <div class="card-header bg-transparent border-0">
                        <h6 class="mb-0">
                            <i class="bi bi-info-circle text-primary me-2"></i>
                            À propos du processus de création
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <div class="d-flex">
                                    <div class="me-3">
                                        <i class="bi bi-shield-check text-success fs-4"></i>
                                    </div>
                                    <div>
                                        <h6 class="fw-bold mb-1">Sécurité des données</h6>
                                        <p class="text-muted small mb-0">
                                            Toutes les informations sont cryptées et protégées conformément au RGPD.
                                        </p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 mb-3">
                                <div class="d-flex">
                                    <div class="me-3">
                                        <i class="bi bi-lightning text-warning fs-4"></i>
                                    </div>
                                    <div>
                                        <h6 class="fw-bold mb-1">Traitement rapide</h6>
                                        <p class="text-muted small mb-0">
                                            Le client sera immédiatement disponible pour l'octroi de prêts.
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </div> <!-- Fin du creation-container -->

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        let currentStep = 1;
        
        function updateStepIndicator() {
            document.querySelectorAll('.step').forEach(step => {
                step.classList.remove('active');
                if (parseInt(step.dataset.step) === currentStep) {
                    step.classList.add('active');
                }
            });
            
            document.querySelectorAll('.form-section').forEach(section => {
                section.classList.remove('active');
                if (section.id === 'step' + currentStep) {
                    section.classList.add('active');
                }
            });
        }
        
        function nextStep() {
            if (currentStep === 1) {
                // Valider l'étape 1
                const ville = document.querySelector('input[name="ville"]').value;
                const cp = document.querySelector('input[name="cp"]').value;
                const revenu = document.querySelector('input[name="revenu"]').value;
                
                if (!ville || !cp || !revenu) {
                    alert('Veuillez remplir tous les champs obligatoires');
                    return;
                }
                
                // Mettre à jour l'aperçu
                document.getElementById('reviewVille').textContent = ville;
                document.getElementById('reviewCp').textContent = cp;
                document.getElementById('reviewRevenu').textContent = parseFloat(revenu).toLocaleString('fr-FR');
                
                // Calculer le risque estimé
                const revenuNum = parseFloat(revenu);
                let risque = "Moyen";
                let score = "2.5";
                
                if (revenuNum > 3500) {
                    risque = "Faible";
                    score = "1.2";
                } else if (revenuNum < 1500) {
                    risque = "Élevé";
                    score = "3.8";
                }
                
                document.getElementById('estimatedScore').textContent = score;
                document.getElementById('estimatedRisk').textContent = risque;
                
                // Mettre à jour la confirmation
                document.getElementById('confirmVille').textContent = ville;
                document.getElementById('confirmCp').textContent = cp;
                document.getElementById('confirmRevenu').textContent = parseFloat(revenu).toLocaleString('fr-FR') + ' €';
            }
            
            if (currentStep < 3) {
                currentStep++;
                updateStepIndicator();
            }
        }
        
        function prevStep() {
            if (currentStep > 1) {
                currentStep--;
                updateStepIndicator();
            }
        }
        
        // Validation du formulaire final
        document.getElementById('addClientForm').addEventListener('submit', function(e) {
            if (!document.getElementById('confirmCheck').checked) {
                e.preventDefault();
                alert('Veuillez confirmer les informations avant de soumettre');
                return;
            }
            
            // Validation supplémentaire
            const revenu = this.querySelector('input[name="revenu"]').value;
            if (parseFloat(revenu) <= 0) {
                e.preventDefault();
                alert('Le revenu doit être supérieur à 0');
                return;
            }
        });
        
        // Initialiser
        document.addEventListener('DOMContentLoaded', function() {
            updateStepIndicator();
            
            // Auto-format pour le revenu
            const revenuInput = document.querySelector('input[name="revenu"]');
            revenuInput.addEventListener('blur', function() {
                if (this.value) {
                    this.value = parseFloat(this.value).toFixed(2);
                }
            });
        });
    </script>
    
    <jsp:include page="layout/footer.jsp"/>
</body>
</html>