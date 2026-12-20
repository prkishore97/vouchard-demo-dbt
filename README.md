# vouchard-demo-dbt

Realistic **DuckDB** dbt project (~67,200 rows across 6 seeds, 18 models, and fragmented YAML docs) built to test **Vouchard** (`vouchard >= 0.1.7`) end-to-end.

## Quickstart

```bash
python3 -m venv .venv && source .venv/bin/activate
pip install dbt-duckdb vouchard

# 1. Generate ~67k synthetic rows & run dbt
python scripts/generate_data.py
dbt seed --profiles-dir .
dbt run --profiles-dir .
dbt test --profiles-dir .
dbt docs generate --profiles-dir .

# 2. Run Vouchard
vow init --paths models,docs
vow ingest
vow lint claims --manifest target/manifest.json

# 3. (Optional) Sync into local Vouchard Postgres + Dashboard (http://localhost:3001)
./scripts/sync_local_postgres.sh
```
