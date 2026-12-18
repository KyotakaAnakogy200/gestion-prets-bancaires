# Gestion des Prêts Bancaires

Projet académique combinant :
- Java JEE (Servlets, JSP, DAO)
- Machine Learning (Régression Logistique)
- Base de données PostgreSQL

## Fonctionnalités
- Gestion des clients
- Gestion des prêts
- Prédiction du risque de prêt
- Dashboard administratif

## Technologies
- Java EE
- Apache Tomcat
- PostgreSQL
- Python (scikit-learn, pandas)

## Auteur
LOUA Pépé Marcel

## Configuration de la base

La connexion à PostgreSQL se règle par variables d'environnement (aucun mot de passe dans le code) :

| Variable | Valeur par défaut |
|---|---|
| `DB_URL` | `jdbc:postgresql://localhost:5432/banque_prets` |
| `DB_USER` | `postgres` |
| `DB_PASSWORD` | à définir |
