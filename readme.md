Canonical Master Data Pipeline (L24M)
Project Overview

This project provides a robust, deterministic, and audited PostgreSQL pipeline to consolidate federal contract transaction data from USAspending with firmographic data from the DSBS (Dynamic Small Business Search) directory.

The pipeline is designed to create a "Golden Record" per UEI (Unique Entity Identifier), applying strict business rules for market analysis within specific NAICS sectors over the last 24 months.

Key Features & Business Rules

UEI-Only Anchor
Data enrichment and joins are performed strictly via UEI. No fuzzy name matching or inference is used, ensuring 100% data integrity.

Audit Quarantine
Transactions with missing or null UEIs are automatically moved to a dedicated exceptions table (core.exceptions_missing_uei) for audit purposes.

L24M Rolling Window
Filters data based on a dynamic window: max(action_date) - 24 months.

NAICS Target Universe
Filtered for the following codes: 541511, 541513, 541612, 541618.

Data Cleaning
Includes automated RegEx logic to strip Excel =HYPERLINK() artifacts from DSBS business names.

Deterministic Output
Final results are ordered by UEI DESC to ensure identical outputs across multiple executions.

Technical Requirements

Database: PostgreSQL 13+

Required Input Files:

Contratos_TransaccionesPrime.csv (USAspending source)

Exportacion_SBS.csv (DSBS source)

Setup and Execution

1. Environment Setup
Run the script to create staging and core schemas.

2. Data Loading
Update the file paths in Section 3 of the SQL script to point to your local .csv files.

3. Run Pipeline
Execute the full script. The process is idempotent (it drops and recreates tables to ensure fresh data).

4. Verification
Check the Control Report generated at the end of the script to verify the count of processed vs. quarantined records.

Data Dictionary (Final View: core.v_master_canonical)

uei → Unique Entity Identifier (Primary Anchor)

company_name → Primary name associated with the UEI in USAspending

total_obligation → Sum of all federal action obligations over the last 24 months

total_awards → Distinct count of award PIIDs

top_funding_agency_share → Percentage of obligations from the top funding agency

top_vehicle_share → Percentage of obligations from the most used contract vehicle

dsbs_name → Cleaned legal name from DSBS (hyperlinks removed)

certs → Active SBA certifications (e.g., 8(a), HUBZone, VOSB)

principals → List of company executives/principals

Audit Tables

core.exceptions_missing_uei
Contains all transaction rows where the UEI was null or empty.

This table should be reviewed to assess the percentage of "lost" transactions due to missing identifiers.