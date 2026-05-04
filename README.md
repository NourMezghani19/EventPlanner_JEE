# 🎉 Event Planner — Plateforme de Gestion de Personnel pour Événements

Application web Java EE pour la gestion de l'affectation du personnel sur des événements.

---

## 🏗️ Stack Technique

| Couche | Technologie |
|--------|-------------|
| Backend | Java 11 + Servlets |
| Persistance | JPA (Hibernate 5) |
| Base de données | H2 (mode fichier) |
| Frontend | JSP + JSTL + Bootstrap 5 |
| Build | Maven |
| Serveur | Tomcat 9+ |
| IDE | IntelliJ IDEA |

---

## 📁 Structure du Projet

```
event-planner/
├── pom.xml
└── src/
    └── main/
        ├── java/com/eventplanner/
        │   ├── model/          # Entités JPA (User, Category, Event, Assignment)
        │   ├── dao/            # Couche d'accès aux données
        │   ├── servlet/        # Contrôleurs HTTP (Servlets)
        │   ├── filter/         # Filtre d'authentification
        │   └── util/           # JPAUtil, DataInitializer
        ├── resources/
        │   └── META-INF/
        │       └── persistence.xml   # Configuration JPA/H2
        └── webapp/
            ├── WEB-INF/
            │   ├── web.xml
            │   └── jsp/
            │       ├── login.jsp
            │       ├── error.jsp
            │       ├── admin/        # Vues administrateur
            │       └── employee/     # Vues employé
            └── index.jsp
```

---

## 🚀 Lancement avec IntelliJ IDEA

### Prérequis
- JDK 11 ou supérieur
- Apache Tomcat 9.x
- IntelliJ IDEA (Ultimate ou Community)
- Maven (intégré à IntelliJ)

### Étapes

1. **Ouvrir le projet** :
   - File → Open → sélectionner le dossier `event-planner`

2. **Configurer Tomcat** :
   - Run → Edit Configurations → `+` → Tomcat Server → Local
   - Application Server : pointer vers votre installation Tomcat
   - Deployment tab → `+` → Artifact → `event-planner:war exploded`
   - Application context : `/`

3. **Lancer** :
   - Cliquer sur ▶ Run
   - Ouvrir : `http://localhost:8080`

### Alternative : Maven Tomcat Plugin
```bash
mvn tomcat7:run
# Ouvrir : http://localhost:8080
```

---

## 🔑 Comptes de Démonstration

| Rôle | Username | Mot de passe |
|------|----------|--------------|
| Administrateur | `admin` | `admin123` |
| Employé | `jean.dupont` | `pass123` |
| Employé | `marie.martin` | `pass123` |
| Employé | `paul.bernard` | `pass123` |

---

## 🗺️ Routes de l'Application

### Authentification
| Route | Description |
|-------|-------------|
| `GET /login` | Page de connexion |
| `POST /login` | Traitement de la connexion |
| `GET /logout` | Déconnexion |

### Interface Administrateur (`/admin/*`)
| Route | Description |
|-------|-------------|
| `GET /admin/dashboard` | Tableau de bord |
| `GET /admin/users` | Liste des employés |
| `GET /admin/users?action=new` | Formulaire création employé |
| `GET /admin/users?action=edit&id={id}` | Formulaire modification |
| `GET /admin/users?action=delete&id={id}` | Suppression |
| `GET /admin/categories` | Liste des catégories |
| `GET /admin/events` | Liste des événements |
| `GET /admin/assignments` | Liste des affectations |
| `GET /admin/assignments?action=new` | Nouvelle affectation |
| `GET /admin/assignments?action=event&eventId={id}` | Équipe d'un événement |

### Interface Employé (`/employee/*`)
| Route | Description |
|-------|-------------|
| `GET /employee/planning` | Mon planning (événements affectés) |
| `GET /employee/team?eventId={id}` | Équipe d'un événement |

---

## 🗃️ Modèle de Données

```
User
  - id, username, password (BCrypt), fullName, email
  - role: ADMIN | EMPLOYEE
  - category (FK → Category)

Category
  - id, name, description

Event
  - id, name, description, startDate, endDate, location

Assignment (Table de liaison User ↔ Event)
  - id
  - employee (FK → User)
  - event (FK → Event)
  - startDate, endDate (période d'intervention)
  - notes
```

---

## 🔒 Sécurité

- Mots de passe hashés avec **BCrypt**
- Filtre d'authentification sur toutes les routes
- Séparation stricte des routes Admin / Employé
- Sessions avec expiration de 30 minutes
