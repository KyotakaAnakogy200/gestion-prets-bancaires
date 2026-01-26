<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nouveau Prêt - LPM Banque</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <!-- VOTRE CSS PERSONNALISÉ -->
    
    
    <style>
        /* IMPORTANT: Ajouter un padding-top pour compenser la navbar fixe */
        .loan-container {
            padding-top: 85px;
            min-height: 100vh;
        }
        
        .loan-form-card {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .type-option {
            cursor: pointer;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            border-radius: 10px;
            padding: 1.5rem;
        }
        
        .type-option:hover {
            transform: translateY(-2px);
            border-color: #0052cc;
            background-color: rgba(0, 82, 204, 0.05);
        }
        
        .type-option.selected {
            border-color: #0052cc;
            background-color: rgba(0, 82, 204, 0.1);
        }
        
        .calculation-card {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-left: 4px solid #0052cc;
        }
        
        .form-slider {
            height: 6px;
            border-radius: 3px;
            background: #dee2e6;
            outline: none;
            -webkit-appearance: none;
        }
        
        .form-slider::-webkit-slider-thumb {
            -webkit-appearance: none;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background: #0052cc;
            cursor: pointer;
            border: 3px solid white;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
        }
        
        .range-labels {
            display: flex;
            justify-content: space-between;
            margin-top: 0.5rem;
            font-size: 0.875rem;
            color: #6c757d;
        }
    </style>
</head>

<body>
    <jsp:include page="layout/navbar.jsp"/>

    <!-- Conteneur principal avec padding pour la navbar fixe -->
    <div class="loan-container">
    <%
        Integer idClient = (Integer) request.getAttribute("idClient");
        String clientIdParam = request.getParameter("idClient");
        if (idClient == null && clientIdParam != null) {
            idClient = Integer.parseInt(clientIdParam);
        }
    %>

    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <!-- Header -->
                <div class="page-header mb-4">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h2 class="fw-bold mb-2">
                                <i class="bi bi-plus-circle text-primary me-2"></i>
                                Nouveau prêt
                            </h2>
                            <p class="text-muted mb-0">
                                Créez un nouveau prêt pour le client #<%= idClient != null ? idClient : "N/A" %>
                            </p>
                        </div>
                        <a href="PretServlet?idClient=<%= idClient != null ? idClient : "" %>" 
                           class="btn btn-outline-secondary">
                            <i class="bi bi-x-lg me-1"></i> Annuler
                        </a>
                    </div>
                </div>

                <!-- Formulaire -->
                <div class="card border-0 shadow-sm loan-form-card">
                    <div class="card-body p-4">
                        <form method="post" action="PretServlet" id="addPretForm">
                            <input type="hidden" name="idClient" value="<%= idClient != null ? idClient : "" %>">
                            <input type="hidden" name="action" value="add">
                            
                            <!-- Étape 1: Type de prêt -->
                            <div class="mb-5">
                                <h5 class="fw-bold mb-4">
                                    <i class="bi bi-wallet2 text-primary me-2"></i>
                                    1. Type de prêt
                                </h5>
                                
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <div class="type-option" data-type="immobilier" onclick="selectType('immobilier')">
                                            <div class="d-flex align-items-start">
                                                <div class="bg-primary bg-opacity-10 rounded-2 p-2 me-3">
                                                    <i class="bi bi-house-door text-primary fs-3"></i>
                                                </div>
                                                <div>
                                                    <h6 class="fw-bold mb-2">Prêt immobilier</h6>
                                                    <p class="text-muted small mb-0">
                                                        Pour l'achat d'une résidence principale, secondaire ou investissement locatif.
                                                    </p>
                                                    <div class="mt-2">
                                                        <small class="text-muted">
                                                            <i class="bi bi-clock me-1"></i> 7-25 ans
                                                            <i class="bi bi-percent ms-3 me-1"></i> 1.5-4.5%
                                                        </small>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <div class="type-option" data-type="automobile" onclick="selectType('automobile')">
                                            <div class="d-flex align-items-start">
                                                <div class="bg-info bg-opacity-10 rounded-2 p-2 me-3">
                                                    <i class="bi bi-car-front text-info fs-3"></i>
                                                </div>
                                                <div>
                                                    <h6 class="fw-bold mb-2">Prêt automobile</h6>
                                                    <p class="text-muted small mb-0">
                                                        Pour l'achat d'un véhicule neuf ou d'occasion.
                                                    </p>
                                                    <div class="mt-2">
                                                        <small class="text-muted">
                                                            <i class="bi bi-clock me-1"></i> 1-7 ans
                                                            <i class="bi bi-percent ms-3 me-1"></i> 2.5-6.5%
                                                        </small>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <input type="hidden" name="type" id="selectedType" required>
                            </div>
                            
                            <!-- Étape 2: Montant et durée -->
                            <div class="mb-5">
                                <h5 class="fw-bold mb-4">
                                    <i class="bi bi-cash-stack text-primary me-2"></i>
                                    2. Montant et durée
                                </h5>
                                
                                <div class="row g-4">
                                    <!-- Montant -->
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">
                                            <i class="bi bi-currency-euro text-primary me-2"></i>
                                            Montant du prêt
                                        </label>
                                        <div class="input-group mb-3">
                                            <span class="input-group-text bg-light border-end-0">
                                                <i class="bi bi-cash"></i>
                                            </span>
                                            <input type="number" name="montant" id="montantInput" 
                                                   class="form-control" placeholder="Ex: 150000" 
                                                   min="1000" max="1000000" step="1000" required>
                                            <span class="input-group-text bg-light border-start-0">€</span>
                                        </div>
                                        <input type="range" class="form-slider w-100" id="montantSlider" 
                                               min="1000" max="1000000" step="1000" value="150000">
                                        <div class="range-labels">
                                            <span>1 000€</span>
                                            <span>500 000€</span>
                                            <span>1 000 000€</span>
                                        </div>
                                    </div>
                                    
                                    <!-- Durée -->
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">
                                            <i class="bi bi-clock text-primary me-2"></i>
                                            Durée du prêt
                                        </label>
                                        <div class="input-group mb-3">
                                            <span class="input-group-text bg-light border-end-0">
                                                <i class="bi bi-calendar"></i>
                                            </span>
                                            <input type="number" name="duree" id="dureeInput" 
                                                   class="form-control" placeholder="Ex: 240" 
                                                   min="12" max="300" step="12" required>
                                            <span class="input-group-text bg-light border-start-0">mois</span>
                                        </div>
                                        <input type="range" class="form-slider w-100" id="dureeSlider" 
                                               min="12" max="300" step="12" value="240">
                                        <div class="range-labels">
                                            <span>1 an</span>
                                            <span>12.5 ans</span>
                                            <span>25 ans</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Étape 3: Taux et mensualité -->
                            <div class="mb-5">
                                <h5 class="fw-bold mb-4">
                                    <i class="bi bi-percent text-primary me-2"></i>
                                    3. Taux et mensualité
                                </h5>
                                
                                <div class="row g-4">
                                    <!-- Taux -->
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">
                                            <i class="bi bi-graph-up text-primary me-2"></i>
                                            Taux d'intérêt
                                        </label>
                                        <div class="input-group mb-3">
                                            <span class="input-group-text bg-light border-end-0">
                                                <i class="bi bi-percent"></i>
                                            </span>
                                            <input type="number" name="taux" id="tauxInput" 
                                                   class="form-control" placeholder="Ex: 2.5" 
                                                   min="0.5" max="10" step="0.1" required>
                                            <span class="input-group-text bg-light border-start-0">%</span>
                                        </div>
                                        <input type="range" class="form-slider w-100" id="tauxSlider" 
                                               min="0.5" max="10" step="0.1" value="2.5">
                                        <div class="range-labels">
                                            <span>0.5%</span>
                                            <span>5%</span>
                                            <span>10%</span>
                                        </div>
                                    </div>
                                    
                                    <!-- Mensualité calculée -->
                                    <div class="col-md-6">
                                        <div class="calculation-card p-4 rounded-3">
                                            <h6 class="fw-bold mb-3">Simulation</h6>
                                            <div class="mb-3">
                                                <small class="text-muted d-block">Mensualité estimée</small>
                                                <h3 id="mensualiteEstimee" class="text-primary mb-0">- €</h3>
                                            </div>
                                            <div class="row">
                                                <div class="col-6">
                                                    <small class="text-muted d-block">Total intérêts</small>
                                                    <div id="totalInterets" class="fw-bold">- €</div>
                                                </div>
                                                <div class="col-6">
                                                    <small class="text-muted d-block">Coût total</small>
                                                    <div id="coutTotal" class="fw-bold">- €</div>
                                                </div>
                                            </div>
                                            <input type="hidden" name="mensualite" id="mensualiteHidden">
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Avertissement -->
                            <div class="alert alert-warning border-0 mb-4">
                                <div class="d-flex">
                                    <i class="bi bi-exclamation-triangle-fill fs-4 me-3"></i>
                                    <div>
                                        <h6 class="alert-heading mb-1">Validation requise</h6>
                                        <p class="mb-0">
                                            Ce prêt sera soumis à validation par notre système de scoring. 
                                            L'approbation dépend du profil de risque du client.
                                        </p>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Boutons -->
                            <div class="d-flex justify-content-between pt-3 border-top">
                                <a href="PretServlet?idClient=<%= idClient != null ? idClient : "" %>" 
                                   class="btn btn-outline-secondary">
                                    <i class="bi bi-arrow-left me-1"></i> Retour
                                </a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="bi bi-check-circle me-1"></i> Créer le prêt
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
                
                <!-- Information légale -->
                <div class="card border-0 shadow-sm mt-4">
                    <div class="card-header bg-transparent border-0">
                        <h6 class="mb-0">
                            <i class="bi bi-info-circle text-primary me-2"></i>
                            Informations légales
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <h6 class="fw-bold mb-2">
                                    <i class="bi bi-shield-check text-success me-2"></i>
                                    Sécurité
                                </h6>
                                <p class="text-muted small mb-0">
                                    Toutes les données sont cryptées et protégées conformément aux normes bancaires.
                                </p>
                            </div>
                            <div class="col-md-6 mb-3">
                                <h6 class="fw-bold mb-2">
                                    <i class="bi bi-file-text text-warning me-2"></i>
                                    Conditions
                                </h6>
                                <p class="text-muted small mb-0">
                                    Les taux et conditions sont sujets à approbation et peuvent varier.
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </div> <!-- Fin du loan-container -->

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        let selectedType = '';
        
        function selectType(type) {
            selectedType = type;
            document.querySelectorAll('.type-option').forEach(option => {
                option.classList.remove('selected');
                if (option.dataset.type === type) {
                    option.classList.add('selected');
                }
            });
            document.getElementById('selectedType').value = type;
            
            // Ajuster les valeurs par défaut selon le type
            if (type === 'immobilier') {
                document.getElementById('montantSlider').value = 250000;
                document.getElementById('montantInput').value = 250000;
                document.getElementById('dureeSlider').value = 240;
                document.getElementById('dureeInput').value = 240;
                document.getElementById('tauxSlider').value = 2.5;
                document.getElementById('tauxInput').value = 2.5;
            } else if (type === 'automobile') {
                document.getElementById('montantSlider').value = 20000;
                document.getElementById('montantInput').value = 20000;
                document.getElementById('dureeSlider').value = 60;
                document.getElementById('dureeInput').value = 60;
                document.getElementById('tauxSlider').value = 4.5;
                document.getElementById('tauxInput').value = 4.5;
            }
            
            calculateMonthlyPayment();
        }
        
        function calculateMonthlyPayment() {
            const montant = parseFloat(document.getElementById('montantInput').value) || 0;
            const taux = parseFloat(document.getElementById('tauxInput').value) || 0;
            const duree = parseFloat(document.getElementById('dureeInput').value) || 0;
            
            if (montant > 0 && taux > 0 && duree > 0) {
                // Calcul de la mensualité : M = C * (t/12) / (1 - (1 + t/12)^(-n))
                const tauxMensuel = taux / 100 / 12;
                const mensualite = montant * tauxMensuel * Math.pow(1 + tauxMensuel, duree) / 
                                   (Math.pow(1 + tauxMensuel, duree) - 1);
                
                const totalInterets = (mensualite * duree) - montant;
                const coutTotal = montant + totalInterets;
                
                // Mettre à jour l'affichage
                document.getElementById('mensualiteEstimee').textContent = 
                    mensualite.toLocaleString('fr-FR', { minimumFractionDigits: 2, maximumFractionDigits: 2 }) + ' €';
                document.getElementById('totalInterets').textContent = 
                    totalInterets.toLocaleString('fr-FR', { minimumFractionDigits: 2, maximumFractionDigits: 2 }) + ' €';
                document.getElementById('coutTotal').textContent = 
                    coutTotal.toLocaleString('fr-FR', { minimumFractionDigits: 2, maximumFractionDigits: 2 }) + ' €';
                document.getElementById('mensualiteHidden').value = mensualite.toFixed(2);
            }
        }
        
        // Synchroniser les sliders et les inputs
        document.addEventListener('DOMContentLoaded', function() {
            // Montant
            const montantInput = document.getElementById('montantInput');
            const montantSlider = document.getElementById('montantSlider');
            
            montantInput.addEventListener('input', function() {
                montantSlider.value = this.value;
                calculateMonthlyPayment();
            });
            
            montantSlider.addEventListener('input', function() {
                montantInput.value = this.value;
                calculateMonthlyPayment();
            });
            
            // Durée
            const dureeInput = document.getElementById('dureeInput');
            const dureeSlider = document.getElementById('dureeSlider');
            
            dureeInput.addEventListener('input', function() {
                dureeSlider.value = this.value;
                calculateMonthlyPayment();
            });
            
            dureeSlider.addEventListener('input', function() {
                dureeInput.value = this.value;
                calculateMonthlyPayment();
            });
            
            // Taux
            const tauxInput = document.getElementById('tauxInput');
            const tauxSlider = document.getElementById('tauxSlider');
            
            tauxInput.addEventListener('input', function() {
                tauxSlider.value = this.value;
                calculateMonthlyPayment();
            });
            
            tauxSlider.addEventListener('input', function() {
                tauxInput.value = this.value;
                calculateMonthlyPayment();
            });
            
            // Initialiser le calcul
            calculateMonthlyPayment();
            
            // Sélectionner un type par défaut
            selectType('immobilier');
        });
        
        // Validation du formulaire
        document.getElementById('addPretForm').addEventListener('submit', function(e) {
            if (!selectedType) {
                e.preventDefault();
                alert('Veuillez sélectionner un type de prêt');
                return;
            }
            
            const montant = parseFloat(document.getElementById('montantInput').value);
            if (montant < 1000) {
                e.preventDefault();
                alert('Le montant minimum est de 1 000€');
                return;
            }
        });
    </script>
    
    <jsp:include page="layout/footer.jsp"/>
</body>
</html>