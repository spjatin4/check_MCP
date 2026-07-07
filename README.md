# bank-data-models (demo)

Sample dbt project used to demonstrate a CI/CD flow for data model changes landing in Snowflake, paired with Decube for governance visibility.

This is a **demo repository** built for prospect walkthroughs. It is not connected to a real warehouse and contains no real credentials or customer data. All models are illustrative and mirror a generic retail banking schema (customers, accounts, transactions).

## What this shows

1. An analytics engineer opens a PR changing a dbt model (for example, adding a column to `agg_transaction_summary`).
2. GitHub Actions runs `dbt build` against a Snowflake target on merge to `main`.
3. The model change lands in Snowflake.
4. Decube picks up the schema change automatically via metadata scanning, flags it against downstream lineage (dashboards, other models), and can raise a governance alert if the change breaks a contract or an ungoverned column reaches a regulated dataset.

## Structure

```
models/
  staging/          # Bronze/raw-adjacent cleaning models
    stg_customers.sql
    stg_accounts.sql
    stg_transactions.sql
  marts/            # Gold-layer aggregates
    agg_transaction_summary.sql
    schema.yml       # tests: not_null, unique, accepted_values, relationships
.github/workflows/
  dbt_ci.yml         # CI job: install deps, dbt build, (optional) dbt docs generate
dbt_project.yml
profiles.yml.example # placeholder only — real creds live in CI secrets, never in repo
```

## Running the demo

1. Push this repo to GitHub.
2. Add the following repository secrets (Settings → Secrets and variables → Actions):
   - `SNOWFLAKE_ACCOUNT`
   - `SNOWFLAKE_USER`
   - `SNOWFLAKE_PASSWORD` (or key pair auth — recommended over password for a real environment)
   - `SNOWFLAKE_ROLE`
   - `SNOWFLAKE_DATABASE`
   - `SNOWFLAKE_WAREHOUSE`
   - `SNOWFLAKE_SCHEMA`
3. Open a PR that edits `models/marts/agg_transaction_summary.sql` (e.g. add a column).
4. Merge to `main` and watch the Action run `dbt build`.
5. In Decube, show the asset picking up the new column and the lineage/impact view updating.

## Note for the sales conversation

The interesting part for prospects isn't the CI pipeline itself — it's what happens *after* the push: does anything catch the change before it breaks a downstream report or violates a data contract? That's the Decube hook.
