#!/usr/bin/env python3
"""Compare fictional internal and counterparty trade CSV files.

Run from the reconciliation-break-analysis folder:
    python3 analysis/reconciliation_analysis.py

Uses only the Python standard library. It never changes source files.
"""
import csv
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
INTERNAL_FILE = ROOT / "data" / "internal_ledger.csv"
COUNTERPARTY_FILE = ROOT / "data" / "counterparty_statement.csv"
OUTPUT_FILE = ROOT / "analysis" / "break_report.csv"
KEY_FIELDS = ("trade_date", "security", "side", "quantity", "price", "currency")


def load_rows(path):
    with path.open("r", newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def index_rows(rows):
    grouped = {}
    for row in rows:
        grouped.setdefault(row["trade_ref"], []).append(row)
    return grouped


def classify(internal, external):
    if internal is None:
        return "MISSING_IN_INTERNAL"
    if external is None:
        return "MISSING_IN_COUNTERPARTY"

    differences = [
        field for field in KEY_FIELDS
        if internal.get(field) != external.get(field)
    ]
    if not differences:
        return "MATCHED"

    # More specific labels for common economics breaks.
    if differences == ["quantity"]:
        return "QUANTITY_MISMATCH"
    if differences == ["price"]:
        return "PRICE_MISMATCH"
    return "TRADE_DETAIL_MISMATCH: " + ", ".join(differences)


def main():
    internal_rows = load_rows(INTERNAL_FILE)
    external_rows = load_rows(COUNTERPARTY_FILE)
    internal = index_rows(internal_rows)
    external = index_rows(external_rows)

    duplicate_internal = {
        key for key, rows in internal.items() if len(rows) > 1
    }
    duplicate_external = {
        key for key, rows in external.items() if len(rows) > 1
    }

    report = []
    all_refs = sorted(set(internal) | set(external))
    for ref in all_refs:
        # If a key is duplicated, flag it rather than selecting a row silently.
        if ref in duplicate_internal or ref in duplicate_external:
            status = "DUPLICATE_TRADE_REFERENCE"
            int_row = internal[ref][0]
            ext_row = external[ref][0]
        else:
            int_row = internal.get(ref, [None])[0]
            ext_row = external.get(ref, [None])[0]
            status = classify(int_row, ext_row)

        report.append({
            "trade_ref": ref,
            "break_type": status,
            "internal_quantity": int_row.get("quantity", "") if int_row else "",
            "counterparty_quantity": ext_row.get("quantity", "") if ext_row else "",
            "internal_price": int_row.get("price", "") if int_row else "",
            "counterparty_price": ext_row.get("price", "") if ext_row else "",
            "investigation_status": "OPEN" if status != "MATCHED" else "NOT_REQUIRED",
        })

    OUTPUT_FILE.parent.mkdir(parents=True, exist_ok=True)
    with OUTPUT_FILE.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(report[0].keys()))
        writer.writeheader()
        writer.writerows(report)

    counts = Counter(row["break_type"] for row in report)
    print("Reconciliation summary")
    print("----------------------")
    for label, count in sorted(counts.items()):
        print(f"{label}: {count}")
    print(f"\nReport saved to: {OUTPUT_FILE}")


if __name__ == "__main__":
    main()
