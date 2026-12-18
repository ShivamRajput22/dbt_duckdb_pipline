
<div align="center">

# Job Market Analytics Pipeline

### Automated ELT Pipeline & Analytical Warehouse with dbt and DuckDB

[![Pipeline Status](https://github.com/ShivamRajput22/Job-market-analytics-pipeline/actions/workflows/dbt_build.yml/badge.svg)](https://github.com/ShivamRajput22/Job-market-analytics-pipeline/actions/workflows/dbt_build.yml)
![Python](https://img.shields.io/badge/Python-3.13-3776AB?style=flat-square&logo=python&logoColor=white)
![dbt](https://img.shields.io/badge/dbt-Core-FF694B?style=flat-square&logo=dbt&logoColor=white)
![DuckDB](https://img.shields.io/badge/DuckDB-FFF000?style=flat-square&logo=duckdb&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-Analytics-336791?style=flat-square)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-CI/CD-2088FF?style=flat-square&logo=githubactions&logoColor=white)

**~692K Job Postings · 12 Months of Data · 4 Analytical Models · Automated CI/CD**

[Live Documentation](https://shivamrajput22.github.io/Job-market-analytics-pipeline/) ·
[Production Warehouse](https://github.com/ShivamRajput22/Job-market-analytics-pipeline/releases/download/warehouse/prod.duckdb) ·
[Pipeline Monitoring](https://github.com/ShivamRajput22/Job-market-analytics-pipeline/actions)

</div>

---

## Overview

An end-to-end analytics engineering pipeline that transforms approximately **692,000 job postings** into validated, documented and analytics-ready datasets using Python, SQL, dbt Core and DuckDB.

Designed with reproducibility, data quality and automated deployment in mind, the pipeline delivers a structured analytical warehouse for job market intelligence and downstream data science applications.

**Key capabilities:**

- Automated data ingestion and SQL-based transformations.
- Analysis of hiring demand, geographic distribution and remote work trends.
- Integrated data quality testing, documentation and model lineage.
- Automated warehouse deployment through GitHub Actions.

## System Architecture

![Pipeline Architecture](img/dbt_pipeline.png)

| Layer | Technology |
|---|---|
| Data Ingestion | Python |
| Columnar Storage | Apache Parquet |
| Analytical Warehouse | DuckDB |
| Data Transformation | dbt Core, SQL |
| Data Quality | dbt Tests |
| CI/CD | GitHub Actions |
| Deployment | GitHub Releases, GitHub Pages |
| Dependency Management | uv |

## Dataset & Analytical Models

The pipeline processes 12 monthly Parquet datasets covering **July 2025 to June 2026**, with approximately 692,000 job postings.

| Model | Analytical Purpose |
|---|---|
| [`job_postings`](analytics/models/job_postings.sql) | Cleaned and standardised job posting data |
| [`jobs_per_month`](analytics/models/jobs_per_month.sql) | Monthly hiring demand across job roles |
| [`top_locations`](analytics/models/top_locations.sql) | Top 10 locations by job posting volume |
| [`monthly_summary`](analytics/models/monthly_summary.sql) | Monthly job market activity and remote work trends |

![Data Lineage](img/dag_pipeline.png)

[Explore Interactive Data Lineage](https://shivamrajput22.github.io/Job-market-analytics-pipeline/#!/overview)

**Data source:** [Job Postings Dataset](https://github.com/lukebarousse/dbt_Analytics_Engineering_Course/releases/tag/dataset-v1)

The source also includes job skills data, currently outside the scope of the transformation models.

## Data Quality & CI/CD

The pipeline incorporates automated testing and deployment practices to maintain reliable and reproducible analytical outputs.

- Three automated dbt data quality tests.
- Documented model dependencies and column-level metadata.
- Isolated development and production configurations.
- Scheduled weekly builds, push-based execution and manual triggers.
- Production warehouse publication gated by successful dbt builds.

[CI/CD Workflow](.github/workflows/dbt_build.yml) ·
[Data Quality Tests](analytics/models/schema.yml)

## Query the Production Warehouse

Access the published analytical warehouse directly through DuckDB without cloning the repository.

```sql
INSTALL httpfs;
LOAD httpfs;

ATTACH 'https://github.com/ShivamRajput22/Job-market-analytics-pipeline/releases/download/warehouse/prod.duckdb'
AS jobs (READ_ONLY);

USE jobs;

SELECT *
FROM monthly_summary
ORDER BY month;
```

Materialised analytical tables are independently queryable. The `job_postings` view requires access to the underlying Parquet files.

## Getting Started

**Prerequisites:** Python 3.13, Git and uv.

```bash
git clone https://github.com/ShivamRajput22/Job-market-analytics-pipeline.git
cd Job-market-analytics-pipeline

uv sync --locked
uv run python scripts/download_data.py

cd analytics
uv run dbt build --profiles-dir ci --target dev
```

Generate and explore dbt documentation locally:

```bash
uv run dbt docs generate --profiles-dir ci --target dev
uv run dbt docs serve --profiles-dir ci --target dev
```

---

## Author

**Shivam Rajput - Data Scientist | AI/ML Engineer**

Building scalable data pipelines, machine learning solutions and intelligent automation systems.

**Technical Expertise:** Python · SQL · Data Engineering · Machine Learning · Deep Learning · AI Automation

[![GitHub](https://img.shields.io/badge/GitHub-ShivamRajput22-181717?style=for-the-badge&logo=github)](https://github.com/ShivamRajput22)

