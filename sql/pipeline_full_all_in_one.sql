/* =====================================================================
   FINAL CANONICAL MASTER PIPELINE - DETERMINISTIC AND AUDITED
   PROJECT: USAspending + DSBS Consolidation (L24M)
   RULES: UEI only, No name inference, Exceptions Table.
   ===================================================================== */

\set ON_ERROR_STOP on

-- 1) ENVIRONMENT CONFIGURATION
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS core;

/* =====================================================================
   2) STAGING: RAW TABLES (Structure for bulk loading)
   ===================================================================== */

-- 2.1 USAspending Prime (Input: Contratos_TransaccionesPrime_...)
DROP TABLE IF EXISTS staging.usaspending_raw_full;
CREATE TABLE staging.usaspending_raw_full (
    contract_transaction_unique_key text, contract_award_unique_key text, award_id_piid text,
    modification_number text, transaction_number text, parent_award_agency_id text,
    parent_award_agency_name text, parent_award_id_piid text, parent_award_modification_number text,
    federal_action_obligation text, total_dollars_obligated text, total_outlayed_amount_for_overall_award text,
    base_and_exercised_options_value text, current_total_value_of_award text, base_and_all_options_value text,
    potential_total_value_of_award text, disaster_emergency_fund_codes_for_overall_award text,
    outlayed_amount_from_COVID_19_supplementals_for_overall_award text, obligated_amount_from_COVID_19_supplementals_for_overall_award text,
    outlayed_amount_from_IIJA_supplemental_for_overall_award text, obligated_amount_from_IIJA_supplemental_for_overall_award text,
    action_date text, action_date_fiscal_year text, period_of_performance_start_date text,
    period_of_performance_current_end_date text, period_of_performance_potential_end_date text,
    ordering_period_end_date text, solicitation_date text, awarding_agency_code text,
    awarding_agency_name text, awarding_sub_agency_code text, awarding_sub_agency_name text,
    awarding_office_code text, awarding_office_name text, funding_agency_code text,
    funding_agency_name text, funding_sub_agency_code text, funding_sub_agency_name text,
    funding_office_code text, funding_office_name text, treasury_accounts_funding_this_award text,
    federal_accounts_funding_this_award text, object_classes_funding_this_award text,
    program_activities_funding_this_award text, foreign_funding text, foreign_funding_description text,
    sam_exception text, sam_exception_description text, recipient_uei text, recipient_duns text,
    recipient_name text, recipient_name_raw text, recipient_doing_business_as_name text, cage_code text,
    recipient_parent_uei text, recipient_parent_duns text, recipient_parent_name text, recipient_parent_name_raw text,
    recipient_country_code text, recipient_country_name text, recipient_address_line_1 text, recipient_address_line_2 text,
    recipient_city_name text, prime_award_transaction_recipient_county_fips_code text, recipient_county_name text,
    prime_award_transaction_recipient_state_fips_code text, recipient_state_code text, recipient_state_name text,
    recipient_zip_4_code text, prime_award_transaction_recipient_cd_original text, prime_award_transaction_recipient_cd_current text,
    recipient_phone_number text, recipient_fax_number text, primary_place_of_performance_country_code text,
    primary_place_of_performance_country_name text, primary_place_of_performance_city_name text,
    prime_award_transaction_place_of_performance_county_fips_code text, primary_place_of_performance_county_name text,
    prime_award_transaction_place_of_performance_state_fips_code text, primary_place_of_performance_state_code text,
    primary_place_of_performance_state_name text, primary_place_of_performance_zip_4 text,
    prime_award_transaction_place_of_performance_cd_original text, prime_award_transaction_place_of_performance_cd_current text,
    award_or_idv_flag text, award_type_code text, award_type text, idv_type_code text, idv_type text,
    multiple_or_single_award_idv_code text, multiple_or_single_award_idv text, type_of_idc_code text,
    type_of_idc text, type_of_contract_pricing_code text, type_of_contract_pricing text, transaction_description text,
    prime_award_base_transaction_description text, action_type_code text, action_type text, solicitation_identifier text,
    number_of_actions text, inherently_governmental_functions text, inherently_governmental_functions_description text,
    product_or_service_code text, product_or_service_code_description text, contract_bundling_code text,
    contract_bundling text, dod_claimant_program_code text, dod_claimant_program_description text,
    naics_code text, naics_description text, recovered_materials_sustainability_code text,
    recovered_materials_sustainability text, domestic_or_foreign_entity_code text, domestic_or_foreign_entity text,
    dod_acquisition_program_code text, dod_acquisition_program_description text,
    information_technology_commercial_item_category_code text, information_technology_commercial_item_category text,
    epa_designated_product_code text, epa_designated_product text, country_of_product_or_service_origin_code text,
    country_of_product_or_service_origin text, place_of_manufacture_code text, place_of_manufacture text,
    subcontracting_plan_code text, subcontracting_plan text, extent_competed_code text, extent_competed text,
    solicitation_procedures_code text, solicitation_procedures text, type_of_set_aside_code text,
    type_of_set_aside text, evaluated_preference_code text, evaluated_preference text, research_code text,
    research text, fair_opportunity_limited_sources_code text, fair_opportunity_limited_sources text,
    other_than_full_and_open_competition_code text, other_than_full_and_open_competition text,
    number_of_offers_received text, commercial_item_acquisition_procedures_code text,
    commercial_item_acquisition_procedures text, small_business_competitiveness_demonstration_program text,
    simplified_procedures_for_certain_commercial_items_code text, simplified_procedures_for_certain_commercial_items text,
    a76_fair_act_action_code text, a76_fair_act_action text, fed_biz_opps_code text, fed_biz_opps text,
    local_area_set_aside_code text, local_area_set_aside text, price_evaluation_adjustment_preference_percent_difference text,
    clinger_cohen_act_planning_code text, clinger_cohen_act_planning text, materials_supplies_articles_equipment_code text,
    materials_supplies_articles_equipment text, labor_standards_code text, labor_standards text,
    construction_wage_rate_requirements_code text, construction_wage_rate_requirements text,
    interagency_contracting_authority_code text, interagency_contracting_authority text, other_statutory_authority text,
    program_acronym text, parent_award_type_code text, parent_award_type text, parent_award_single_or_multiple_code text,
    parent_award_single_or_multiple text, major_program text, national_interest_action_code text,
    national_interest_action text, cost_or_pricing_data_code text, cost_or_pricing_data text,
    cost_accounting_standards_clause_code text, cost_accounting_standards_clause text,
    government_furnished_property_code text, government_furnished_property text, sea_transportation_code text,
    sea_transportation text, undefinitized_action_code text, undefinitized_action text, consolidated_contract_code text,
    consolidated_contract text, performance_based_service_acquisition_code text,
    performance_based_service_acquisition text, multi_year_contract_code text, multi_year_contract text,
    contract_financing_code text, contract_financing text, purchase_card_as_payment_method_code text,
    purchase_card_as_payment_method text, contingency_humanitarian_or_peacekeeping_operation_code text,
    contingency_humanitarian_or_peacekeeping_operation text, alaskan_native_corporation_owned_firm text,
    american_indian_owned_business text, indian_tribe_federally_recognized text, native_hawaiian_organization_owned_firm text,
    tribally_owned_firm text, veteran_owned_business text, service_disabled_veteran_owned_business text,
    woman_owned_business text, women_owned_small_business text, economically_disadvantaged_women_owned_small_business text,
    joint_venture_women_owned_small_business text, joint_venture_economic_disadvantaged_women_owned_small_bus text,
    minority_owned_business text, subcontinent_asian_asian_indian_american_owned_business text,
    asian_pacific_american_owned_business text, black_american_owned_business text, hispanic_american_owned_business text,
    native_american_owned_business text, other_minority_owned_business text,
    contracting_officers_determination_of_business_size text, contracting_officers_determination_of_business_size_code text,
    emerging_small_business text, community_developed_corporation_owned_firm text, labor_surplus_area_firm text,
    us_federal_government text, federally_funded_research_and_development_corp text, federal_agency text,
    us_state_government text, us_local_government text, city_local_government text, county_local_government text,
    inter_municipal_local_government text, local_government_owned text, municipality_local_government text,
    school_district_local_government text, township_local_government text, us_tribal_government text,
    foreign_government text, organizational_type text, corporate_entity_not_tax_exempt text,
    corporate_entity_tax_exempt text, partnership_or_limited_liability_partnership text, sole_proprietorship text,
    small_agricultural_cooperative text, international_organization text, us_government_entity text,
    community_development_corporation text, domestic_shelter text, educational_institution text, foundation text,
    hospital_flag text, manufacturer_of_goods text, veterinary_hospital text, hispanic_servicing_institution text,
    receives_contracts text, receives_financial_assistance text, receives_contracts_and_financial_assistance text,
    airport_authority text, council_of_governments text, housing_authorities_public_tribal text, interstate_entity text,
    planning_commission text, port_authority text, transit_authority text, subchapter_scorporation text,
    limited_liability_corporation text, foreign_owned text, for_profit_organization text, nonprofit_organization text,
    other_not_for_profit_organization text, the_ability_one_program text, private_university_or_college text,
    state_controlled_institution_of_higher_learning text, "1862_land_grant_college" text,
    "1890_land_grant_college" text, "1994_land_grant_college" text, minority_institution text,
    historically_black_college text, tribal_college text, alaskan_native_servicing_institution text,
    native_hawaiian_servicing_institution text, school_of_forestry text, veterinary_college text,
    dot_certified_disadvantage text, self_certified_small_disadvantaged_business text,
    small_disadvantaged_business text, c8a_program_participant text, historically_underutilized_business_zone_hubzone_firm text,
    sba_certified_8a_joint_venture text, highly_compensated_officer_1_name text, highly_compensated_officer_1_amount text,
    highly_compensated_officer_2_name text, highly_compensated_officer_2_amount text,
    highly_compensated_officer_3_name text, highly_compensated_officer_3_amount text,
    highly_compensated_officer_4_name text, highly_compensated_officer_4_amount text,
    highly_compensated_officer_5_name text, highly_compensated_officer_5_amount text,
    usaspending_permalink text, initial_report_date text, last_modified_date text
);

-- 2.2 Table for DSBS / SBS (Input: Exportación SBS_...)
DROP TABLE IF EXISTS staging.dsbs_raw_full;
CREATE TABLE staging.dsbs_raw_full (
    "Business name" text, "Capabilities narrative" text, "Capabilities statement link" text,
    "Active SBA certifications" text, "Contact person's name" text, "Contact person's email" text,
    "Address line 1" text, "Address line 2" text, "City" text, "State" text, "Zipcode" text,
    "UEI (Unique Entity Identifier)" text, "Phone number" text, "Website" text, "CAGE code" text,
    "Year established" text, "Current principals" text, "Primary NAICS code" text, "8(a) exit date" text,
    "Veteran-Owned Small Business (VOSB) certification status" text,
    "Service-Disabled Veteran-Owned Small Business (SDVOSB) entrance date" text
);

/* =====================================================================
   3) DATA LOADING
   ===================================================================== */
-- \copy staging.usaspending_raw_full FROM 'Ruta/Contratos_TransaccionesPrime.csv' CSV HEADER;
-- \copy staging.dsbs_raw_full FROM 'Ruta/Exportacion_SBS.csv' WITH (FORMAT CSV, HEADER, ENCODING 'LATIN1');

/* =====================================================================
   4) AUDIT MANAGEMENT (UEI EXCEPTIONS)
   Point 3: If UEI is NULL, move to quarantine. No name inference allowed.
   ===================================================================== */
DROP TABLE IF EXISTS core.exceptions_missing_uei;
CREATE TABLE core.exceptions_missing_uei AS
SELECT 
    recipient_name, award_id_piid, action_date, naics_code,
    'MISSING UEI - QUARANTINE RECORD'::text AS audit_reason,
    now() AS audit_timestamp
FROM staging.usaspending_raw_full
WHERE recipient_uei IS NULL OR TRIM(recipient_uei) = '';

/* =====================================================================
   5) CORE TRANSFORMATION (Cleaning and Typing)
   Point 4: UEI is the sole joining key.
   ===================================================================== */
DROP TABLE IF EXISTS core.usaspending_typed_base;
CREATE TABLE core.usaspending_typed_base AS
SELECT
    UPPER(TRIM(recipient_uei)) AS uei,
    NULLIF(TRIM(recipient_name),'') AS recipient_name,
    NULLIF(TRIM(award_id_piid),'') AS award_id_piid,
    COALESCE(NULLIF(parent_award_id_piid,''), NULLIF(award_id_piid,'')) AS vehicle_id,
    NULLIF(TRIM(funding_agency_code),'') AS funding_agency_code,
    NULLIF(TRIM(awarding_office_code),'') AS awarding_office_code,
    CASE 
        WHEN action_date ~ '^\d{4}-\d{2}-\d{2}$' THEN action_date::date
        WHEN action_date ~ '^\d{1,2}/\d{1,2}/\d{4}$' THEN to_date(action_date,'MM/DD/YYYY')
        ELSE NULL 
    END AS action_date,
    NULLIF(REPLACE(federal_action_obligation,',',''), '')::numeric(18,2) AS federal_action_obligation,
    NULLIF(TRIM(naics_code),'') AS naics_code,
    award_or_idv_flag
FROM staging.usaspending_raw_full
WHERE recipient_uei IS NOT NULL AND TRIM(recipient_uei) <> '';

/* =====================================================================
   6) L24M FILTER + TARGET NAICS (24-MONTH RULE)
   ===================================================================== */
DROP TABLE IF EXISTS core.usaspending_l24m_work;
CREATE TABLE core.usaspending_l24m_work AS
WITH anchor AS (
    SELECT MAX(action_date) AS run_date FROM core.usaspending_typed_base
)
SELECT b.* FROM core.usaspending_typed_base b 
CROSS JOIN anchor a
WHERE (b.award_or_idv_flag ILIKE 'A%' OR b.award_or_idv_flag ILIKE 'AWARD')
  AND b.action_date BETWEEN (a.run_date - INTERVAL '24 months') AND a.run_date
  AND b.naics_code IN ('541511', '541513', '541612', '541618');

/* =====================================================================
   7) CANONICAL METRICS CALCULATION (One row per UEI)
   ===================================================================== */
DROP TABLE IF EXISTS core.base_metrics_by_uei;
CREATE TABLE core.base_metrics_by_uei AS
SELECT
    uei,
    MIN(recipient_name) FILTER (WHERE recipient_name IS NOT NULL) AS company_name,
    SUM(federal_action_obligation) AS total_obligation,
    COUNT(DISTINCT award_id_piid) AS total_awards,
    COUNT(DISTINCT vehicle_id) AS unique_vehicles,
    COUNT(DISTINCT funding_agency_code) AS unique_funding_agencies
FROM core.usaspending_l24m_work
GROUP BY uei;

-- Positive Shares
DROP TABLE IF EXISTS core._total_pos;
CREATE TABLE core._total_pos AS SELECT uei, SUM(GREATEST(federal_action_obligation,0)) AS total_pos FROM core.usaspending_l24m_work GROUP BY 1;

DROP TABLE IF EXISTS core._top_vehicle_share;
CREATE TABLE core._top_vehicle_share AS
SELECT uei, (MAX(v_obl) / NULLIF(total_pos,0))::numeric(12,6) AS top_vehicle_share
FROM (SELECT uei, vehicle_id, SUM(GREATEST(federal_action_obligation,0)) as v_obl FROM core.usaspending_l24m_work GROUP BY 1,2) x
JOIN core._total_pos USING (uei) GROUP BY 1, total_pos;

DROP TABLE IF EXISTS core._top_agency_share;
CREATE TABLE core._top_agency_share AS
SELECT uei, (MAX(a_obl) / NULLIF(total_pos,0))::numeric(12,6) AS top_funding_agency_share
FROM (SELECT uei, funding_agency_code, SUM(GREATEST(federal_action_obligation,0)) as a_obl FROM core.usaspending_l24m_work GROUP BY 1,2) x
JOIN core._total_pos USING (uei) GROUP BY 1, total_pos;

/* =====================================================================
   8) DSBS CLEANING (No Hyperlinks)
   ===================================================================== */
DROP TABLE IF EXISTS staging.dsbs_clean;
CREATE TABLE staging.dsbs_clean AS
SELECT DISTINCT ON (uei)
    LEFT(UPPER(regexp_replace(TRIM("UEI (Unique Entity Identifier)"), '[^A-Z0-9]', '', 'g')), 12) AS uei,
    COALESCE(
        NULLIF(regexp_replace("Business name", '^\s*=?HYPERLINK\(\s*".*?"\s*,\s*"(.*?)"\s*\)\s*$', '\1', 'i'), ''),
        NULLIF("Business name",'')
    ) AS dsbs_name,
    "Website" AS dsbs_web, "Phone number" AS dsbs_phone, "CAGE code" AS dsbs_cage,
    "Primary NAICS code" AS primary_naics, "Active SBA certifications" AS certs,
    "Year established" AS year_est, "Current principals" AS principals
FROM staging.dsbs_raw_full
ORDER BY uei;

/* =====================================================================
   9) FINAL ASSEMBLY (DETERMINISTIC UEI DESC)
   ===================================================================== */
DROP VIEW IF EXISTS core.v_master_canonical;
CREATE VIEW core.v_master_canonical AS
SELECT 
    m.*, a.top_funding_agency_share, v.top_vehicle_share,
    d.dsbs_name, d.dsbs_web, d.dsbs_phone, d.dsbs_cage, d.certs, d.year_est, d.principals
FROM core.base_metrics_by_uei m
LEFT JOIN core._top_agency_share a ON a.uei = m.uei
LEFT JOIN core._top_vehicle_share v ON v.uei = m.uei
LEFT JOIN staging.dsbs_clean d ON d.uei = m.uei
ORDER BY m.uei DESC;

/* =====================================================================
   10) CONTROL REPORT (Point 6: Link Validation)
   ===================================================================== */
SELECT 
    (SELECT COUNT(*) FROM staging.usaspending_raw_full) AS raw_transactions_received,
    (SELECT COUNT(*) FROM core.base_metrics_by_uei) AS unique_uei_canonized,
    (SELECT COUNT(*) FROM core.exceptions_missing_uei) AS exceptions_quarantined;

/* =====================================================================
   14) FINAL EXPORT (OPTIONAL)
   Uncomment and adjust path to export final CSV.
   ===================================================================== */
/*
\copy (SELECT * FROM core.v_master_canonical)
TO 'deliveries/master_canonical_report.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
*/