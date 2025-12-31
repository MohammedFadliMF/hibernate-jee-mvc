# TP - Gestion des Pays et Villes avec Hibernate 7.x

Ce projet est un **TP pratique** sur **Hibernate 7.x** qui implémente une application web de gestion des pays et des villes en utilisant la base de données **MySQL Sakila**.

L'application permet de :
- Lister tous les pays
- Ajouter, modifier et supprimer des pays
- Visualiser les villes d'un pays
- Ajouter, modifier et supprimer des villes

Le projet utilise une **architecture MVC (Modèle-Vue-Contrôleur)** avec :
- **Modèle** : Classes POJO avec annotations JPA/Hibernate
- **Vue** : Pages JSP avec JSTL
- **Contrôleur** : Servlets Java

---

## Qu'est-ce qu'Hibernate ?

**Hibernate** est un framework ORM (Object-Relational Mapping) open source qui gère la persistance des objets Java dans une base de données relationnelle.

### Problème résolu par Hibernate

#### Sans Hibernate (JDBC pur) :
```java
// Code verbeux et répétitif
Connection conn = DriverManager.getConnection(url, user, password);
PreparedStatement stmt = conn.prepareStatement("INSERT INTO country VALUES (?, ?)");
stmt.setString(1, country.getName());
stmt.setDate(2, country.getLastUpdate());
stmt.executeUpdate();
// Gestion manuelle des ressources, exceptions, etc.
```

#### Avec Hibernate :
```java
// Code simple et orienté objet
session.beginTransaction();
session.persist(country);
session.getTransaction().commit();
```

### Avantages d'Hibernate

| Avantage | Description |
|----------|-------------|
| **Abstraction SQL** | Cache les requêtes SQL de la logique métier |
| **Portabilité** | Indépendant du SGBD (MySQL, PostgreSQL, Oracle...) |
| **Productivité** | Développement rapide des applications |
| **Gestion automatique** | Transactions et génération de clés primaires |
| **Mapping flexible** | Annotations ou fichiers XML |
| **Relations complexes** | Gestion simplifiée des associations (OneToMany, ManyToOne...) |

### Incompatibilités résolues

Hibernate résout les incompatibilités entre le **paradigme objet** et le **modèle relationnel** :

1. **Granularité** : Modèle objet avec plus de classes que de tables
2. **Héritage** : Non supporté nativement en SQL
3. **Associations** : Références objet vs Foreign Keys
4. **Accès** : Méthodes objet vs requêtes SQL

---

## Architecture du projet

### Structure des packages

```
tp-hibernate/
├── src/main/
│   ├── java/
│   │   └── tp/
│   │       ├── dao/                    # Couche d'accès aux données
│   │       │   ├── DB.java            # Gestion SessionFactory
│   │       │   ├── CountryDAO.java    # CRUD pour Country
│   │       │   └── CityDAO.java       # CRUD pour City
│   │       │
│   │       ├── domain/                 # Entités (Modèle)
│   │       │   ├── Country.java       # Entité pays
│   │       │   └── City.java          # Entité ville
│   │       │
│   │       └── web/                    # Contrôleurs
│   │           └── MainServlet.java   # Contrôleur MVC
│   │
│   ├── resources/
│   │   └── hibernate.cfg.xml          # Configuration Hibernate
│   │
│   └── webapp/                         # Vues (JSP)
│       ├── WEB-INF/
│       ├── countries.jsp              # Liste des pays
│       ├── cities.jsp                 # Liste des villes
│       ├── form.jsp                   # Formulaire unique
│       ├── error.jsp                  # Page d'erreur
│
└── pom.xml                             # Configuration Maven
```

### Architecture Hibernate

```
┌─────────────────────────────────────┐
│      Application Web (JSP)          │
├─────────────────────────────────────┤
│         Servlet (MVC)               │
├─────────────────────────────────────┤
│      DAO (CountryDAO, CityDAO)      │
├─────────────────────────────────────┤
│    Hibernate ORM (Session/Query)    │
├─────────────────────────────────────┤
│         JDBC Driver                 │
├─────────────────────────────────────┤
│      Base de données MySQL          │
└─────────────────────────────────────┘
```

---

## Prérequis

### Logiciels requis

- **Java JDK 17** ou supérieur
- **MySQL 8.0** ou supérieur
- **Apache Tomcat 11.0**
- **Maven 3.8+**
- **Eclipse IDE** (ou IntelliJ IDEA)

### Base de données

Télécharger et importer la base de données **Sakila** :
```bash
# Télécharger depuis le site officiel MySQL
https://dev.mysql.com/doc/index-other.html

# Importer dans MySQL
mysql -u root -p < sakila-schema.sql
mysql -u root -p < sakila-data.sql
```

---

## Installation et Configuration

### 1. Cloner le projet

```bash
git clone <url-du-projet>
cd tp-hibernate
```

### 2. Build Maven

```bash
mvn clean install
```

### 4. Déploiement sur Tomcat

#### Via Eclipse :
1. Clic droit sur le projet → **Run As** → **Run on Server**
2. Sélectionner **Tomcat 11.0**
3. Cliquer sur **Finish**

#### Manuel :
```bash
# Copier le WAR généré
cp target/tp-hibernate.war $TOMCAT_HOME/webapps/
# Démarrer Tomcat
$TOMCAT_HOME/bin/startup.sh
```

### 5. Accéder à l'application

```
http://localhost:8080/tp/
```

---
## Utilisation d'Hibernate

### Composants principaux d'Hibernate

#### 1. Configuration
Premier objet à créer, contient les informations de connexion et les mappings :

```java
Configuration config = new Configuration().configure();
```

#### 2. SessionFactory
Créé une seule fois par application, permet de créer des Sessions :

```java
SessionFactory sessionFactory = config.buildSessionFactory();
```

#### 3. Session
Interface principale pour interagir avec la base de données :

```java
Session session = sessionFactory.openSession();
```

#### 4. Transaction
Gère les transactions ACID :

```java
Transaction tx = session.beginTransaction();
// Opérations...
tx.commit();
```

### Mapping avec Annotations JPA

#### Annotations principales

| Annotation | Usage | Exemple |
|------------|-------|---------|
| `@Entity` | Déclare une classe comme entité persistante | `@Entity` |
| `@Table` | Spécifie le nom de la table | `@Table(name="country")` |
| `@Id` | Marque la clé primaire | `@Id` |
| `@GeneratedValue` | Génération automatique de la clé | `@GeneratedValue(strategy=IDENTITY)` |
| `@Column` | Mapping vers une colonne | `@Column(name="country_id")` |
| `@OneToMany` | Relation 1-N | `@OneToMany(mappedBy="country")` |
| `@ManyToOne` | Relation N-1 | `@ManyToOne` |
| `@JoinColumn` | Colonne de jointure | `@JoinColumn(name="country_id")` |

#### Exemple de mapping - Country.java

```java
@Entity
@Table(name = "country")
public class Country {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "country_id")
    private Integer countryId;
    
    @Column(name = "country", length = 50, nullable = false)
    private String country;
    
    @Column(name = "last_update", nullable = false)
    private LocalDateTime lastUpdate;
    
    @OneToMany(mappedBy = "country", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<City> cities = new ArrayList<>();
    
    // Constructeurs, getters, setters...
}
```

#### Exemple de mapping - City.java

```java
@Entity
@Table(name = "city")
public class City {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "city_id")
    private Integer cityId;
    
    @Column(name = "city", length = 50, nullable = false)
    private String city;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "country_id", nullable = false)
    private Country country;
    
    @Column(name = "last_update", nullable = false)
    private LocalDateTime lastUpdate;
    
    // Constructeurs, getters, setters...
}
```

### Opérations CRUD avec Hibernate

#### Création (Create)

```java
// Méthode 1 : persist()
Transaction tx = session.beginTransaction();
Country country = new Country("Morocco");
session.persist(country);
tx.commit();

// Méthode 2 : HQL
String hql = "INSERT INTO Country(country) VALUES(:name)";
MutationQuery query = session.createMutationQuery(hql);
query.setParameter("name", "Morocco");
query.executeUpdate();
```

#### Lecture (Read)

```java
// Récupérer tous les pays
String hql = "FROM Country c ORDER BY c.country";
SelectionQuery<Country> query = session.createSelectionQuery(hql, Country.class);
List<Country> countries = query.list();

// Récupérer un pays par ID
Country country = session.get(Country.class, 1);

// Requête avec critères
String hql = "FROM Country c WHERE c.country LIKE :name";
SelectionQuery<Country> query = session.createSelectionQuery(hql, Country.class);
query.setParameter("name", "%Mor%");
List<Country> results = query.list();
```

#### Mise à jour (Update)

```java
// Méthode 1 : merge()
Transaction tx = session.beginTransaction();
Country country = session.get(Country.class, 1);
country.setCountry("Morocco Updated");
session.merge(country);
tx.commit();

// Méthode 2 : HQL
String hql = "UPDATE Country SET country = :name WHERE countryId = :id";
MutationQuery query = session.createMutationQuery(hql);
query.setParameter("name", "Morocco");
query.setParameter("id", 1);
query.executeUpdate();
```

#### Suppression (Delete)

```java
// Méthode 1 : remove()
Transaction tx = session.beginTransaction();
Country country = session.get(Country.class, 1);
session.remove(country);
tx.commit();

// Méthode 2 : HQL
String hql = "DELETE FROM Country WHERE countryId = :id";
MutationQuery query = session.createMutationQuery(hql);
query.setParameter("id", 1);
query.executeUpdate();
```

### Gestion des relations

#### Relation OneToMany (Country → Cities)

```java
// Ajouter une ville à un pays (avec cascading)
Transaction tx = session.beginTransaction();
Country country = session.get(Country.class, 1);
City city = new City("Casablanca");
country.addCity(city); // Méthode helper qui gère la relation bidirectionnelle
session.merge(country); // La ville sera sauvegardée automatiquement (cascade)
tx.commit();
```

#### Lazy Loading vs Eager Loading

```java
// LAZY (par défaut) : Les villes ne sont chargées qu'à l'accès
@OneToMany(fetch = FetchType.LAZY)
private List<City> cities;

// Forcer le chargement
country.getCities().size(); // Initialise la collection

// EAGER : Toutes les villes sont chargées immédiatement
@OneToMany(fetch = FetchType.EAGER)
private List<City> cities;
```

---

## Guide d'utilisation de l'application

## Fonctionnalités disponibles

| # | Fonctionnalité | URL | Description |
|---|---------------|-----|-------------|
| 1 | Lister les pays | `/countries?action=list` | Affiche tous les pays avec possibilité de les modifier ou supprimer |
| 2 | Ajouter un pays | `/countries?action=add` | Formulaire pour créer un nouveau pays |
| 3 | Modifier un pays | `/countries?action=edit&id=X` | Formulaire pré-rempli pour modifier un pays existant |
| 4 | Supprimer un pays | `/countries?action=delete&id=X` | Suppression avec confirmation JavaScript |
| 5 | Voir les villes d'un pays | `/countries?action=view&id=X` | Liste toutes les villes du pays sélectionné |
| 6 | Ajouter une ville | `/cities?action=add&countryId=X` | Ajoute une ville au pays spécifié |
| 7 | Modifier une ville | `/cities?action=edit&id=X` | Permet de changer le nom ou le pays d'une ville |
| 8 | Supprimer une ville | `/cities?action=delete&id=X&countryId=Y` | Supprime une ville avec confirmation |


---

## Concepts Hibernate utilisés

### 1. **Configuration Hibernate**

```xml
<!-- hibernate.cfg.xml -->
<hibernate-configuration>
    <session-factory>
        <!-- Propriétés de connexion -->
        <property name="hibernate.dialect">org.hibernate.dialect.MySQLDialect</property>
        <property name="hibernate.connection.driver_class">com.mysql.cj.jdbc.Driver</property>
        
        <!-- Gestion du schéma -->
        <property name="hibernate.hbm2ddl.auto">update</property>
        
        <!-- Affichage SQL (debug) -->
        <property name="hibernate.show_sql">true</property>
        <property name="hibernate.format_sql">true</property>
        
        <!-- Mapping des entités -->
        <mapping class="tp.domain.Country"/>
        <mapping class="tp.domain.City"/>
    </session-factory>
</hibernate-configuration>
```

### 2. **SessionFactory Singleton**

```java
public class DB {
    private static SessionFactory sessionFactory;
    
    static {
        sessionFactory = new Configuration()
            .configure("hibernate.cfg.xml")
            .buildSessionFactory();
    }
    
    public static Session getSession() {
        return sessionFactory.openSession();
    }
}
```

### 3. **Pattern DAO**

```java
public class CountryDAO {
    private Session session;
    
    public List<Country> get() {
        String hql = "FROM Country c ORDER BY c.country";
        return session.createSelectionQuery(hql, Country.class).list();
    }
    
    public Country get(Integer id) {
        return session.get(Country.class, id);
    }
    
    public boolean add(Country country) {
        Transaction tx = session.beginTransaction();
        session.persist(country);
        tx.commit();
        return true;
    }
}
```

### 4. **HQL (Hibernate Query Language)**

```java
// HQL travaille avec des objets, pas des tables
String hql = "FROM Country c WHERE c.country LIKE :name";

// vs SQL natif
String sql = "SELECT * FROM country WHERE country LIKE ?";
```

### 5. **Cascade et relations**

```java
// CascadeType.ALL : toutes les opérations se propagent
@OneToMany(cascade = CascadeType.ALL)
private List<City> cities;

// Exemple : en supprimant un pays, toutes ses villes sont supprimées
session.remove(country); // Supprime aussi les villes
```

---
