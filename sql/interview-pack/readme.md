# SQL Interview Pack

This folder contains my structured SQL interview preparation materials for Data Analyst / Data Scientist roles.  
The focus is on writing correct, readable SQL under time pressure and explaining trade-offs and edge cases.

## What this pack covers
- Core querying: `SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`
- Joins: `INNER`, `LEFT`, handling missing matches and duplicates
- Aggregations: distinct counts, conditional aggregation, pivot-style summaries
- Window functions: `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `LAG/LEAD`, running totals
- CTEs: breaking problems into readable steps
- Dates: monthly grouping, MoM calculations, time filters
- Data quality: null handling, outliers, double-count prevention

## How I solve SQL interview questions (my workflow)
1. Clarify the business question and expected output grain (row-level vs aggregated).
2. Identify the tables and join keys; check if duplicates can inflate results.
3. Write a baseline query, then add complexity (CTEs/windows) only if needed.
4. Validate edge cases: nulls, divide-by-zero, missing months, ties in ranking.
5. Optimize for readability first; discuss performance improvements if asked.

## Folder contents (current / planned)
- `01_core_patterns.md` — notes + mini examples for common patterns *(planned)*
- `practice_questions.sql` — question prompts as SQL comments *(planned)*
- `solutions.sql` — solutions with short explanations and edge-case notes *(planned)*

## How to use
- Copy questions from `practice_questions.sql` into your SQL editor.
- Write your answer first, then compare with `solutions.sql`.
- After each session, add one note to `01_core_patterns.md` for anything you got wrong or learned.

## Progress checklist
- [ ] Write `01_core_patterns.md`
- [ ] Add 15 practice questions (mix of easy/medium/hard)
- [ ] Add solutions with explanations
- [ ] Add at least 3 window-function questions (top-N, MoM, retention-style)

