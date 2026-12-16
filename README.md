<div align="center">

# Automated Job Postings Data Pipeline

### End-to-End Analytics Engineering with dbt & DuckDB

[![dbt build & publish](https://github.com/ShivamRajput22/dbt_duckdb_pipline/actions/workflows/dbt_build.yml/badge.svg)](https://github.com/ShivamRajput22/dbt_duckdb_pipline/actions/workflows/dbt_build.yml)

![Python](https://img.shields.io/badge/Python-3.13-3776AB?style=flat-square&logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Analytics-336791?style=flat-square&logo=postgresql&logoColor=white)
![dbt](https://img.shields.io/badge/dbt-Core-FF694B?style=flat-square&logo=dbt&logoColor=white)
![DuckDB](https://img.shields.io/badge/DuckDB-FFF000?style=flat-square&logo=duckdb&logoColor=black)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=flat-square&logo=githubactions&logoColor=white)
![GitHub Pages](https://img.shields.io/badge/GitHub_Pages-222222?style=flat-square&logo=githubpages&logoColor=white)

**~692K Job Postings · 4 Data Models · 3 Data Tests · Automated CI/CD**

[Live Documentation](https://shivamrajput22.github.io/dbt_duckdb_pipline/) •
[Download Warehouse](https://github.com/ShivamRajput22/dbt_duckdb_pipline/releases/download/warehouse/prod.duckdb) •
[Pipeline Status](https://github.com/ShivamRajput22/dbt_duckdb_pipline/actions) •
[Latest Release](https://github.com/ShivamRajput22/dbt_duckdb_pipline/releases/tag/warehouse)

</div>

---

## 01. Project Overview

An automated analytics engineering pipeline that transforms approximately
692,000 job postings into tested, documented and analysis-ready datasets.

Built with **Python, SQL, dbt Core and DuckDB**, the project demonstrates
how to build a reproducible analytical warehouse using open-source
technologies and GitHub Actions.

The pipeline covers the complete data lifecycle, from raw data ingestion
and transformation to automated testing, warehouse publishing and
publicly accessible documentation.

![Pipeline Architecture](img/dbt_pipeline.png)

### Project Highlights

| Metric | Details |
|---|---|
| Dataset Volume | ~692,000 job postings |
| Data Coverage | July 2025 – June 2026 |
| Data Models | 4 |
| Automated Data Tests | 3 |
| Source Format | Apache Parquet |
| Analytical Warehouse | DuckDB |
| Orchestration | GitHub Actions |
| Build Frequency | Every Monday and every push to `main` |
| Documentation | GitHub Pages |
| Warehouse Distribution | GitHub Releases |

---

## 02. Business Problem

Raw job posting datasets contain valuable information about hiring demand,
geographical distribution and remote work opportunities. However, analyzing
raw files repeatedly makes it difficult to maintain consistent business
metrics and reproducible reporting.

This project addresses these challenges by creating a centralized
analytical warehouse with reusable data models and automated validation.

### Business Objectives

- Understand hiring demand across different job roles.
- Monitor monthly changes in job posting volume.
- Identify locations with the highest concentration of opportunities.
- Measure remote work adoption over time.
- Provide consistent datasets for downstream reporting and dashboards.
- Reduce manual effort through automated data processing.

---

## 03. System Architecture

The pipeline follows an ELT approach, using DuckDB to query raw Parquet
files and dbt to manage SQL transformations, dependencies and tests.

```mermaid
flowchart TD
    A[Job Postings Dataset] --> B[Python Data Ingestion]
    B --> C[Raw Parquet Files]
    C --> D[DuckDB]
    D --> E[dbt Core]
    E --> F[Analytical Models]
    F --> G[Data Quality Tests]
    G --> H[Production Warehouse]
    H --> I[GitHub Releases]
    E --> J[dbt Documentation]
    J --> K[GitHub Pages]
    I --> L[SQL Analysis and BI]
    M[GitHub Actions] --> B

    style A fill:#334155,color:#ffffff
    style B fill:#3776AB,color:#ffffff
    style C fill:#475569,color:#ffffff
    style D fill:#FFF000,color:#000000
    style E fill:#FF694B,color:#ffffff
    style F fill:#0F766E,color:#ffffff
    style G fill:#15803D,color:#ffffff
    style H fill:#1D4ED8,color:#ffffff
    style I fill:#24292F,color:#ffffff
    style J fill:#FF694B,color:#ffffff
    style K fill:#24292F,color:#ffffff
    style L fill:#7C3AED,color:#ffffff
    style M fill:#2088FF,color:#ffffff
```

### Architecture Components

| Layer | Technology | Responsibility |
|---|---|---|
| Ingestion | Python | Download and organize source datasets |
| Storage | Apache Parquet | Store raw data in a columnar format |
| Processing | DuckDB | Execute analytical SQL queries |
| Transformation | dbt Core | Build modular analytical models |
| Validation | dbt Tests | Validate data quality |
| Orchestration | GitHub Actions | Automate production builds |
| Distribution | GitHub Releases | Publish the production warehouse |
| Documentation | GitHub Pages | Host interactive data documentation |

---

## 04. Technology Stack

<div align="center">

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![DuckDB](https://img.shields.io/badge/DuckDB-FFF000?style=for-the-badge&logo=duckdb&logoColor=black)
![dbt](https://img.shields.io/badge/dbt-FF694B?style=for-the-badge&logo=dbt&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)

</div>

### Engineering Decisions

| Technology | Why It Was Selected |
|---|---|
| **DuckDB** | Embedded analytical database with native Parquet support and no dedicated database server requirement |
| **dbt Core** | Modular SQL development, dependency management, automated testing and documentation |
| **Python** | Lightweight and reproducible data ingestion |
| **Parquet** | Columnar storage suitable for analytical workloads |
| **GitHub Actions** | Automated builds, scheduled execution and deployment |
| **GitHub Releases** | Distribution of versioned warehouse artifacts |
| **GitHub Pages** | Public hosting for interactive documentation |
| **uv** | Reproducible Python environments and dependency management |

---

## 05. Dataset

The pipeline processes job postings collected across a twelve-month
period, providing a foundation for job market and hiring trend analysis.

| Attribute | Description |
|---|---|
| Dataset | Job Market Postings |
| Approximate Records | 692K |
| Coverage | July 2025 – June 2026 |
| Monthly Source Files | 12 |
| File Format | Parquet |
| Source | Luke Barousse's Analytics Engineering Course |

### Core Data Attributes

| Column | Description |
|---|---|
| `job_id` | Job posting identifier |
| `job_title` | Advertised job title |
| `company_name` | Hiring organization |
| `job_location` | Advertised job location |
| `job_via` | Job advertising platform |
| `job_schedule_type` | Employment schedule |
| `job_work_from_home` | Remote work indicator |
| `search_date` | Data collection date |
| `search_term` | Job role search category |

[Explore Source Dataset](https://github.com/lukebarousse/dbt_Analytics_Engineering_Course/releases/tag/dataset-v1)

---

## 06. Data Modeling

The transformation layer consists of four interconnected dbt models.
Each model has a defined analytical purpose and is managed through
version-controlled SQL.

### Model Catalog

| Model | Layer | Business Purpose |
|---|---|---|
| [job_postings](analytics/models/job_postings.sql) | Foundation | Provides cleaned job posting records |
| [jobs_per_month](analytics/models/jobs_per_month.sql) | Analytics | Measures monthly demand by job role |
| [top_locations](analytics/models/top_locations.sql) | Analytics | Identifies the ten locations with the highest posting volumes |
| [monthly_summary](analytics/models/monthly_summary.sql) | Analytics | Tracks monthly posting totals and remote work percentages |

### Analytical Metrics

| Metric | Definition |
|---|---|
| Total Job Postings | Number of job posting records |
| Monthly Hiring Demand | Job postings grouped by collection month |
| Role-Based Demand | Posting volume grouped by job search category |
| Remote Job Postings | Records flagged as work-from-home opportunities |
| Remote Work Percentage | Remote postings divided by total postings, multiplied by 100 |
| Location Ranking | Locations ranked by posting volume |

### Data Lineage

The dbt Directed Acyclic Graph (DAG) provides visibility into how raw
source data flows through the transformation layer and into downstream
analytical models.

![Data Lineage DAG](img/dag_pipeline.png)

**[Explore Interactive Data Lineage →](https://shivamrajput22.github.io/dbt_duckdb_pipline/#!/overview)**

---

## 07. Data Quality and Governance

Data validation is integrated into the transformation process using
dbt's testing framework.

The production workflow executes model builds and data tests before
publishing the warehouse. A failed build prevents the subsequent
warehouse publishing step from running.

### Implemented Practices

- Automated data quality testing.
- Source and model documentation.
- Column-level metadata.
- Dependency management through dbt references.
- Version-controlled SQL transformations.
- Separate development and production database configurations.
- Reproducible builds using locked dependencies.

| Quality Component | Implementation |
|---|---|
| Automated Tests | 3 dbt data tests |
| Model Documentation | YAML-based definitions |
| Data Lineage | dbt DAG |
| Dependency Management | dbt `ref()` and `source()` |
| Version Control | Git and GitHub |
| Build Validation | GitHub Actions |

[View Data Quality Configuration](analytics/models/schema.yml)

---

## 08. CI/CD and Pipeline Automation

[![dbt build & publish](https://github.com/ShivamRajput22/dbt_duckdb_pipline/actions/workflows/dbt_build.yml/badge.svg)](https://github.com/ShivamRajput22/dbt_duckdb_pipline/actions/workflows/dbt_build.yml)

The production pipeline is orchestrated through GitHub Actions,
automating dependency installation, source data ingestion,
transformation, testing and warehouse publishing.

### Workflow Triggers

| Trigger | Execution |
|---|---|
| Code Changes | Every push to `main` |
| Scheduled Execution | Every Monday at 06:17 UTC |
| Manual Execution | GitHub Actions workflow dispatch |

### Production Workflow

```mermaid
flowchart LR
    A[Trigger] --> B[Checkout]
    B --> C[Install Dependencies]
    C --> D[Download Data]
    D --> E[dbt Build]
    E --> F{Build and Tests Pass?}
    F -->|Yes| G[Publish Warehouse]
    F -->|No| H[Stop Pipeline]

    style A fill:#2088FF,color:#ffffff
    style E fill:#FF694B,color:#ffffff
    style F fill:#475569,color:#ffffff
    style G fill:#15803D,color:#ffffff
    style H fill:#DC2626,color:#ffffff
```

The workflow rebuilds the warehouse from the configured source dataset.
After a successful build, the production database is uploaded to the
`warehouse` GitHub Release.

| Deployment Component | Destination |
|---|---|
| Production Warehouse | GitHub Releases |
| Database Artifact | `prod.duckdb` |
| Documentation | GitHub Pages |
| Workflow Configuration | `.github/workflows/dbt_build.yml` |

- [View Workflow Configuration](.github/workflows/dbt_build.yml)
- [Monitor Pipeline Executions](https://github.com/ShivamRajput22/dbt_duckdb_pipline/actions)
- [Access Production Release](https://github.com/ShivamRajput22/dbt_duckdb_pipline/releases/tag/warehouse)

---

## 09. Access the Production Warehouse

The published DuckDB warehouse is publicly accessible and can be queried
directly over HTTPS using DuckDB's HTTPFS extension.

No repository cloning or local pipeline execution is required to
explore the published warehouse.

### Connect Using DuckDB

Open the DuckDB CLI.

```bash
duckdb
```

Execute the following commands inside DuckDB.

```sql
INSTALL httpfs;
LOAD httpfs;

ATTACH 'https://github.com/ShivamRajput22/dbt_duckdb_pipline/releases/download/warehouse/prod.duckdb'
AS jobs (READ_ONLY);

USE jobs;

SHOW ALL TABLES;
```

### Direct Download

[![Download DuckDB](https://img.shields.io/badge/Download-Production_Warehouse-15803D?style=for-the-badge&logo=duckdb&logoColor=white)](https://github.com/ShivamRajput22/dbt_duckdb_pipline/releases/download/warehouse/prod.duckdb)

---

## 10. Interactive Documentation

The project includes publicly accessible dbt documentation hosted
through GitHub Pages.

The documentation provides access to:

- Interactive data lineage.
- Model and source definitions.
- Column-level descriptions.
- SQL transformation logic.
- Model dependencies.
- Data quality tests.

Documentation is generated separately using dbt's static documentation
feature and published from the repository's `docs` directory.

[![View Documentation](https://img.shields.io/badge/Explore-Live_dbt_Documentation-FF694B?style=for-the-badge&logo=dbt&logoColor=white)](https://shivamrajput22.github.io/dbt_duckdb_pipline/)

---

## 11. Project Structure

```text
dbt_duckdb_pipline/
│
├── .github/
│   └── workflows/
│       └── dbt_build.yml          # Production CI/CD workflow
│
├── analytics/
│   ├── analyses/                  # Analytical SQL
│   ├── ci/
│   │   └── profiles.yml           # Environment configuration
│   ├── macros/                    # Reusable dbt macros
│   ├── models/
│   │   ├── job_postings.sql       # Foundation model
│   │   ├── jobs_per_month.sql     # Monthly role demand
│   │   ├── top_locations.sql      # Location rankings
│   │   ├── monthly_summary.sql    # Monthly business metrics
│   │   └── schema.yml             # Tests and documentation
│   ├── seeds/
│   ├── snapshots/
│   ├── tests/
│   └── dbt_project.yml            # dbt project configuration
│
├── data/                          # Generated locally
│   ├── raw/                       # Source Parquet files
│   ├── dev.duckdb                 # Development warehouse
│   └── prod.duckdb                # Production warehouse
│
├── docs/                          # Published dbt documentation
│   ├── index.html
│   └── .nojekyll
│
├── img/                           # Architecture and lineage diagrams
│   ├── dbt_pipeline.png
│   └── dag_pipeline.png
│
├── scripts/
│   └── download_data.py           # Data ingestion script
│
├── pyproject.toml                 # Project dependencies
├── uv.lock                        # Locked dependency versions
├── .gitignore
└── README.md
```

---

## 12. Getting Started

### Prerequisites

| Tool | Installation |
|---|---|
| Python 3.13 | [Download](https://www.python.org/downloads/) |
| Git | [Download](https://git-scm.com/downloads) |
| uv | [Installation Guide](https://docs.astral.sh/uv/getting-started/installation/) |
| DuckDB CLI | [Download](https://duckdb.org/install/) |

### Clone the Repository

```bash
git clone https://github.com/ShivamRajput22/dbt_duckdb_pipline.git
cd dbt_duckdb_pipline
```

### Install Dependencies

```bash
uv sync --locked
```

### Download Source Data

```bash
uv run python scripts/download_data.py
```

### Build the Development Warehouse

```bash
cd analytics

uv run dbt debug --profiles-dir ci --target dev

uv run dbt build --profiles-dir ci --target dev
```

### Run Data Quality Tests

```bash
uv run dbt test --profiles-dir ci --target dev
```

### Generate and Serve Documentation

```bash
uv run dbt docs generate --profiles-dir ci --target dev

uv run dbt docs serve --profiles-dir ci --target dev
```

Open [localhost:8080](http://localhost:8080) to explore the documentation.

### Build the Production Warehouse

```bash
uv run dbt build --profiles-dir ci --target prod
```

---

## 13. Engineering Outcomes

This project demonstrates the implementation of a complete analytics
engineering workflow using open-source technologies.

| Area | Delivered Outcome |
|---|---|
| Data Ingestion | Reproducible Python-based dataset downloads |
| Data Transformation | Four modular SQL models |
| Data Quality | Three automated dbt data tests |
| Data Modeling | Reusable analytical datasets |
| Automation | Scheduled and event-driven production builds |
| Deployment | Publicly accessible DuckDB warehouse |
| Documentation | Interactive data catalog and lineage |
| Reproducibility | Locked dependencies and environment configuration |

---

## 14. Project Roadmap

### Completed

- [x] Python-based data ingestion
- [x] DuckDB analytical warehouse
- [x] Modular dbt transformations
- [x] Automated data quality testing
- [x] Data lineage and documentation
- [x] GitHub Actions CI/CD pipeline
- [x] Scheduled production builds
- [x] GitHub Releases warehouse publishing
- [x] GitHub Pages documentation deployment
- [x] Remote warehouse connectivity

### Planned Enhancements

- [ ] Automated documentation deployment through GitHub Actions
- [ ] Incremental data processing
- [ ] Staging, intermediate and mart model layers
- [ ] Source freshness monitoring
- [ ] Expanded data quality and reconciliation tests
- [ ] Job skills demand analysis
- [ ] Power BI dashboard integration
- [ ] Pipeline failure alerts and monitoring

---

## 15. Acknowledgements

This project was developed as part of my analytics engineering learning
journey, following Luke Barousse's dbt Analytics Engineering Course.

The course provided the dataset, reference architecture and foundational
learning materials used in this implementation.

### References

- [Luke Barousse](https://github.com/lukebarousse)
- [dbt Analytics Engineering Course](https://github.com/lukebarousse/dbt_Analytics_Engineering_Course)
- [dbt Developer Documentation](https://docs.getdbt.com/)
- [DuckDB Documentation](https://duckdb.org/docs/)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)

---

## Author

### Shivam Rajput

**Data Engineering | Analytics Engineering | SQL | Python**

Building automated data pipelines, analytical warehouses and
reproducible data transformation workflows.

[![GitHub](https://img.shields.io/badge/GitHub-ShivamRajput22-181717?style=for-the-badge&logo=github)](https://github.com/ShivamRajput22)

---

<div align="center">

**Built with Python, SQL, dbt Core and DuckDB**

[Documentation](https://shivamrajput22.github.io/dbt_duckdb_pipline/) ·
[Warehouse](https://github.com/ShivamRajput22/dbt_duckdb_pipline/releases/tag/warehouse) ·
[GitHub Actions](https://github.com/ShivamRajput22/dbt_duckdb_pipline/actions)

</div>
