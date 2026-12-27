# Reconciliation Break Analysis — Excel, SQL and Operations

## Project overview
This project demonstrates a basic post-trade reconciliation process by comparing an internal trade ledger with a fictional counterparty statement. It identifies records that match and records that need investigation.

**All names, trade references, quantities, prices and dates are fictional training data. No real client or employer information is included.**

## Business objective
An operations analyst compares two sources to confirm that trade details agree. Differences may arise from missing records, duplicate entries, incorrect quantities, incorrect prices or timing differences. Each break should be investigated, assigned, tracked and closed with evidence.

## Files in this project
- `data/internal_ledger.csv` — sample internal trade records
- `data/counterparty_statement.csv` — sample external / counterparty records
- `sql/reconciliation.sql` — SQL queries for matching and break identification
- `analysis/reconciliation_analysis.py` — Python standard-library script to compare the CSV files and create a break report
- `docs/break_log_template.csv` — template for recording investigation and resolution

## Reconciliation approach
1. Load both source files and preserve the original records.
2. Validate required fields and identify duplicate trade references in each source.
3. Match records using the trade reference.
4. Compare key economics: security, side, quantity, price and trade date.
5. Classify unmatched records and field-level differences.
6. Record the break, investigate the source, assign an owner and escalate where needed.
7. Close the break only after the discrepancy is resolved and supporting evidence is retained.

## Sample data — expected observations
The sample data intentionally contains several scenarios:
- A trade that matches in both sources.
- A quantity mismatch.
- A price mismatch.
- A trade present only in the internal ledger.
- A trade present only in the counterparty statement.
- A duplicate trade reference in the counterparty statement.

The script reports these differences; it does not automatically change either source file or decide which source is correct.

## Run the Python analysis
From this project folder, run:

```bash
python3 analysis/reconciliation_analysis.py
```

The script writes `analysis/break_report.csv`. It uses only Python's standard library.

## Excel practice
You can also open both CSV files in Excel:
1. Format each data range as a table.
2. Use XLOOKUP on `trade_ref` to bring counterparty values beside internal values.
3. Compare quantity, price, security, side and trade date.
4. Use conditional formatting to highlight differences.
5. Create a PivotTable by break type and status to summarise the exceptions.

Example formula, assuming the counterparty table is named `Counterparty`:

```excel
=XLOOKUP([@trade_ref],Counterparty[trade_ref],Counterparty[quantity],"Not Found")
```

## Key controls and interview points
- Use a stable matching key and validate its uniqueness.
- Do not treat every unmatched item as an error; check timing, cut-offs and source coverage.
- Never silently overwrite source data to eliminate a break.
- Record break type, owner, ageing, investigation notes and evidence.
- Apply approved correction, escalation and maker-checker procedures where required.
- Protect confidential information and retain an audit trail.

## Interview explanation
“I built a sample reconciliation analysis using two fictional trade files representing an internal ledger and a counterparty statement. I compared trade references and key trade details such as security, side, quantity, price and date. I used SQL and Python to identify unmatched records, duplicates and field-level differences, then created a break log to support investigation and tracking. The project helped me understand why accurate reconciliation, exception management and audit trails are important in securities operations.”

## Scope and limitations
This is a learning exercise, not a production reconciliation system. Real processes require agreed source-of-truth rules, market-specific calendars, tolerance thresholds, cut-off handling, access controls, approvals and validated operational procedures.
