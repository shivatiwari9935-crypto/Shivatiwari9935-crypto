# Trade Life Cycle and Post-Trade Controls

## Project overview
A practical, beginner-friendly securities operations case study showing how an exchange-traded equity transaction moves from order placement to settlement, and how an operations analyst checks trade data for exceptions.

**Important:** All names, quantities, prices, dates and identifiers in this project are fictional sample data. This is a learning project, not a record of real client activity or a representation of any employer's internal process.

## Objectives
- Explain the key stages of the trade life cycle.
- Identify common post-trade control checks.
- Review sample trade records and flag potential exceptions.
- Document an operational break and a sensible investigation path.

## 1. Trade life cycle

1. **Order initiation:** An investor places a buy or sell order through a broker or trading platform.
2. **Execution:** The order is matched on the exchange; execution details such as security, quantity and price are generated.
3. **Trade capture:** The executed trade is recorded in the broker's or institution's books.
4. **Confirmation / affirmation:** Trade details are checked by the relevant parties and discrepancies are investigated.
5. **Clearing:** The clearing corporation calculates obligations for funds and securities.
6. **Settlement:** Funds and securities are delivered according to the applicable market settlement cycle.
7. **Reconciliation:** Internal records are compared with exchange, clearing-corporation, custodian or depository records, as relevant.
8. **Exception management:** Breaks are investigated, corrected with approval where required, and closed with an audit trail.

*Actual workflows, cut-off times and settlement cycles depend on the market, product and applicable rules.*

## 2. Sample trade review

Open [sample_trades.csv](data/sample_trades.csv). It contains fictional trades with an expected settlement date and a status field.

Illustrative checks:
- Is the trade reference unique?
- Is the side BUY or SELL?
- Is quantity positive?
- Is price positive?
- Is settlement status populated?
- Does the record need follow-up because it is pending or marked as an exception?

## 3. Example exception

**Trade reference:** TRD1003  
**Illustrative issue:** Settlement status is marked PENDING.

**Investigation approach**
1. Verify the executed trade details against the source trade record.
2. Check the relevant settlement obligation and expected date.
3. Review whether the pending status is expected or indicates a failed / delayed process.
4. Contact the appropriate internal operations or settlement team through the approved workflow.
5. Record the root cause, action taken, owner and resolution evidence.
6. Close the break only after the supporting records agree and required approvals are complete.

Do not assume a pending status is automatically a settlement failure; validate it against the relevant market process and cut-off.

## 4. Operational control mindset
- Accuracy of trade economics and static data
- Timely processing and escalation
- Maker-checker / approval controls where applicable
- Clear ownership and ageing of breaks
- Evidence, audit trail and controlled corrections
- Protection of confidential client information

## 5. Files
- `data/sample_trades.csv` — fictional trade records for practice
- `sql/reconciliation_checks.sql` — example SQL checks to identify duplicate references, invalid values and pending statuses

## Interview explanation
“I created a sample trade life cycle project to understand how an equity trade moves from execution through clearing, settlement and reconciliation. I used fictional data and basic SQL checks to identify duplicate trade references, invalid trade values and pending settlement statuses. The project helped me understand the importance of accurate trade capture, exception investigation, escalation and maintaining an audit trail.”

## Learning disclaimer
This project is for educational purposes. It does not provide trading advice and does not describe the exact procedures of any specific financial institution.
