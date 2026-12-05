# Control Testing Workpaper and Issue Tracker

![Python 3.12](https://img.shields.io/badge/Python-3.12-177e89?style=flat) ![SQL SQLite](https://img.shields.io/badge/SQL-SQLite-177e89?style=flat) [![Portfolio checks](https://github.com/deepmittal0/control-testing-workpaper-and-issue-tracker/actions/workflows/portfolio.yml/badge.svg)](https://github.com/deepmittal0/control-testing-workpaper-and-issue-tracker/actions/workflows/portfolio.yml)

Summarizes control-test samples, counts exceptions and compares failure rates across controls.

## Business impact

Measured on the bundled synthetic fixture. These figures describe the example workload.

| Metric | Sample result |
|---|---:|
| Items tested | 45 |
| Exceptions | 3 |
| Issues over 30 days | 1 |

C03 has the oldest open issue. The fixed sample sizes demonstrate evidence logging and do not establish audit assurance.

## Architecture

```mermaid
flowchart TD
    A["Control observations · CSV"] --> B["Typed SQLite table"]
    B --> C["Internal Controls rules"]
    C --> D["Decision rows"]
    C --> E["Three aggregate KPIs"]
    D --> F["Report view"]
    E --> F
```

## Features

- Inspect [input definitions](docs/data-dictionary.md) and change the [synthetic data](data/observations.csv).
- Trace a decision through the [query](sql/report.sql) and [metric formulas](docs/interpretation.md).
- Export report rows as CSV for downstream analysis.
- [docs/workpaper.md](docs/workpaper.md)

## Tech stack

Python 3.12 · SQLite 3.37+ (STRICT tables). The main report uses the Python standard library.

## Screenshots and demo

![Measured sample results for Control Testing Workpaper and Issue Tracker](assets/report-view.png)

[Open the HTML dashboard source](docs/dashboard.html) · [Original illustrated walkthrough](https://github.com/deepmittal0/control-testing-workpaper-and-issue-tracker/blob/project-improvements/example/walkthrough.mp4)


## Quick start

From the repository root, with Python 3.12 installed:

```sh
python report.py
python report.py --input data/observations.csv --csv
```

Open `docs/dashboard.html` in a browser for the bundled sample view. The live CLI recalculates every time it runs.

## Sample output

First decision row. [Full output](docs/sample-output.json).

```json
{
  "control": "C03",
  "owner": "Ops",
  "tested": 10,
  "exceptions": 1,
  "exception_pct": 10.0,
  "age_days": 37,
  "evidence": "WP-03"
}
```

## Folder tree

```text
.github/
.gitignore
.pre-commit-config.yaml
assets/
data/
docs/
example/
portfolio-metadata.json
report.py
requirements-dev.txt
sql/
tests/
```

## Tests

```sh
python -m pip install -r requirements-dev.txt
python -m pytest --cov=report --cov-fail-under=60
```

The coverage gate applies to the reporting module. The reference fixture, CSV export, JSON output, malformed header and empty input are tested.


## Roadmap

Validate the decision rule on a larger authorised sample, record failure cases, and measure the effect on the decision described above.

## Author and contact

Deep Mittal · Bengaluru · [GitHub](https://github.com/deepmittal0) · [LinkedIn](https://www.linkedin.com/in/deepmittal0/) · [Email](mailto:itsdeepmittal@gmail.com)
