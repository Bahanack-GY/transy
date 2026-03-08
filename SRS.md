# Software Requirements Specification (SRS) - Transy (MVP)

## 1. Présentation du Projet et Objectifs

### 1.1. Vision du produit
Créer une plateforme centralisée (mobile-first) pour numériser, simplifier et fiabiliser le suivi des expéditions de colis depuis l'international (Chine, Dubaï) vers le Cameroun. L'application agit comme le point de contact unique entre l'entreprise de transit et ses clients.

**Slogan :** « L’idéal pour un service rapide et fiable »

**Cibles :**
- **B2C :** Particuliers effectuant des achats sporadiques.
- **B2B :** Commerçants gérant des volumes importants de marchandises.

### 1.2. Objectifs du MVP
- **Tracking :** Éliminer les frictions dans le suivi des colis (tracking en temps réel).
- **Paiements :** Structurer le processus de paiement et de validation via une preuve numérique.
- **Outil unifié (RBAC) :** Fournir un outil de travail unifié pour le personnel (magasiniers, caissiers, administrateurs).
- **Résilience :** Assurer la continuité de service en entrepôt même sans connexion Internet (Offline-first).

---

## 2. Rôles et Modélisation des Accès (RBAC)
L'application est unique. L'interface s'adapte dynamiquement lors de la connexion en fonction du rôle de l'utilisateur.

| Rôle | Périmètre d'action principal |
|---|---|
| **Client (B2B/B2C)** | Pré-enregistrement, tableau de bord (tracking), upload de preuves de paiement, consultation des infos agences. |
| **Magasinier (Chine/Dubaï)** | Réception physique, pesée, saisie des dimensions, mise à jour du statut (départ vol), mode hors-ligne. |
| **Agent Transit (Cameroun)** | Réception locale, mise à disposition pour retrait, gestion des litiges (Maker). |
| **Caissier / Finances** | Vérification des comptes Mobile Money/Orange Money, validation ou rejet des captures d'écran, validation des litiges (Checker). |
| **Super Admin** | Gestion des utilisateurs, gestion manuelle des colis abandonnés, vue globale des métriques. |

---

## 3. Spécifications Fonctionnelles Détaillées

### 3.1. Espace Client (Front-Office)
- **Authentification :** Création de compte obligatoire (Nom, Prénom, Téléphone, Mot de passe).
- **Dashboard Hybride :** Vue globale avec compteurs (En attente, En transit, Arrivés) adaptés aux forts volumes (B2B).
- **Pré-enregistrement :** Le client saisit le numéro de tracking fournisseur (ex: Alibaba) et la description de la marchandise attendue.
- **Suivi (Tracking) :** Recherche par numéro de colis et affichage d'une timeline visuelle des statuts.
- **Paiement :**
  - Affichage du montant calculé (Forfait au Kg selon l'origine).
  - Affichage des codes marchands (MoMo / OM) avec la consigne stricte.
  - Interface d'upload de la capture d'écran du paiement.
- **Informations Utiles :** Liste des agences (Yaoundé, Guangzhou, Dubaï) avec boutons d'action (Google Maps, Appel, WhatsApp), conditions tarifaires et règles d'envoi.

### 3.2. Espace Employé (Back-Office Mobile)
- **Gestion des Colis (Magasinier) :**
  - Recherche ou scan d'un colis pré-enregistré.
  - Saisie du poids réel et de la destination pour déclenchement automatique de la facturation.
- **Validation des Paiements (Caissier) :**
  - File d'attente des paiements à valider.
  - Affichage de la capture d'écran soumise par le client et du montant attendu.
  - Actions : Approuver (débloque le retrait) ou Rejeter (notifie le client).
- **Gestion des Litiges (Double contrôle) :**
  - **Agent 1 (Maker) :** Déclare une anomalie (ex: différence de poids signalée par le client), prend une photo justificative et passe le colis en "En Litige".
  - **Agent 2 / Admin (Checker) :** Analyse la preuve et tranche (Ajustement de la facture ou Maintien).

---

## 4. Logique Métier : Cycle de Vie du Colis
Le moteur de l'application repose sur une machine à états stricte. Un colis traverse obligatoirement les statuts suivants :

1. **Pré-enregistré :** Créé par le client en attente de réception physique.
2. **Réceptionné (Origine) :** Scanné par le magasinier en Chine/Dubaï (Poids saisi $\rightarrow$ Facture générée).
3. **En Transit :** Assigné à un vol (planning et ETA visibles par le client).
4. **Arrivé à Destination :** Colis physiquement présent au Cameroun.
5. **En attente de validation paiement :** Le client a soumis sa capture d'écran.
6. **Prêt pour retrait :** Le caissier a validé le paiement.
7. **Livré / Clôturé :** Le client a récupéré sa marchandise.

**Statuts d'exception :**
- **En Litige :** Bloque le processus jusqu'à résolution.
- **Abandonné :** Géré manuellement par l'Admin.

---

## 5. Architecture et Choix Techniques

### 5.1. Stack Technologique
- **Frontend Mobile :** Flutter (Dart). Permet une compilation native iOS et Android à partir d'une base de code unique, essentielle pour l'interface client et les modules d'administration.
- **Backend API :** NestJS (TypeScript). Architecture modulaire idéale pour séparer les logiques de tracking, de facturation et de gestion des rôles.
- **Base de données :** PostgreSQL. Base de données relationnelle robuste, requise pour garantir l'intégrité des transactions financières et l'historique des statuts.
- **ORM :** Sequelize. Pour modéliser efficacement les relations complexes (Utilisateurs $\leftrightarrow$ Colis $\leftrightarrow$ Factures $\leftrightarrow$ Litiges).

### 5.2. Infrastructure et Services Tiers
- **Hébergement :** Serveur VPS (Virtual Private Server). Héberge l'API NestJS et la base PostgreSQL.
- **Stockage des Fichiers :** Les captures d'écran et photos de litiges sont stockées physiquement sur le VPS. Seuls les liens (URLs) sont sauvegardés dans PostgreSQL pour préserver les performances de la base.
- **Notifications :** Firebase Cloud Messaging (FCM). Déclenchement de push notifications ciblées selon l'user_id lors des changements d'états critiques (Arrivé, Prêt pour retrait).

---

## 6. Sécurité et Résilience

- **Mode Hors-Ligne (Offline-First) :** 
  - Utilisation d'une base de données locale côté Flutter (ex: SQLite ou Isar) pour les magasiniers.
  - En cas de coupure réseau, les scans et mises à jour de statuts sont stockés localement. 
  - Une file d'attente synchronise silencieusement les données avec l'API NestJS dès le retour de la connexion.
- **Intégrité Financière :** 
  - Validation humaine stricte des paiements. 
  - L'API refuse tout passage au statut "Prêt pour retrait" sans le flag de validation d'un compte ayant le rôle Caissier.
- **Sécurité des API :** 
  - Protection des routes NestJS par des Guards d'authentification (JWT - JSON Web Tokens) et des décorateurs de rôles pour empêcher l'escalade de privilèges.

---

## 7. Périmètre : MVP vs V2

### Inclus dans ce MVP :
- Tracking de bout en bout.
- Validation de paiement manuelle via capture.
- Mode hors-ligne pour la logistique.
- Gestion des litiges manuelle à double contrôle.

### Exclu (Reporté à la V2) :
- Calcul et application automatiques des pénalités de stockage (colis abandonnés).
- Intégration d'une API de paiement directe (ex: Campay) pour valider les transactions Mobile Money sans intervention humaine.
- Génération de codes-barres/QR codes directement depuis l'application.
