# SQL-Based E-Commerce Database Management System

## Run in MySQL Workbench

1. Install MySQL Server 8.0.16+ and Workbench; connect to your local server.
2. Open and execute scripts 01 through 07 in numerical order using the lightning button. Run 01 and 02 only once on a fresh database; they intentionally do not drop existing data.
3. For screenshots, select individual queries and execute the selection. Save genuine screenshots in `screenshots/` following its checklist.
4. Run each commented negative test in 07 separately; verify rejection. Do not disable constraints.
5. Compare results with expected_report_results.txt. Review EXPLAIN; a small dataset may use a full scan despite indexes.
6. Upload the project folder and ZIP to an evaluator-accessible GitHub repository. Submit its HTTPS URL, ideally pinned to a commit.

## Design

Customers 1:N Orders; Categories 1:N Products; Orders 1:N Order Items; Products 1:N Order Items; Orders 1:0..1 Payments. Order items retain historical unit prices. All sample identities are fictional. Monetary values are INR.

## Expected findings

6 customers, 4 categories, 8 products, 7 orders, 11 items, 6 payments. Completed paid revenue INR 8,100. Mouse leads by units (5), followed by SQL Handbook (3), Water Bottle (2). Rohan Demo has no orders. Order 7 has no payment record. Commit stock 30 -> 35 -> 30; rollback 30 -> 40 -> 30.

## Checks and limitations

Portable report queries were cross-checked using SQLite with foreign keys enabled and adapted DDL. The project was tested locally using MySQL Workbench.
All seven business reports, CRUD operations, joins, subqueries, indexes, transactions, and validation tests were executed. Screenshots of the execution results are available in the screenshots/ folder.. One payment per order; no partial payments, refunds, taxes, shipping or automatic inventory deduction. Payment reconciliation is a validation query, not an enforced cross-table constraint. AI assisted drafting and cross-checking; the student must review and understand the SQL and record actual execution results before submission.
