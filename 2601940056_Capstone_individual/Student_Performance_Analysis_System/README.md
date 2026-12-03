# Student Performance Analysis & Management System

ADBMS capstone implementation: MySQL relational database, MongoDB feedback collection, Python + Streamlit dashboard.

## Faculty requirements covered
- MySQL as the main relational database
- MongoDB for student feedback
- Eight relational tables, relationships, sample data and SQL queries
- Index creation and a before/after query benchmark
- Dashboard and academic reports

## Setup (Windows / VS Code)
1. Install Python 3.10+, MySQL Server 8+, and MongoDB Community Server or Atlas.
2. Open this folder in VS Code and run:
   ```powershell
   py -m venv .venv
   .venv\Scripts\activate
   py -m pip install -r requirements.txt
   ```
3. In MySQL Workbench execute `database/01_schema.sql`, then `database/02_seed_data.sql`.
4. Copy `.env.example` to `.env` and enter your own MySQL password and MongoDB URI.
5. Start the app: `py -m streamlit run app/main.py`
6. Open the local URL printed by Streamlit (normally http://localhost:8501).

## Index demonstration
Run `py scripts/benchmark_indexes.py` before applying `database/04_indexes.sql`. Apply the index script in Workbench and run the benchmark again. Keep the machine and data identical. The included sample is small, so use more records for a meaningful comparison.

All included student records are fictional. The sample pass threshold is 40/100 and attendance warning threshold is 75%; adjust if your faculty specifies different rules. Never share or commit your `.env` credentials.
