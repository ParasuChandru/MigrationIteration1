# MigrationIteration1

Robot Framework migration bootstrap for the legacy Java Selenium Guidewire PolicyCenter smoke flow.

## Target Stack
- Robot Framework
- SeleniumLibrary
- Python
- YAML

## Scope in Iteration 1+
- PolicyCenter smoke flow migration skeleton
- YAML-based execution and test data
- Python support libraries for config, data loading, authentication, and legacy parsing
- Page resources and keyword resources for the discovered motor policy flow

## Structure
```text
MigrationIteration1/
├── tests/
├── resources/
│   ├── pages/
│   ├── keywords/
│   └── locators/
├── libraries/
├── data/
│   └── yaml/
├── config/
├── reports/
└── results/
```

## Setup
```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Secrets and Credentials
Option 1: Environment variables
- `PC_USERNAME`
- `PC_PASSWORD`
- `DB_USERNAME`
- `DB_PASSWORD`

Option 2: Local non-committed secrets file
- copy `config/secrets.local.template.yaml`
- create `config/secrets.local.yaml`
- populate local credentials

`config/secrets.local.yaml` should not be committed.

## Execution Configuration
Execution behavior is controlled via `config/execution.yaml`, including:
- browser
- implicit wait
- close browser on teardown
- window maximize

## Execute
```bash
robot -d results tests
```

Parallel execution can be enabled with:
```bash
pabot --processes 4 --outputdir results tests/
```

## Notes
- This iteration preserves locator values exactly where extracted.
- Real credentials must not be committed.
- Some legacy helper behavior remains transitional and is documented in analysis artifacts.
- Windows AutoIT authentication is not fully migrated; only a transition hook exists.
