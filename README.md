# 📊 SQL Data Analytics & Reporting Project

Bienvenue sur le repository **`Data_analytics_sql`** !

Ce projet est la **suite directe** du repository **[Sql-Data-Warehouse](https://github.com/BadrM0urafiq/Sql-Data-Warehouse)**. À partir des vues **Gold Layer** (modèle en étoile prêt pour l'analyse) construites dans la première partie, il met en œuvre une démarche complète d'**analyse exploratoire (EDA)**, d'**analyses SQL avancées** et de **reporting métier** pour répondre à des problématiques business concrètes.

[![Base de données - Sql-Data-Warehouse](https://img.shields.io/badge/Database-Sql--Data--Warehouse-blue?style=for-the-badge&logo=github)](https://github.com/BadrM0urafiq/Sql-Data-Warehouse)

---

## 🔗 Prérequis : Base de données (Gold Layer)

Les requêtes de ce repository s'appuient sur la base de données et les vues analytiques de la **Gold Layer** créées dans le premier projet :

👉 **[Accéder au repository Sql-Data-Warehouse](https://github.com/BadrM0urafiq/Sql-Data-Warehouse)**

Si tu ne disposes pas encore de la base de données sur ton instance SQL Server, clone et exécute d'abord les scripts de **`Sql-Data-Warehouse`** (couches *Bronze → Silver → Gold*) pour générer l'environnement et les vues nécessaires avant de lancer les analyses ci-dessous.

---

## 📂 Structure du projet

```text
Data_analytics_sql/
├── Scripts/
│   ├── database_exploration.sql
│   ├── dimensions_exploration.sql
│   ├── date_range_exploration.sql
│   ├── measures_exploration.sql
│   ├── magnitude_analysis.sql
│   ├── ranking_analysis.sql
│   ├── change_over_time_analysis.sql
│   ├── cumulative_analysis.sql
│   ├── performance_analysis.sql
│   ├── part_to_whole_analysis.sql
│   ├── data_segmentation.sql
│   ├── report_customers.sql
│   └── report_products.sql
├── LICENSE
└── README.md
```

---

## 📖 Project Overview & Scripts

Les 13 scripts du dossier `Scripts/` suivent une progression analytique structurée en trois étapes :

### 1. Exploration des données (EDA)
Compréhension de la structure, du périmètre temporel et des ordres de grandeur :
- `database_exploration.sql` : Exploration des schémas, tables/vues et colonnes disponibles dans la base de données.
- `dimensions_exploration.sql` : Analyse des valeurs distinctes des dimensions pour comprendre les axes d'analyse métier.
- `date_range_exploration.sql` : Identification des plages de dates couvertes (historique disponible, premières et dernières activités).
- `measures_exploration.sql` : Calcul des indicateurs globaux clés (KPI principaux de vente, volumes, clients, produits).
- `magnitude_analysis.sql` : Comparaison des volumes et des performances selon les différentes dimensions (catégories, segments, zones, etc.).
- `ranking_analysis.sql` : Classement des meilleurs et des moins performants (*Top / Bottom* produits, clients, etc.).

### 2. Analyses SQL avancées (Advanced Analytics)
Extraction de tendances, dynamiques temporelles et segmentations métier :
- `change_over_time_analysis.sql` : Suivi de l'évolution des métriques dans le temps (tendances et variations périodiques).
- `cumulative_analysis.sql` : Calcul de cumuls progressifs (*running totals*) et de tendances lissées (ex. moyennes mobiles).
- `performance_analysis.sql` : Comparaison des performances actuelles par rapport à une référence (moyenne, période précédente).
- `part_to_whole_analysis.sql` : Mesure de la contribution relative de chaque catégorie ou segment au total global.
- `data_segmentation.sql` : Segmentation des entités métier (clients, produits) selon des critères et tranches définis.

### 3. Rapports métier (Business Reporting)
Consolidation des analyses sous forme de vues/requêtes prêtes pour le reporting et la BI :
- `report_customers.sql` : Rapport analytique consolidé centré sur les clients (profil, segmentation et indicateurs clés).
- `report_products.sql` : Rapport analytique consolidé centré sur les produits (performance commerciale, segmentation et KPI).

---

## 🎯 Compétences & profils ciblés

Ce repository est conçu pour les professionnels, recruteurs et étudiants souhaitant mettre en avant ou approfondir leurs compétences dans les domaines suivants :

- **Data Analysis & Exploratory Data Analysis (EDA)**
- **SQL Analytics Development (T-SQL avancé : agrégations, CTE, fonctions de fenêtrage)**
- **Customer & Product Analytics**
- **KPI Design & Business Reporting**
- **Data Storytelling & préparation de données pour la BI**

---

## 🛠️ Stack technique & outils

- **SGBD / Base de données** : SQL Server
- **Conteneurisation** : Docker
- **Environnement de développement** : VS Code
- **Langage** : SQL (T-SQL)
- **Source de données** : Vues **Gold Layer** issues de [Sql-Data-Warehouse](https://github.com/BadrM0urafiq/Sql-Data-Warehouse)

---

## 🚀 Mise en place rapide

1. **Déployer la base de données** (si ce n'est pas déjà fait) en suivant les instructions du repository [Sql-Data-Warehouse](https://github.com/BadrM0urafiq/Sql-Data-Warehouse).
2. **Cloner ce repository** *(adapte l'URL si le nom exact sur GitHub diffère)* :
   ```bash
   git clone [https://github.com/b0deweb/Data_analytics_sql.git](https://github.com/BadrM0urafiq/Data_analytics_sql.git)
   ```
3. **Démarrer SQL Server** dans un conteneur **Docker** et ouvrir le projet dans **VS Code** (connecté à ton instance via l'extension SQL Server / MSSQL).
4. **Exécuter les scripts** dans `Scripts/` selon la progression recommandée :
   - Exploration (`database_exploration` → `ranking_analysis`)
   - Analyses avancées (`change_over_time_analysis` → `data_segmentation`)
   - Rapports consolidés (`report_customers.sql`, `report_products.sql`)

---

## 📄 Licence

Ce projet est distribué sous la licence indiquée dans le fichier [`LICENSE`](./LICENSE).

---

## 👤 About Me

Je suis **Badr Mourafiq**, **Data Analyst** titulaire d'un **Bac +5 en Big Data & AI** et passionné par le monde des données.

Curieux et orienté impact métier, j'aime transformer des données brutes en informations fiables, en KPI clairs et en insights actionnables pour guider la prise de décision. Je m'appuie sur **SQL**, **Python** (**Pandas**, **NumPy**, **Polars**), **Databricks**, ainsi que des outils de BI et de visualisation comme **Power BI** et **Tableau**. J'intègre également l'**IA** au service de l'analyse de données — notamment l'**analyse prédictive**, le **forecasting**, la **détection d'anomalies**, la **segmentation client** et l'**IA générative** (Text-to-SQL, analyse de sentiments, automatisation d'insights) — afin d'aller au-delà du reporting descriptif et d'anticiper les tendances. Ce projet illustre ma rigueur sur la qualité des données et ma capacité à structurer l'information en amont pour produire des analyses décisionnelles fiables.

- **Data Analysis & BI** : Power BI, Tableau, KPI & Reporting, Storytelling, Analyse exploratoire (EDA)
- **Langages & Plateformes Data** : SQL, Python (Pandas, NumPy, Polars), Databricks, SQL Server, Docker
- **IA appliquée à la Data Analysis** : Analyse prédictive & Forecasting, Détection d'anomalies, Segmentation client, NLP & Analyse de sentiments, IA générative (Text-to-SQL, automatisation d'insights)

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/badr-mourafiq)
[![Notion](https://img.shields.io/badge/Notion-000000?style=for-the-badge&logo=notion&logoColor=white)](https://beneficial-arrow-dca.notion.site/Data-Warehouse-Project-439a8471ecb98080a23fe061d4303332?source=copy_link)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/BadrM0urafiq)
[![Email](https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:mourafiqbadr@gmail.com)

---

⭐ Si ce projet t'est utile ou t'inspire, n'hésite pas à laisser une étoile sur le repository !
