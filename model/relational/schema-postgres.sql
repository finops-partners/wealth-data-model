-- FinOps canonical model 1.0.0: generated relational schema (postgres).
-- Do not edit by hand.

-- Identifiable record with provenance and time metadata. Logical record identity does not imply real-world identity equivalence.
CREATE TABLE record (
  id VARCHAR(64) NOT NULL,
  record_type VARCHAR(64) NOT NULL,
  amount_currency VARCHAR(255),
  data_classification VARCHAR(255),
  in_scenario_id VARCHAR(64),
  observed_in_period_id VARCHAR(64),
  record_status VARCHAR(255),
  recorded_at TIMESTAMP,
  valid_from TIMESTAMP,
  valid_to TIMESTAMP,
  PRIMARY KEY (id)
);

-- An advisory account held at a custodian. Advised by one SEC registrant for regulatory AUM. The lowest grain for billing and positions.
CREATE TABLE account (
  id VARCHAR(64) NOT NULL,
  account_display_name VARCHAR(255),
  account_id_value VARCHAR(255),
  account_jurisdiction_id VARCHAR(64),
  account_status VARCHAR(255),
  account_title VARCHAR(255),
  advised_by_entity_id VARCHAR(64),
  base_currency VARCHAR(255),
  cash_sweep_option VARCHAR(255),
  close_date DATE,
  follows_strategy_id VARCHAR(64),
  held_at_custodian_id VARCHAR(64),
  in_billing_group_id VARCHAR(64),
  is_discretionary BOOLEAN,
  is_r_a_u_m_eligible BOOLEAN,
  management_status VARCHAR(255),
  open_date DATE,
  registration_type VARCHAR(255),
  tax_status VARCHAR(255),
  PRIMARY KEY (id)
);

-- An account application submitted to a custodian, with status, dates and not-in-good-order reasons.
CREATE TABLE account_application (
  id VARCHAR(64) NOT NULL,
  application_for_account_id VARCHAR(64),
  application_status VARCHAR(255),
  application_submitted_date DATE,
  application_submitted_to_id VARCHAR(64),
  custodian_decision_date DATE,
  nigo_reason VARCHAR(255),
  PRIMARY KEY (id)
);

-- Balance of one GL account for one accounting period and reporting entity, as reported by the ERP. Read from the ledger for tie-out; never calculated by the canonical model.
CREATE TABLE account_balance (
  id VARCHAR(64) NOT NULL,
  balance_account_id VARCHAR(64),
  balance_entity_id VARCHAR(64),
  balance_period_id VARCHAR(64),
  ending_balance DECIMAL(19,4),
  period_credits DECIMAL(19,4),
  period_debits DECIMAL(19,4),
  PRIMARY KEY (id)
);

-- Time-bounded mapping from an account in a client's chart to a common account or financial statement line, with its approval status. Records the mapping; it does not post or reclassify anything.
CREATE TABLE account_mapping (
  id VARCHAR(64) NOT NULL,
  mapping_basis VARCHAR(255),
  mapping_status VARCHAR(255),
  maps_from_account_id VARCHAR(64),
  maps_to_account_id VARCHAR(64),
  maps_to_statement_line_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- Links a party to an account in a stated role: owner, joint owner, trustee, beneficiary, grantor or authorized agent.
CREATE TABLE account_role (
  id VARCHAR(64) NOT NULL,
  beneficiary_designation_level VARCHAR(255),
  beneficiary_share DECIMAL(19,4),
  role_on_account_id VARCHAR(64),
  role_played_by_id VARCHAR(64),
  role_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- A movement in an account: contribution, withdrawal, trade, income or fee debit. Source of flows and of custodian fee debits.
CREATE TABLE account_transaction (
  id VARCHAR(64) NOT NULL,
  trade_date DATE,
  transaction_amount DECIMAL(19,4),
  transaction_id_value VARCHAR(255),
  transaction_in_security_id VARCHAR(64),
  transaction_on_account_id VARCHAR(64),
  transaction_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- A business event that must be booked: fee billed, fee earned, fee collected, fee adjusted, refund, advisor compensation accrued or paid. Its entity is the owner of the fee schedule's product line. The hand-off from the client grain to the ledger; client keys stop here.
CREATE TABLE accounting_event (
  id VARCHAR(64) NOT NULL,
  event_amount DECIMAL(19,4),
  event_date DATE,
  event_entity_id VARCHAR(64),
  event_from_cash_id VARCHAR(64),
  event_from_charge_id VARCHAR(64),
  event_from_comp_id VARCHAR(64),
  event_from_fee_id VARCHAR(64),
  event_period_id VARCHAR(64),
  event_type VARCHAR(255),
  routing_rule_version VARCHAR(255),
  PRIMARY KEY (id)
);

-- A fiscal period with open or closed status.
CREATE TABLE accounting_period (
  id VARCHAR(64) NOT NULL,
  period_end DATE,
  period_name VARCHAR(255),
  period_start DATE,
  period_status VARCHAR(255),
  PRIMARY KEY (id)
);

-- An address of a specified record, with purpose and valid time. An address does not establish legal domicile or tax jurisdiction.
CREATE TABLE address (
  id VARCHAR(64) NOT NULL,
  address_city VARCHAR(255),
  address_country VARCHAR(255),
  address_line1 VARCHAR(255),
  address_line2 VARCHAR(255),
  address_of_id VARCHAR(64),
  address_purpose VARCHAR(255),
  address_region VARCHAR(255),
  postal_code VARCHAR(255),
  PRIMARY KEY (id)
);

-- Any person, trust or organization the firm serves or deals with. Carries the Form ADV client type.
CREATE TABLE party (
  id VARCHAR(64) NOT NULL,
  adv_client_type VARCHAR(255),
  domiciled_in_id VARCHAR(64),
  member_of_household_id VARCHAR(64),
  party_id_value VARCHAR(255),
  party_name VARCHAR(255),
  PRIMARY KEY (id)
);

-- A natural person.
CREATE TABLE person (
  id VARCHAR(64) NOT NULL,
  birth_date DATE,
  birth_date_precision VARCHAR(255),
  birth_year SMALLINT,
  citizenship_country VARCHAR(255),
  employer_name VARCHAR(255),
  legal_family_name VARCHAR(255),
  legal_given_name VARCHAR(255),
  legal_middle_name VARCHAR(255),
  name_suffix VARCHAR(255),
  occupation VARCHAR(255),
  PRIMARY KEY (id)
);

-- A person employed or contracted by the firm, whether or not they advise clients: advisors, operations, compliance and service staff.
CREATE TABLE staff_member (
  id VARCHAR(64) NOT NULL,
  staff_role VARCHAR(255),
  PRIMARY KEY (id)
);

-- A firm employee or affiliated adviser credited with account revenue and paid under a compensation plan.
CREATE TABLE advisor (
  id VARCHAR(64) NOT NULL,
  advisor_id_value VARCHAR(255),
  advisor_status VARCHAR(255),
  based_in_office_id VARCHAR(64),
  crd_number VARCHAR(255),
  employed_by_id VARCHAR(64),
  paid_under_plan_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- Recorded advisor action linked to its triggering event and affected record; not an execution instruction.
CREATE TABLE advisor_action (
  id VARCHAR(64) NOT NULL,
  action_affects_id VARCHAR(64),
  action_by_advisor_id VARCHAR(64),
  action_for_event_id VARCHAR(64),
  action_recorded_at TIMESTAMP,
  action_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- Assigns a person to a household in a role. Target model: exactly one lead advisor per household with access to all its parties, accounts, holdings and products; co-advisors and specialists (tax, trust officer, CFO services) have a limited access scope. Carries the revenue credit split. Account-level credit is an exception flagged in the gap analysis.
CREATE TABLE advisor_assignment (
  id VARCHAR(64) NOT NULL,
  access_scope VARCHAR(255),
  account_exception_id VARCHAR(64),
  assigned_advisor_id VARCHAR(64),
  assigned_household_id VARCHAR(64),
  assignment_product_line_id VARCHAR(64),
  assignment_role VARCHAR(255),
  effective_from DATE,
  effective_to DATE,
  split_share DECIMAL(19,4),
  PRIMARY KEY (id)
);

-- Compensation for one advisor for one period: credited revenue, payout rate and payout amount.
CREATE TABLE advisor_compensation (
  id VARCHAR(64) NOT NULL,
  comp_for_advisor_id VARCHAR(64),
  comp_period_id VARCHAR(64),
  comp_under_plan_id VARCHAR(64),
  credited_revenue DECIMAL(19,4),
  payout_amount DECIMAL(19,4),
  PRIMARY KEY (id)
);

-- A field-level assertion about a record, with source, knowledge status, method and time. Multiple conflicting assertions may coexist.
CREATE TABLE assertion (
  id VARCHAR(64) NOT NULL,
  asserted_datatype VARCHAR(2048),
  asserted_property VARCHAR(2048),
  asserted_value VARCHAR(255),
  assertion_method VARCHAR(255),
  assertion_subject_id VARCHAR(64),
  knowledge_status VARCHAR(255),
  PRIMARY KEY (id)
);

-- Dated assessment of a record, with type, result, methodology and evidence. A risk or coverage label is not a recommendation.
CREATE TABLE assessment (
  id VARCHAR(64) NOT NULL,
  assessment_date DATE,
  assessment_instrument VARCHAR(255),
  assessment_instrument_version VARCHAR(255),
  assessment_method VARCHAR(255),
  assessment_of_id VARCHAR(64),
  assessment_result VARCHAR(255),
  assessment_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- Firm-defined asset class for security roll-up.
CREATE TABLE asset_class (
  id VARCHAR(64) NOT NULL,
  asset_class_name VARCHAR(255),
  PRIMARY KEY (id)
);

-- A request to transfer assets into an account from another institution (ACAT or non-ACAT), with method, status and dates.
CREATE TABLE asset_transfer (
  id VARCHAR(64) NOT NULL,
  ceding_custodian_id VARCHAR(64),
  ceding_institution_name VARCHAR(255),
  contra_account_last4 VARCHAR(255),
  transfer_completed_date DATE,
  transfer_form_id VARCHAR(64),
  transfer_into_account_id VARCHAR(64),
  transfer_method VARCHAR(255),
  transfer_reject_reason VARCHAR(255),
  transfer_status VARCHAR(255),
  transfer_submitted_date DATE,
  PRIMARY KEY (id)
);

-- Client authorization for how fees are collected, such as custodian fee deduction from an account.
CREATE TABLE billing_authorization (
  id VARCHAR(64) NOT NULL,
  billing_authorization_date DATE,
  billing_authorization_for_id VARCHAR(64),
  billing_authorization_signed_by_id VARCHAR(64),
  billing_authorization_status VARCHAR(255),
  billing_authorization_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- Accounts billed together for breakpoint aggregation, under one fee schedule and one payment method.
CREATE TABLE billing_group (
  id VARCHAR(64) NOT NULL,
  billing_group_id_value VARCHAR(255),
  group_of_household_id VARCHAR(64),
  payment_method VARCHAR(255),
  uses_fee_schedule_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- A budgeted amount by entity, cost center, GL account and period, for a named budget version.
CREATE TABLE budget_line (
  id VARCHAR(64) NOT NULL,
  budget_account_id VARCHAR(64),
  budget_amount DECIMAL(19,4),
  budget_cost_center_id VARCHAR(64),
  budget_entity_id VARCHAR(64),
  budget_period_id VARCHAR(64),
  budget_version VARCHAR(255),
  PRIMARY KEY (id)
);

-- A tracked step within a service case, such as an onboarding phase step, with status and dates.
CREATE TABLE case_milestone (
  id VARCHAR(64) NOT NULL,
  milestone_assigned_to_id VARCHAR(64),
  milestone_code VARCHAR(255),
  milestone_completed_date DATE,
  milestone_due_date DATE,
  milestone_of_case_id VARCHAR(64),
  milestone_status VARCHAR(255),
  PRIMARY KEY (id)
);

-- Matches a cash receipt to fee calculations or invoices. Unapplied cash and open receivables come from here.
CREATE TABLE cash_application (
  id VARCHAR(64) NOT NULL,
  applied_amount DECIMAL(19,4),
  applied_to_fee_id VARCHAR(64),
  applied_to_invoice_id VARCHAR(64),
  applies_receipt_id VARCHAR(64),
  match_status VARCHAR(255),
  PRIMARY KEY (id)
);

-- Cash received: a custodian fee remittance or a client payment by ACH, wire or check.
CREATE TABLE cash_receipt (
  id VARCHAR(64) NOT NULL,
  payment_submitted_date DATE,
  receipt_amount DECIMAL(19,4),
  receipt_date DATE,
  receipt_method VARCHAR(255),
  received_from_party_id VARCHAR(64),
  settled_by_transaction_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- A named chart of accounts kept by one reporting entity or shared by several. Describes the client's own chart as the ERP holds it; the canonical model does not prescribe one.
CREATE TABLE chart_of_accounts (
  id VARCHAR(64) NOT NULL,
  chart_name VARCHAR(255),
  chart_of_entity_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- A client record such as an advisory agreement, investment policy statement, trust agreement or tax return. Access follows the assignment scope; retention follows Rule 204-2.
CREATE TABLE client_document (
  id VARCHAR(64) NOT NULL,
  document_date DATE,
  document_executed_date DATE,
  document_for_household_id VARCHAR(64),
  document_for_party_id VARCHAR(64),
  document_id_value VARCHAR(255),
  document_received_date DATE,
  document_status VARCHAR(255),
  document_type VARCHAR(255),
  retain_until DATE,
  PRIMARY KEY (id)
);

-- The payout terms for an advisor. Currently a single payout rate on credited revenue; grids and team pools are extensions.
CREATE TABLE compensation_plan (
  id VARCHAR(64) NOT NULL,
  payout_rate DECIMAL(19,4),
  plan_name VARCHAR(255),
  PRIMARY KEY (id)
);

-- A way to reach a party, such as an email address or phone number, with type and primary flag. Contact values are personal data.
CREATE TABLE contact_point (
  id VARCHAR(64) NOT NULL,
  contact_point_of_id VARCHAR(64),
  contact_point_type VARCHAR(255),
  contact_point_value VARCHAR(255),
  is_primary_contact_point BOOLEAN,
  PRIMARY KEY (id)
);

-- Ledger dimension for expense ownership and budgeting.
CREATE TABLE cost_center (
  id VARCHAR(64) NOT NULL,
  cost_center_code VARCHAR(255),
  cost_center_of_entity_id VARCHAR(64),
  cost_center_office_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- A non-natural party other than a trust: corporation, partnership, foundation, charity or retirement plan.
CREATE TABLE organization (
  id VARCHAR(64) NOT NULL,
  formation_date DATE,
  formation_jurisdiction_id VARCHAR(64),
  organization_entity_type VARCHAR(255),
  organization_legal_name VARCHAR(255),
  PRIMARY KEY (id)
);

-- The qualified custodian holding the account assets and, for debited fees, remitting the fee.
CREATE TABLE custodian (
  id VARCHAR(64) NOT NULL,
  custodian_code VARCHAR(255),
  PRIMARY KEY (id)
);

-- Relationship between a person and dependent person. Legal dependency, identity, birth precision and valid time require qualification.
CREATE TABLE dependent_relationship (
  id VARCHAR(64) NOT NULL,
  dependent_of_person_id VARCHAR(64),
  dependent_person_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- Status of a party enrollment in a client portal or digital vault. Credentials are never stored.
CREATE TABLE digital_access_enrollment (
  id VARCHAR(64) NOT NULL,
  digital_platform VARCHAR(255),
  enrollment_date DATE,
  enrollment_for_party_id VARCHAR(64),
  enrollment_status VARCHAR(255),
  mfa_enabled BOOLEAN,
  PRIMARY KEY (id)
);

-- Dated delivery of a regulatory disclosure (Form ADV Part 2A/2B, Form CRS, Privacy Notice) to a party, with method, version and acknowledgment.
CREATE TABLE disclosure_delivery (
  id VARCHAR(64) NOT NULL,
  disclosure_acknowledged_date DATE,
  disclosure_delivered_to_id VARCHAR(64),
  disclosure_delivery_date DATE,
  disclosure_delivery_method VARCHAR(255),
  disclosure_document_id VARCHAR(64),
  disclosure_type VARCHAR(255),
  disclosure_version VARCHAR(255),
  PRIMARY KEY (id)
);

-- Dated assertion about availability of a document of a specified type; found, not found and unknown differ from legal validity.
CREATE TABLE document_assessment (
  id VARCHAR(64) NOT NULL,
  assessed_document_id VARCHAR(64),
  assessed_document_type VARCHAR(255),
  document_assessment_date DATE,
  document_assessment_of_id VARCHAR(64),
  document_availability VARCHAR(255),
  PRIMARY KEY (id)
);

-- Grouping of service charges for a combined fee arrangement; allocation rules and legal entities remain explicit.
CREATE TABLE fee_bundle (
  id VARCHAR(64) NOT NULL,
  converged_fee_status VARCHAR(255),
  fee_bundle_id_value VARCHAR(255),
  PRIMARY KEY (id)
);

-- The calculated fee for one account for one billing period: billable value, fee, adjustments and approval status.
CREATE TABLE fee_calculation (
  id VARCHAR(64) NOT NULL,
  adjustment_amount DECIMAL(19,4),
  adjustment_approval_date DATE,
  adjustment_approved_by_id VARCHAR(64),
  billable_value DECIMAL(19,4),
  billing_period_end DATE,
  billing_period_start DATE,
  calc_status VARCHAR(255),
  calculated_for_account_id VARCHAR(64),
  calculated_for_group_id VARCHAR(64),
  calculated_using_schedule_id VARCHAR(64),
  fee_amount DECIMAL(19,4),
  PRIMARY KEY (id)
);

-- Governed calculation mechanic for a fee, independent of source labels: graduated bands, whole balance at tier reached, flat rate, fixed amount, retainer, flat project, percent of corpus, commission or hourly.
CREATE TABLE fee_mechanic (
  id VARCHAR(64) NOT NULL,
  fee_mechanic_code VARCHAR(255),
  is_asset_based BOOLEAN,
  PRIMARY KEY (id)
);

-- Agreed fee terms: method (tiered, blended, flat), frequency, advance or arrears, valuation basis and minimum.
CREATE TABLE fee_schedule (
  id VARCHAR(64) NOT NULL,
  billing_frequency VARCHAR(255),
  billing_timing VARCHAR(255),
  fee_mechanic_id VARCHAR(64),
  fee_method VARCHAR(255),
  fixed_fee_amount DECIMAL(19,4),
  for_product_line_id VARCHAR(64),
  minimum_fee DECIMAL(19,4),
  schedule_id_value VARCHAR(255),
  valuation_basis VARCHAR(255),
  PRIMARY KEY (id)
);

-- Effective-dated assignment of a fee schedule to a billing group, supporting grandfathering and schedule changes.
CREATE TABLE fee_schedule_assignment (
  id VARCHAR(64) NOT NULL,
  assigned_fee_schedule_id VARCHAR(64),
  assignment_effective_from DATE,
  assignment_effective_to DATE,
  assignment_reason VARCHAR(255),
  schedule_assigned_to_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- One breakpoint band of a fee schedule with its rate in basis points.
CREATE TABLE fee_tier (
  id VARCHAR(64) NOT NULL,
  lower_bound DECIMAL(19,4),
  rate_bps DECIMAL(19,4),
  tier_label VARCHAR(255),
  tier_of_id VARCHAR(64),
  upper_bound DECIMAL(19,4),
  PRIMARY KEY (id)
);

-- A client goal with type, target amount, target date and priority, as captured in discovery. Not a projection or advice.
CREATE TABLE financial_goal (
  id VARCHAR(64) NOT NULL,
  goal_description VARCHAR(255),
  goal_for_id VARCHAR(64),
  goal_id_value VARCHAR(255),
  goal_priority INTEGER,
  goal_target_amount DECIMAL(19,4),
  goal_target_date DATE,
  goal_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- A presentation line on the balance sheet or income statement. Income statement lines carry the category: revenue, compensation or non-compensation.
CREATE TABLE financial_statement_line (
  id VARCHAR(64) NOT NULL,
  line_category VARCHAR(255),
  line_code VARCHAR(255),
  sort_order INTEGER,
  statement_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- An account in the chart of accounts with its type and normal balance.
CREATE TABLE g_l_account (
  id VARCHAR(64) NOT NULL,
  account_code VARCHAR(255),
  account_name VARCHAR(255),
  gl_account_type VARCHAR(255),
  in_chart_id VARCHAR(64),
  normal_balance VARCHAR(255),
  parent_account_id VARCHAR(64),
  presented_on_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- Source-reported product or registration classification, retained without inventing securities, positions or balances.
CREATE TABLE holding_classification (
  id VARCHAR(64) NOT NULL,
  classification_of_id VARCHAR(64),
  classification_value VARCHAR(255),
  PRIMARY KEY (id)
);

-- The relationship unit: parties served together. Top of the client roll-up and the usual basis for fee breakpoint aggregation.
CREATE TABLE household (
  id VARCHAR(64) NOT NULL,
  household_id_value VARCHAR(255),
  household_name VARCHAR(255),
  household_status VARCHAR(255),
  PRIMARY KEY (id)
);

-- Time-bounded membership of a party in a household. Membership confers neither legal ownership nor authority.
CREATE TABLE household_membership (
  id VARCHAR(64) NOT NULL,
  is_primary_member BOOLEAN,
  member_role VARCHAR(255),
  membership_household_id VARCHAR(64),
  membership_party_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- Customer identification (CIP) evidence: identity document checked, method, result and date. Does not store document images.
CREATE TABLE identity_verification (
  id VARCHAR(64) NOT NULL,
  id_document_number VARCHAR(255),
  id_document_type VARCHAR(255),
  id_expiry_date DATE,
  id_issuing_jurisdiction_id VARCHAR(64),
  proof_of_address_document_id VARCHAR(64),
  verification_date DATE,
  verification_method VARCHAR(255),
  verification_of_party_id VARCHAR(64),
  verification_result VARCHAR(255),
  PRIMARY KEY (id)
);

-- Recorded client or prospect interaction, including meeting context and evidence references.
CREATE TABLE interaction (
  id VARCHAR(64) NOT NULL,
  interaction_at TIMESTAMP,
  interaction_scheduled_at TIMESTAMP,
  interaction_status VARCHAR(255),
  interaction_type VARCHAR(255),
  interaction_with_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- A bill sent to a client for a billing group whose fees are not debited at the custodian.
CREATE TABLE invoice (
  id VARCHAR(64) NOT NULL,
  bill_to_party_id VARCHAR(64),
  collection_status VARCHAR(255),
  invoice_amount DECIMAL(19,4),
  invoice_date DATE,
  invoice_due_date DATE,
  invoice_for_group_id VARCHAR(64),
  invoice_number VARCHAR(255),
  open_amount DECIMAL(19,4),
  PRIMARY KEY (id)
);

-- A balanced entry posted to the ledger for a period, generated from an accounting event or entered natively in the ERP.
CREATE TABLE journal_entry (
  id VARCHAR(64) NOT NULL,
  applies_rule_id VARCHAR(64),
  entry_id_value VARCHAR(255),
  entry_period_id VARCHAR(64),
  entry_source VARCHAR(255),
  entry_state VARCHAR(255),
  generated_from_id VARCHAR(64),
  journal_type VARCHAR(255),
  posting_date DATE,
  reversal_date DATE,
  reverses_entry_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- One debit or credit line. Carries entity, cost center and, where the rule allows, advisor, office and product line. Carries no client keys.
CREATE TABLE journal_line (
  id VARCHAR(64) NOT NULL,
  credit_amount DECIMAL(19,4),
  debit_amount DECIMAL(19,4),
  line_account_id VARCHAR(64),
  line_advisor_id VARCHAR(64),
  line_cost_center_id VARCHAR(64),
  line_currency VARCHAR(255),
  line_entity_id VARCHAR(64),
  line_memo VARCHAR(255),
  line_of_id VARCHAR(64),
  line_office_id VARCHAR(64),
  line_product_line_id VARCHAR(64),
  line_profit_center_id VARCHAR(64),
  line_region_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- Country or US state. Used for client domicile, account jurisdiction and entity registration.
CREATE TABLE jurisdiction (
  id VARCHAR(64) NOT NULL,
  jurisdiction_code VARCHAR(255),
  PRIMARY KEY (id)
);

-- Records which dimension or field of a reporting entity's ERP carries each attribution tag (entity, office, advisor, product line, cost center, client). Describes where the ERP keeps a tag; it assigns none.
CREATE TABLE ledger_dimension_map (
  id VARCHAR(64) NOT NULL,
  dimension_map_for_entity_id VARCHAR(64),
  dimension_role VARCHAR(255),
  erp_dimension_name VARCHAR(255),
  PRIMARY KEY (id)
);

-- Identified event affecting a party or household, including occurrence date, type and evidence; event type is not an event identifier.
CREATE TABLE life_event (
  id VARCHAR(64) NOT NULL,
  life_event_affects_id VARCHAR(64),
  life_event_date DATE,
  life_event_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- A standing instruction for moving money from an account (SLOA, ACH, wire or journal), with payee, limits and status.
CREATE TABLE money_movement_instruction (
  id VARCHAR(64) NOT NULL,
  instruction_amount_limit DECIMAL(19,4),
  instruction_document_id VARCHAR(64),
  instruction_for_account_id VARCHAR(64),
  instruction_frequency VARCHAR(255),
  instruction_payee_name VARCHAR(255),
  instruction_signed_date DATE,
  instruction_status VARCHAR(255),
  instruction_type VARCHAR(255),
  payee_bank_account_last4 VARCHAR(255),
  PRIMARY KEY (id)
);

-- Interval for an observation or billing source extract; separate from a general-ledger accounting period.
CREATE TABLE observation_period (
  id VARCHAR(64) NOT NULL,
  observation_end DATE,
  observation_period_label VARCHAR(255),
  observation_start DATE,
  PRIMARY KEY (id)
);

-- A physical or virtual branch. Advisors belong to one office.
CREATE TABLE office (
  id VARCHAR(64) NOT NULL,
  in_region_id VARCHAR(64),
  office_code VARCHAR(255),
  PRIMARY KEY (id)
);

-- Candidate growth or service opportunity with evidence and review status; does not imply suitability or authority to act.
CREATE TABLE opportunity (
  id VARCHAR(64) NOT NULL,
  opportunity_for_id VARCHAR(64),
  opportunity_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- A typed, time-bounded relationship between two parties, such as spouse, trusted contact, attorney or accountant. It confers no account authority.
CREATE TABLE party_relationship (
  id VARCHAR(64) NOT NULL,
  party_relationship_type VARCHAR(255),
  relationship_from_party_id VARCHAR(64),
  relationship_to_party_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- Time-bounded client profile observation, including reported or modeled personal circumstances with field-level assertions.
CREATE TABLE person_profile (
  id VARCHAR(64) NOT NULL,
  modeled_age INTEGER,
  modeled_age_band VARCHAR(255),
  profile_of_person_id VARCHAR(64),
  reported_dependent_count INTEGER,
  reported_employment_status VARCHAR(255),
  reported_marital_status VARCHAR(255),
  reported_retirement_status VARCHAR(255),
  PRIMARY KEY (id)
);

-- Recorded review occurrence for a specified planning subject and review type; absence of a record does not prove no review occurred.
CREATE TABLE plan_review (
  id VARCHAR(64) NOT NULL,
  review_date DATE,
  review_of_id VARCHAR(64),
  review_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- Holding of a security in an account as of a date. Source of billable value and RAUM.
CREATE TABLE position (
  id VARCHAR(64) NOT NULL,
  as_of_date DATE,
  in_kind_transfer_eligible BOOLEAN,
  market_value DECIMAL(19,4),
  position_in_account_id VARCHAR(64),
  position_in_security_id VARCHAR(64),
  quantity DECIMAL(19,4),
  PRIMARY KEY (id)
);

-- Turns an accounting event type into a balanced journal entry: debit account, credit account and which attribution dimensions carry through.
CREATE TABLE posting_rule (
  id VARCHAR(64) NOT NULL,
  carries_attribution BOOLEAN,
  credit_account_id VARCHAR(64),
  debit_account_id VARCHAR(64),
  rule_event_type VARCHAR(255),
  rule_version VARCHAR(255),
  PRIMARY KEY (id)
);

-- Top of the product roll-up and the driver of the booking entity. Core: wealth advisory, trust services, tax and CFO services. Each product line is owned by one reporting entity.
CREATE TABLE product_line (
  id VARCHAR(64) NOT NULL,
  in_profit_center_id VARCHAR(64),
  model_status VARCHAR(255),
  owned_by_entity_id VARCHAR(64),
  product_line_name VARCHAR(255),
  PRIMARY KEY (id)
);

-- A management unit whose revenue and margin the firm reports, owned by one reporting entity. The firm sets its profit centers; codes come from the firm's ERP or management reporting.
CREATE TABLE profit_center (
  id VARCHAR(64) NOT NULL,
  profit_center_code VARCHAR(255),
  profit_center_name VARCHAR(255),
  profit_center_of_entity_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- Management geography grouping offices. Independent of legal entity: one region can serve several entities and one entity can span many regions.
CREATE TABLE region (
  id VARCHAR(64) NOT NULL,
  region_name VARCHAR(255),
  PRIMARY KEY (id)
);

-- A management or regulatory output the model must support.
CREATE TABLE report (
  id VARCHAR(64) NOT NULL,
  PRIMARY KEY (id)
);

-- A firm legal entity that keeps books: the SEC-registered adviser for wealth fees, a trust company, a tax and CFO services entity, alternatives or insurance entities, and the holding company they roll up to. Corporate hierarchy only, never a client hierarchy.
CREATE TABLE reporting_entity (
  id VARCHAR(64) NOT NULL,
  entity_name VARCHAR(255),
  entity_role VARCHAR(255),
  parent_entity_id VARCHAR(64),
  registered_in_id VARCHAR(64),
  sec_file_number VARCHAR(255),
  PRIMARY KEY (id)
);

-- Explicit context for hypothetical or modeled facts; excluded from actuals unless specifically requested.
CREATE TABLE scenario (
  id VARCHAR(64) NOT NULL,
  PRIMARY KEY (id)
);

-- Result of a sanctions, PEP or adverse-media screening of a party, with provider and date.
CREATE TABLE screening_result (
  id VARCHAR(64) NOT NULL,
  screened_party_id VARCHAR(64),
  screening_date DATE,
  screening_provider VARCHAR(255),
  screening_result VARCHAR(255),
  screening_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- A financial instrument held in an account, identified by CUSIP, ISIN or FIGI.
CREATE TABLE security (
  id VARCHAR(64) NOT NULL,
  cusip VARCHAR(255),
  figi VARCHAR(255),
  in_asset_class_id VARCHAR(64),
  isin VARCHAR(255),
  security_name VARCHAR(255),
  PRIMARY KEY (id)
);

-- Agreement for a household service, including product line and fee mechanism; service fees need not attach to a custodial account.
CREATE TABLE service_agreement (
  id VARCHAR(64) NOT NULL,
  agreed_fee_schedule_id VARCHAR(64),
  agreement_document_id VARCHAR(64),
  agreement_executed_date DATE,
  agreement_fee_mechanic_id VARCHAR(64),
  agreement_for_household_id VARCHAR(64),
  agreement_product_line_id VARCHAR(64),
  agreement_status VARCHAR(255),
  engagement_type VARCHAR(255),
  service_agreement_id_value VARCHAR(255),
  service_fee_mechanism VARCHAR(255),
  termination_notice_days INTEGER,
  PRIMARY KEY (id)
);

-- Client service request with status and subject; operational execution remains in partner platforms.
CREATE TABLE service_case (
  id VARCHAR(64) NOT NULL,
  case_closed_date DATE,
  case_for_id VARCHAR(64),
  case_opened_date DATE,
  case_target_date DATE,
  service_case_status VARCHAR(255),
  service_case_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- A charge for an agreed service and observation period; distinct from a custodial account and from payment or revenue recognition.
CREATE TABLE service_charge (
  id VARCHAR(64) NOT NULL,
  charge_currency VARCHAR(255),
  charge_in_bundle_id VARCHAR(64),
  charge_under_agreement_id VARCHAR(64),
  service_charge_amount DECIMAL(19,4),
  service_charge_period_end DATE,
  service_charge_period_start DATE,
  PRIMARY KEY (id)
);

-- Agreed service cadence for a household: review and reporting frequency and next review date.
CREATE TABLE service_plan (
  id VARCHAR(64) NOT NULL,
  next_review_date DATE,
  reporting_frequency VARCHAR(255),
  review_frequency VARCHAR(255),
  service_plan_for_household_id VARCHAR(64),
  PRIMARY KEY (id)
);

-- A service explicitly included in or excluded from a service agreement.
CREATE TABLE service_scope_item (
  id VARCHAR(64) NOT NULL,
  bundle_allocation_share DECIMAL(19,4),
  scope_inclusion VARCHAR(255),
  scope_item_of_id VARCHAR(64),
  scope_service_name VARCHAR(255),
  standalone_price DECIMAL(19,4),
  PRIMARY KEY (id)
);

-- Identifier qualified by source system, tenant and source object type, linked to one canonical record. Ambiguous matches require review.
CREATE TABLE source_identifier (
  id VARCHAR(64) NOT NULL,
  identifies_record_id VARCHAR(64),
  source_object_type VARCHAR(255),
  source_system_id_value VARCHAR(255),
  source_tenant_id_value VARCHAR(255),
  source_value VARCHAR(255),
  PRIMARY KEY (id)
);

-- Evidence of a source observation or extraction, including source locator and recorded time; content access is governed externally.
CREATE TABLE source_record (
  id VARCHAR(64) NOT NULL,
  source_locator VARCHAR(255),
  PRIMARY KEY (id)
);

-- The investment strategy or model an account follows. Links accounts to a product line.
CREATE TABLE strategy (
  id VARCHAR(64) NOT NULL,
  in_product_line_id VARCHAR(64),
  strategy_code VARCHAR(255),
  strategy_name VARCHAR(255),
  PRIMARY KEY (id)
);

-- Documented determination that an account strategy fits the client profile, with basis, result, approver and date.
CREATE TABLE suitability_determination (
  id VARCHAR(64) NOT NULL,
  suitability_approved_by_id VARCHAR(64),
  suitability_approved_strategy_id VARCHAR(64),
  suitability_based_on_id VARCHAR(64),
  suitability_determination_date DATE,
  suitability_for_account_id VARCHAR(64),
  suitability_ips_id VARCHAR(64),
  suitability_result VARCHAR(255),
  PRIMARY KEY (id)
);

-- Target weight for an asset class within a strategy, model portfolio or account, with optional tolerance bands.
CREATE TABLE target_allocation (
  id VARCHAR(64) NOT NULL,
  allocation_asset_class_id VARCHAR(64),
  max_weight DECIMAL(19,4),
  min_weight DECIMAL(19,4),
  target_allocation_of_id VARCHAR(64),
  target_weight DECIMAL(19,4),
  PRIMARY KEY (id)
);

-- A government tax identifier of a party (SSN, ITIN, EIN or foreign TIN). The full value is restricted personal data; the last four digits support matching.
CREATE TABLE tax_identifier (
  id VARCHAR(64) NOT NULL,
  tax_identifier_issuing_country VARCHAR(255),
  tax_identifier_last4 VARCHAR(255),
  tax_identifier_of_id VARCHAR(64),
  tax_identifier_type VARCHAR(255),
  tax_identifier_value VARCHAR(255),
  PRIMARY KEY (id)
);

-- A tax lot of a position with acquisition date, quantity and cost basis, used for tax-aware transition and gain analysis.
CREATE TABLE tax_lot (
  id VARCHAR(64) NOT NULL,
  lot_acquisition_date DATE,
  lot_cost_basis DECIMAL(19,4),
  lot_holding_period VARCHAR(255),
  lot_of_position_id VARCHAR(64),
  lot_quantity DECIMAL(19,4),
  lot_unrealized_gain_loss DECIMAL(19,4),
  PRIMARY KEY (id)
);

-- A trust or estate acting as a client or account owner.
CREATE TABLE trust (
  id VARCHAR(64) NOT NULL,
  trust_established_date DATE,
  trust_governing_jurisdiction_id VARCHAR(64),
  trust_name VARCHAR(255),
  trust_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- A testable check that data agrees across layers.
CREATE TABLE truth_contract (
  id VARCHAR(64) NOT NULL,
  PRIMARY KEY (id)
);

-- Dated monetary measure of a record with currency, methodology, scope and measure type. AUM, RAUM, net worth and market value are not interchangeable.
CREATE TABLE valuation (
  id VARCHAR(64) NOT NULL,
  valuation_amount DECIMAL(19,4),
  valuation_currency VARCHAR(255),
  valuation_date DATE,
  valuation_method VARCHAR(255),
  valuation_of_id VARCHAR(64),
  valuation_type VARCHAR(255),
  PRIMARY KEY (id)
);

-- Source evidence supporting the record or field-level assertion. (a record may cite several source records)
CREATE TABLE record__has_source_evidence (
  record_id VARCHAR(64) NOT NULL,
  source_record_id VARCHAR(64) NOT NULL,
  PRIMARY KEY (record_id, source_record_id)
);

-- Fee calculations billed on the invoice. (an invoice bills several fee calculations)
CREATE TABLE invoice__invoice_includes (
  invoice_id VARCHAR(64) NOT NULL,
  fee_calculation_id VARCHAR(64) NOT NULL,
  PRIMARY KEY (invoice_id, fee_calculation_id)
);

-- Service charge included in an invoice. (an invoice bills several service charges)
CREATE TABLE invoice__invoice_service_charge (
  invoice_id VARCHAR(64) NOT NULL,
  service_charge_id VARCHAR(64) NOT NULL,
  PRIMARY KEY (invoice_id, service_charge_id)
);

ALTER TABLE record ADD CONSTRAINT fk_record__in_scenario_id FOREIGN KEY (in_scenario_id) REFERENCES scenario (id);
ALTER TABLE record ADD CONSTRAINT fk_record__observed_in_period_id FOREIGN KEY (observed_in_period_id) REFERENCES observation_period (id);
ALTER TABLE account ADD CONSTRAINT fk_account__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE account ADD CONSTRAINT fk_account__account_jurisdiction_id FOREIGN KEY (account_jurisdiction_id) REFERENCES jurisdiction (id);
ALTER TABLE account ADD CONSTRAINT fk_account__advised_by_entity_id FOREIGN KEY (advised_by_entity_id) REFERENCES reporting_entity (id);
ALTER TABLE account ADD CONSTRAINT fk_account__follows_strategy_id FOREIGN KEY (follows_strategy_id) REFERENCES strategy (id);
ALTER TABLE account ADD CONSTRAINT fk_account__held_at_custodian_id FOREIGN KEY (held_at_custodian_id) REFERENCES custodian (id);
ALTER TABLE account ADD CONSTRAINT fk_account__in_billing_group_id FOREIGN KEY (in_billing_group_id) REFERENCES billing_group (id);
ALTER TABLE account_application ADD CONSTRAINT fk_account_application__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE account_application ADD CONSTRAINT fk_account_application__application_for_account_id FOREIGN KEY (application_for_account_id) REFERENCES account (id);
ALTER TABLE account_application ADD CONSTRAINT fk_account_application__application_submitted_to_id FOREIGN KEY (application_submitted_to_id) REFERENCES custodian (id);
ALTER TABLE account_balance ADD CONSTRAINT fk_account_balance__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE account_balance ADD CONSTRAINT fk_account_balance__balance_account_id FOREIGN KEY (balance_account_id) REFERENCES g_l_account (id);
ALTER TABLE account_balance ADD CONSTRAINT fk_account_balance__balance_entity_id FOREIGN KEY (balance_entity_id) REFERENCES reporting_entity (id);
ALTER TABLE account_balance ADD CONSTRAINT fk_account_balance__balance_period_id FOREIGN KEY (balance_period_id) REFERENCES accounting_period (id);
ALTER TABLE account_mapping ADD CONSTRAINT fk_account_mapping__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE account_mapping ADD CONSTRAINT fk_account_mapping__maps_from_account_id FOREIGN KEY (maps_from_account_id) REFERENCES g_l_account (id);
ALTER TABLE account_mapping ADD CONSTRAINT fk_account_mapping__maps_to_account_id FOREIGN KEY (maps_to_account_id) REFERENCES g_l_account (id);
ALTER TABLE account_mapping ADD CONSTRAINT fk_account_mapping__maps_to_statement_line_id FOREIGN KEY (maps_to_statement_line_id) REFERENCES financial_statement_line (id);
ALTER TABLE account_role ADD CONSTRAINT fk_account_role__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE account_role ADD CONSTRAINT fk_account_role__role_on_account_id FOREIGN KEY (role_on_account_id) REFERENCES account (id);
ALTER TABLE account_role ADD CONSTRAINT fk_account_role__role_played_by_id FOREIGN KEY (role_played_by_id) REFERENCES party (id);
ALTER TABLE account_transaction ADD CONSTRAINT fk_account_transaction__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE account_transaction ADD CONSTRAINT fk_account_transaction__transaction_in_security_id FOREIGN KEY (transaction_in_security_id) REFERENCES security (id);
ALTER TABLE account_transaction ADD CONSTRAINT fk_account_transaction__transaction_on_account_id FOREIGN KEY (transaction_on_account_id) REFERENCES account (id);
ALTER TABLE accounting_event ADD CONSTRAINT fk_accounting_event__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE accounting_event ADD CONSTRAINT fk_accounting_event__event_entity_id FOREIGN KEY (event_entity_id) REFERENCES reporting_entity (id);
ALTER TABLE accounting_event ADD CONSTRAINT fk_accounting_event__event_from_cash_id FOREIGN KEY (event_from_cash_id) REFERENCES cash_application (id);
ALTER TABLE accounting_event ADD CONSTRAINT fk_accounting_event__event_from_charge_id FOREIGN KEY (event_from_charge_id) REFERENCES service_charge (id);
ALTER TABLE accounting_event ADD CONSTRAINT fk_accounting_event__event_from_comp_id FOREIGN KEY (event_from_comp_id) REFERENCES advisor_compensation (id);
ALTER TABLE accounting_event ADD CONSTRAINT fk_accounting_event__event_from_fee_id FOREIGN KEY (event_from_fee_id) REFERENCES fee_calculation (id);
ALTER TABLE accounting_event ADD CONSTRAINT fk_accounting_event__event_period_id FOREIGN KEY (event_period_id) REFERENCES accounting_period (id);
ALTER TABLE accounting_period ADD CONSTRAINT fk_accounting_period__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE address ADD CONSTRAINT fk_address__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE address ADD CONSTRAINT fk_address__address_of_id FOREIGN KEY (address_of_id) REFERENCES record (id);
ALTER TABLE party ADD CONSTRAINT fk_party__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE party ADD CONSTRAINT fk_party__domiciled_in_id FOREIGN KEY (domiciled_in_id) REFERENCES jurisdiction (id);
ALTER TABLE party ADD CONSTRAINT fk_party__member_of_household_id FOREIGN KEY (member_of_household_id) REFERENCES household (id);
ALTER TABLE person ADD CONSTRAINT fk_person__id FOREIGN KEY (id) REFERENCES party (id);
ALTER TABLE staff_member ADD CONSTRAINT fk_staff_member__id FOREIGN KEY (id) REFERENCES person (id);
ALTER TABLE advisor ADD CONSTRAINT fk_advisor__id FOREIGN KEY (id) REFERENCES staff_member (id);
ALTER TABLE advisor ADD CONSTRAINT fk_advisor__based_in_office_id FOREIGN KEY (based_in_office_id) REFERENCES office (id);
ALTER TABLE advisor ADD CONSTRAINT fk_advisor__employed_by_id FOREIGN KEY (employed_by_id) REFERENCES reporting_entity (id);
ALTER TABLE advisor ADD CONSTRAINT fk_advisor__paid_under_plan_id FOREIGN KEY (paid_under_plan_id) REFERENCES compensation_plan (id);
ALTER TABLE advisor_action ADD CONSTRAINT fk_advisor_action__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE advisor_action ADD CONSTRAINT fk_advisor_action__action_affects_id FOREIGN KEY (action_affects_id) REFERENCES record (id);
ALTER TABLE advisor_action ADD CONSTRAINT fk_advisor_action__action_by_advisor_id FOREIGN KEY (action_by_advisor_id) REFERENCES advisor (id);
ALTER TABLE advisor_action ADD CONSTRAINT fk_advisor_action__action_for_event_id FOREIGN KEY (action_for_event_id) REFERENCES life_event (id);
ALTER TABLE advisor_assignment ADD CONSTRAINT fk_advisor_assignment__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE advisor_assignment ADD CONSTRAINT fk_advisor_assignment__account_exception_id FOREIGN KEY (account_exception_id) REFERENCES account (id);
ALTER TABLE advisor_assignment ADD CONSTRAINT fk_advisor_assignment__assigned_advisor_id FOREIGN KEY (assigned_advisor_id) REFERENCES advisor (id);
ALTER TABLE advisor_assignment ADD CONSTRAINT fk_advisor_assignment__assigned_household_id FOREIGN KEY (assigned_household_id) REFERENCES household (id);
ALTER TABLE advisor_assignment ADD CONSTRAINT fk_advisor_assignment__assignment_product_line_id FOREIGN KEY (assignment_product_line_id) REFERENCES product_line (id);
ALTER TABLE advisor_compensation ADD CONSTRAINT fk_advisor_compensation__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE advisor_compensation ADD CONSTRAINT fk_advisor_compensation__comp_for_advisor_id FOREIGN KEY (comp_for_advisor_id) REFERENCES advisor (id);
ALTER TABLE advisor_compensation ADD CONSTRAINT fk_advisor_compensation__comp_period_id FOREIGN KEY (comp_period_id) REFERENCES accounting_period (id);
ALTER TABLE advisor_compensation ADD CONSTRAINT fk_advisor_compensation__comp_under_plan_id FOREIGN KEY (comp_under_plan_id) REFERENCES compensation_plan (id);
ALTER TABLE assertion ADD CONSTRAINT fk_assertion__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE assertion ADD CONSTRAINT fk_assertion__assertion_subject_id FOREIGN KEY (assertion_subject_id) REFERENCES record (id);
ALTER TABLE assessment ADD CONSTRAINT fk_assessment__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE assessment ADD CONSTRAINT fk_assessment__assessment_of_id FOREIGN KEY (assessment_of_id) REFERENCES record (id);
ALTER TABLE asset_class ADD CONSTRAINT fk_asset_class__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE asset_transfer ADD CONSTRAINT fk_asset_transfer__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE asset_transfer ADD CONSTRAINT fk_asset_transfer__ceding_custodian_id FOREIGN KEY (ceding_custodian_id) REFERENCES custodian (id);
ALTER TABLE asset_transfer ADD CONSTRAINT fk_asset_transfer__transfer_form_id FOREIGN KEY (transfer_form_id) REFERENCES client_document (id);
ALTER TABLE asset_transfer ADD CONSTRAINT fk_asset_transfer__transfer_into_account_id FOREIGN KEY (transfer_into_account_id) REFERENCES account (id);
ALTER TABLE billing_authorization ADD CONSTRAINT fk_billing_authorization__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE billing_authorization ADD CONSTRAINT fk_billing_authorization__billing_authorization_for_id FOREIGN KEY (billing_authorization_for_id) REFERENCES account (id);
ALTER TABLE billing_authorization ADD CONSTRAINT fk_billing_authorization__billing_authorization_signed_by_id FOREIGN KEY (billing_authorization_signed_by_id) REFERENCES party (id);
ALTER TABLE billing_group ADD CONSTRAINT fk_billing_group__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE billing_group ADD CONSTRAINT fk_billing_group__group_of_household_id FOREIGN KEY (group_of_household_id) REFERENCES household (id);
ALTER TABLE billing_group ADD CONSTRAINT fk_billing_group__uses_fee_schedule_id FOREIGN KEY (uses_fee_schedule_id) REFERENCES fee_schedule (id);
ALTER TABLE budget_line ADD CONSTRAINT fk_budget_line__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE budget_line ADD CONSTRAINT fk_budget_line__budget_account_id FOREIGN KEY (budget_account_id) REFERENCES g_l_account (id);
ALTER TABLE budget_line ADD CONSTRAINT fk_budget_line__budget_cost_center_id FOREIGN KEY (budget_cost_center_id) REFERENCES cost_center (id);
ALTER TABLE budget_line ADD CONSTRAINT fk_budget_line__budget_entity_id FOREIGN KEY (budget_entity_id) REFERENCES reporting_entity (id);
ALTER TABLE budget_line ADD CONSTRAINT fk_budget_line__budget_period_id FOREIGN KEY (budget_period_id) REFERENCES accounting_period (id);
ALTER TABLE case_milestone ADD CONSTRAINT fk_case_milestone__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE case_milestone ADD CONSTRAINT fk_case_milestone__milestone_assigned_to_id FOREIGN KEY (milestone_assigned_to_id) REFERENCES staff_member (id);
ALTER TABLE case_milestone ADD CONSTRAINT fk_case_milestone__milestone_of_case_id FOREIGN KEY (milestone_of_case_id) REFERENCES service_case (id);
ALTER TABLE cash_application ADD CONSTRAINT fk_cash_application__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE cash_application ADD CONSTRAINT fk_cash_application__applied_to_fee_id FOREIGN KEY (applied_to_fee_id) REFERENCES fee_calculation (id);
ALTER TABLE cash_application ADD CONSTRAINT fk_cash_application__applied_to_invoice_id FOREIGN KEY (applied_to_invoice_id) REFERENCES invoice (id);
ALTER TABLE cash_application ADD CONSTRAINT fk_cash_application__applies_receipt_id FOREIGN KEY (applies_receipt_id) REFERENCES cash_receipt (id);
ALTER TABLE cash_receipt ADD CONSTRAINT fk_cash_receipt__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE cash_receipt ADD CONSTRAINT fk_cash_receipt__received_from_party_id FOREIGN KEY (received_from_party_id) REFERENCES party (id);
ALTER TABLE cash_receipt ADD CONSTRAINT fk_cash_receipt__settled_by_transaction_id FOREIGN KEY (settled_by_transaction_id) REFERENCES account_transaction (id);
ALTER TABLE chart_of_accounts ADD CONSTRAINT fk_chart_of_accounts__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE chart_of_accounts ADD CONSTRAINT fk_chart_of_accounts__chart_of_entity_id FOREIGN KEY (chart_of_entity_id) REFERENCES reporting_entity (id);
ALTER TABLE client_document ADD CONSTRAINT fk_client_document__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE client_document ADD CONSTRAINT fk_client_document__document_for_household_id FOREIGN KEY (document_for_household_id) REFERENCES household (id);
ALTER TABLE client_document ADD CONSTRAINT fk_client_document__document_for_party_id FOREIGN KEY (document_for_party_id) REFERENCES party (id);
ALTER TABLE compensation_plan ADD CONSTRAINT fk_compensation_plan__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE contact_point ADD CONSTRAINT fk_contact_point__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE contact_point ADD CONSTRAINT fk_contact_point__contact_point_of_id FOREIGN KEY (contact_point_of_id) REFERENCES party (id);
ALTER TABLE cost_center ADD CONSTRAINT fk_cost_center__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE cost_center ADD CONSTRAINT fk_cost_center__cost_center_of_entity_id FOREIGN KEY (cost_center_of_entity_id) REFERENCES reporting_entity (id);
ALTER TABLE cost_center ADD CONSTRAINT fk_cost_center__cost_center_office_id FOREIGN KEY (cost_center_office_id) REFERENCES office (id);
ALTER TABLE organization ADD CONSTRAINT fk_organization__id FOREIGN KEY (id) REFERENCES party (id);
ALTER TABLE organization ADD CONSTRAINT fk_organization__formation_jurisdiction_id FOREIGN KEY (formation_jurisdiction_id) REFERENCES jurisdiction (id);
ALTER TABLE custodian ADD CONSTRAINT fk_custodian__id FOREIGN KEY (id) REFERENCES organization (id);
ALTER TABLE dependent_relationship ADD CONSTRAINT fk_dependent_relationship__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE dependent_relationship ADD CONSTRAINT fk_dependent_relationship__dependent_of_person_id FOREIGN KEY (dependent_of_person_id) REFERENCES person (id);
ALTER TABLE dependent_relationship ADD CONSTRAINT fk_dependent_relationship__dependent_person_id FOREIGN KEY (dependent_person_id) REFERENCES person (id);
ALTER TABLE digital_access_enrollment ADD CONSTRAINT fk_digital_access_enrollment__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE digital_access_enrollment ADD CONSTRAINT fk_digital_access_enrollment__enrollment_for_party_id FOREIGN KEY (enrollment_for_party_id) REFERENCES party (id);
ALTER TABLE disclosure_delivery ADD CONSTRAINT fk_disclosure_delivery__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE disclosure_delivery ADD CONSTRAINT fk_disclosure_delivery__disclosure_delivered_to_id FOREIGN KEY (disclosure_delivered_to_id) REFERENCES party (id);
ALTER TABLE disclosure_delivery ADD CONSTRAINT fk_disclosure_delivery__disclosure_document_id FOREIGN KEY (disclosure_document_id) REFERENCES client_document (id);
ALTER TABLE document_assessment ADD CONSTRAINT fk_document_assessment__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE document_assessment ADD CONSTRAINT fk_document_assessment__assessed_document_id FOREIGN KEY (assessed_document_id) REFERENCES client_document (id);
ALTER TABLE document_assessment ADD CONSTRAINT fk_document_assessment__document_assessment_of_id FOREIGN KEY (document_assessment_of_id) REFERENCES record (id);
ALTER TABLE fee_bundle ADD CONSTRAINT fk_fee_bundle__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE fee_calculation ADD CONSTRAINT fk_fee_calculation__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE fee_calculation ADD CONSTRAINT fk_fee_calculation__adjustment_approved_by_id FOREIGN KEY (adjustment_approved_by_id) REFERENCES staff_member (id);
ALTER TABLE fee_calculation ADD CONSTRAINT fk_fee_calculation__calculated_for_account_id FOREIGN KEY (calculated_for_account_id) REFERENCES account (id);
ALTER TABLE fee_calculation ADD CONSTRAINT fk_fee_calculation__calculated_for_group_id FOREIGN KEY (calculated_for_group_id) REFERENCES billing_group (id);
ALTER TABLE fee_calculation ADD CONSTRAINT fk_fee_calculation__calculated_using_schedule_id FOREIGN KEY (calculated_using_schedule_id) REFERENCES fee_schedule (id);
ALTER TABLE fee_mechanic ADD CONSTRAINT fk_fee_mechanic__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE fee_schedule ADD CONSTRAINT fk_fee_schedule__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE fee_schedule ADD CONSTRAINT fk_fee_schedule__fee_mechanic_id FOREIGN KEY (fee_mechanic_id) REFERENCES fee_mechanic (id);
ALTER TABLE fee_schedule ADD CONSTRAINT fk_fee_schedule__for_product_line_id FOREIGN KEY (for_product_line_id) REFERENCES product_line (id);
ALTER TABLE fee_schedule_assignment ADD CONSTRAINT fk_fee_schedule_assignment__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE fee_schedule_assignment ADD CONSTRAINT fk_fee_schedule_assignment__assigned_fee_schedule_id FOREIGN KEY (assigned_fee_schedule_id) REFERENCES fee_schedule (id);
ALTER TABLE fee_schedule_assignment ADD CONSTRAINT fk_fee_schedule_assignment__schedule_assigned_to_id FOREIGN KEY (schedule_assigned_to_id) REFERENCES billing_group (id);
ALTER TABLE fee_tier ADD CONSTRAINT fk_fee_tier__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE fee_tier ADD CONSTRAINT fk_fee_tier__tier_of_id FOREIGN KEY (tier_of_id) REFERENCES fee_schedule (id);
ALTER TABLE financial_goal ADD CONSTRAINT fk_financial_goal__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE financial_goal ADD CONSTRAINT fk_financial_goal__goal_for_id FOREIGN KEY (goal_for_id) REFERENCES record (id);
ALTER TABLE financial_statement_line ADD CONSTRAINT fk_financial_statement_line__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE g_l_account ADD CONSTRAINT fk_g_l_account__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE g_l_account ADD CONSTRAINT fk_g_l_account__in_chart_id FOREIGN KEY (in_chart_id) REFERENCES chart_of_accounts (id);
ALTER TABLE g_l_account ADD CONSTRAINT fk_g_l_account__parent_account_id FOREIGN KEY (parent_account_id) REFERENCES g_l_account (id);
ALTER TABLE g_l_account ADD CONSTRAINT fk_g_l_account__presented_on_id FOREIGN KEY (presented_on_id) REFERENCES financial_statement_line (id);
ALTER TABLE holding_classification ADD CONSTRAINT fk_holding_classification__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE holding_classification ADD CONSTRAINT fk_holding_classification__classification_of_id FOREIGN KEY (classification_of_id) REFERENCES record (id);
ALTER TABLE household ADD CONSTRAINT fk_household__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE household_membership ADD CONSTRAINT fk_household_membership__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE household_membership ADD CONSTRAINT fk_household_membership__membership_household_id FOREIGN KEY (membership_household_id) REFERENCES household (id);
ALTER TABLE household_membership ADD CONSTRAINT fk_household_membership__membership_party_id FOREIGN KEY (membership_party_id) REFERENCES party (id);
ALTER TABLE identity_verification ADD CONSTRAINT fk_identity_verification__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE identity_verification ADD CONSTRAINT fk_identity_verification__id_issuing_jurisdiction_id FOREIGN KEY (id_issuing_jurisdiction_id) REFERENCES jurisdiction (id);
ALTER TABLE identity_verification ADD CONSTRAINT fk_identity_verification__proof_of_address_document_id FOREIGN KEY (proof_of_address_document_id) REFERENCES client_document (id);
ALTER TABLE identity_verification ADD CONSTRAINT fk_identity_verification__verification_of_party_id FOREIGN KEY (verification_of_party_id) REFERENCES party (id);
ALTER TABLE interaction ADD CONSTRAINT fk_interaction__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE interaction ADD CONSTRAINT fk_interaction__interaction_with_id FOREIGN KEY (interaction_with_id) REFERENCES party (id);
ALTER TABLE invoice ADD CONSTRAINT fk_invoice__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE invoice ADD CONSTRAINT fk_invoice__bill_to_party_id FOREIGN KEY (bill_to_party_id) REFERENCES party (id);
ALTER TABLE invoice ADD CONSTRAINT fk_invoice__invoice_for_group_id FOREIGN KEY (invoice_for_group_id) REFERENCES billing_group (id);
ALTER TABLE journal_entry ADD CONSTRAINT fk_journal_entry__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE journal_entry ADD CONSTRAINT fk_journal_entry__applies_rule_id FOREIGN KEY (applies_rule_id) REFERENCES posting_rule (id);
ALTER TABLE journal_entry ADD CONSTRAINT fk_journal_entry__entry_period_id FOREIGN KEY (entry_period_id) REFERENCES accounting_period (id);
ALTER TABLE journal_entry ADD CONSTRAINT fk_journal_entry__generated_from_id FOREIGN KEY (generated_from_id) REFERENCES accounting_event (id);
ALTER TABLE journal_entry ADD CONSTRAINT fk_journal_entry__reverses_entry_id FOREIGN KEY (reverses_entry_id) REFERENCES journal_entry (id);
ALTER TABLE journal_line ADD CONSTRAINT fk_journal_line__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE journal_line ADD CONSTRAINT fk_journal_line__line_account_id FOREIGN KEY (line_account_id) REFERENCES g_l_account (id);
ALTER TABLE journal_line ADD CONSTRAINT fk_journal_line__line_advisor_id FOREIGN KEY (line_advisor_id) REFERENCES advisor (id);
ALTER TABLE journal_line ADD CONSTRAINT fk_journal_line__line_cost_center_id FOREIGN KEY (line_cost_center_id) REFERENCES cost_center (id);
ALTER TABLE journal_line ADD CONSTRAINT fk_journal_line__line_entity_id FOREIGN KEY (line_entity_id) REFERENCES reporting_entity (id);
ALTER TABLE journal_line ADD CONSTRAINT fk_journal_line__line_of_id FOREIGN KEY (line_of_id) REFERENCES journal_entry (id);
ALTER TABLE journal_line ADD CONSTRAINT fk_journal_line__line_office_id FOREIGN KEY (line_office_id) REFERENCES office (id);
ALTER TABLE journal_line ADD CONSTRAINT fk_journal_line__line_product_line_id FOREIGN KEY (line_product_line_id) REFERENCES product_line (id);
ALTER TABLE journal_line ADD CONSTRAINT fk_journal_line__line_profit_center_id FOREIGN KEY (line_profit_center_id) REFERENCES profit_center (id);
ALTER TABLE journal_line ADD CONSTRAINT fk_journal_line__line_region_id FOREIGN KEY (line_region_id) REFERENCES region (id);
ALTER TABLE jurisdiction ADD CONSTRAINT fk_jurisdiction__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE ledger_dimension_map ADD CONSTRAINT fk_ledger_dimension_map__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE ledger_dimension_map ADD CONSTRAINT fk_ledger_dimension_map__dimension_map_for_entity_id FOREIGN KEY (dimension_map_for_entity_id) REFERENCES reporting_entity (id);
ALTER TABLE life_event ADD CONSTRAINT fk_life_event__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE life_event ADD CONSTRAINT fk_life_event__life_event_affects_id FOREIGN KEY (life_event_affects_id) REFERENCES record (id);
ALTER TABLE money_movement_instruction ADD CONSTRAINT fk_money_movement_instruction__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE money_movement_instruction ADD CONSTRAINT fk_money_movement_instruction__instruction_document_id FOREIGN KEY (instruction_document_id) REFERENCES client_document (id);
ALTER TABLE money_movement_instruction ADD CONSTRAINT fk_money_movement_instruction__instruction_for_account_id FOREIGN KEY (instruction_for_account_id) REFERENCES account (id);
ALTER TABLE observation_period ADD CONSTRAINT fk_observation_period__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE office ADD CONSTRAINT fk_office__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE office ADD CONSTRAINT fk_office__in_region_id FOREIGN KEY (in_region_id) REFERENCES region (id);
ALTER TABLE opportunity ADD CONSTRAINT fk_opportunity__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE opportunity ADD CONSTRAINT fk_opportunity__opportunity_for_id FOREIGN KEY (opportunity_for_id) REFERENCES record (id);
ALTER TABLE party_relationship ADD CONSTRAINT fk_party_relationship__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE party_relationship ADD CONSTRAINT fk_party_relationship__relationship_from_party_id FOREIGN KEY (relationship_from_party_id) REFERENCES party (id);
ALTER TABLE party_relationship ADD CONSTRAINT fk_party_relationship__relationship_to_party_id FOREIGN KEY (relationship_to_party_id) REFERENCES party (id);
ALTER TABLE person_profile ADD CONSTRAINT fk_person_profile__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE person_profile ADD CONSTRAINT fk_person_profile__profile_of_person_id FOREIGN KEY (profile_of_person_id) REFERENCES person (id);
ALTER TABLE plan_review ADD CONSTRAINT fk_plan_review__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE plan_review ADD CONSTRAINT fk_plan_review__review_of_id FOREIGN KEY (review_of_id) REFERENCES record (id);
ALTER TABLE position ADD CONSTRAINT fk_position__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE position ADD CONSTRAINT fk_position__position_in_account_id FOREIGN KEY (position_in_account_id) REFERENCES account (id);
ALTER TABLE position ADD CONSTRAINT fk_position__position_in_security_id FOREIGN KEY (position_in_security_id) REFERENCES security (id);
ALTER TABLE posting_rule ADD CONSTRAINT fk_posting_rule__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE posting_rule ADD CONSTRAINT fk_posting_rule__credit_account_id FOREIGN KEY (credit_account_id) REFERENCES g_l_account (id);
ALTER TABLE posting_rule ADD CONSTRAINT fk_posting_rule__debit_account_id FOREIGN KEY (debit_account_id) REFERENCES g_l_account (id);
ALTER TABLE product_line ADD CONSTRAINT fk_product_line__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE product_line ADD CONSTRAINT fk_product_line__in_profit_center_id FOREIGN KEY (in_profit_center_id) REFERENCES profit_center (id);
ALTER TABLE product_line ADD CONSTRAINT fk_product_line__owned_by_entity_id FOREIGN KEY (owned_by_entity_id) REFERENCES reporting_entity (id);
ALTER TABLE profit_center ADD CONSTRAINT fk_profit_center__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE profit_center ADD CONSTRAINT fk_profit_center__profit_center_of_entity_id FOREIGN KEY (profit_center_of_entity_id) REFERENCES reporting_entity (id);
ALTER TABLE region ADD CONSTRAINT fk_region__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE report ADD CONSTRAINT fk_report__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE reporting_entity ADD CONSTRAINT fk_reporting_entity__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE reporting_entity ADD CONSTRAINT fk_reporting_entity__parent_entity_id FOREIGN KEY (parent_entity_id) REFERENCES reporting_entity (id);
ALTER TABLE reporting_entity ADD CONSTRAINT fk_reporting_entity__registered_in_id FOREIGN KEY (registered_in_id) REFERENCES jurisdiction (id);
ALTER TABLE scenario ADD CONSTRAINT fk_scenario__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE screening_result ADD CONSTRAINT fk_screening_result__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE screening_result ADD CONSTRAINT fk_screening_result__screened_party_id FOREIGN KEY (screened_party_id) REFERENCES party (id);
ALTER TABLE security ADD CONSTRAINT fk_security__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE security ADD CONSTRAINT fk_security__in_asset_class_id FOREIGN KEY (in_asset_class_id) REFERENCES asset_class (id);
ALTER TABLE service_agreement ADD CONSTRAINT fk_service_agreement__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE service_agreement ADD CONSTRAINT fk_service_agreement__agreed_fee_schedule_id FOREIGN KEY (agreed_fee_schedule_id) REFERENCES fee_schedule (id);
ALTER TABLE service_agreement ADD CONSTRAINT fk_service_agreement__agreement_document_id FOREIGN KEY (agreement_document_id) REFERENCES client_document (id);
ALTER TABLE service_agreement ADD CONSTRAINT fk_service_agreement__agreement_fee_mechanic_id FOREIGN KEY (agreement_fee_mechanic_id) REFERENCES fee_mechanic (id);
ALTER TABLE service_agreement ADD CONSTRAINT fk_service_agreement__agreement_for_household_id FOREIGN KEY (agreement_for_household_id) REFERENCES household (id);
ALTER TABLE service_agreement ADD CONSTRAINT fk_service_agreement__agreement_product_line_id FOREIGN KEY (agreement_product_line_id) REFERENCES product_line (id);
ALTER TABLE service_case ADD CONSTRAINT fk_service_case__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE service_case ADD CONSTRAINT fk_service_case__case_for_id FOREIGN KEY (case_for_id) REFERENCES record (id);
ALTER TABLE service_charge ADD CONSTRAINT fk_service_charge__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE service_charge ADD CONSTRAINT fk_service_charge__charge_in_bundle_id FOREIGN KEY (charge_in_bundle_id) REFERENCES fee_bundle (id);
ALTER TABLE service_charge ADD CONSTRAINT fk_service_charge__charge_under_agreement_id FOREIGN KEY (charge_under_agreement_id) REFERENCES service_agreement (id);
ALTER TABLE service_plan ADD CONSTRAINT fk_service_plan__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE service_plan ADD CONSTRAINT fk_service_plan__service_plan_for_household_id FOREIGN KEY (service_plan_for_household_id) REFERENCES household (id);
ALTER TABLE service_scope_item ADD CONSTRAINT fk_service_scope_item__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE service_scope_item ADD CONSTRAINT fk_service_scope_item__scope_item_of_id FOREIGN KEY (scope_item_of_id) REFERENCES service_agreement (id);
ALTER TABLE source_identifier ADD CONSTRAINT fk_source_identifier__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE source_identifier ADD CONSTRAINT fk_source_identifier__identifies_record_id FOREIGN KEY (identifies_record_id) REFERENCES record (id);
ALTER TABLE source_record ADD CONSTRAINT fk_source_record__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE strategy ADD CONSTRAINT fk_strategy__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE strategy ADD CONSTRAINT fk_strategy__in_product_line_id FOREIGN KEY (in_product_line_id) REFERENCES product_line (id);
ALTER TABLE suitability_determination ADD CONSTRAINT fk_suitability_determination__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE suitability_determination ADD CONSTRAINT fk_suitability_determination__suitability_approved_by_id FOREIGN KEY (suitability_approved_by_id) REFERENCES staff_member (id);
ALTER TABLE suitability_determination ADD CONSTRAINT fk_suitability_determination__suitability_approved_strategy_id FOREIGN KEY (suitability_approved_strategy_id) REFERENCES strategy (id);
ALTER TABLE suitability_determination ADD CONSTRAINT fk_suitability_determination__suitability_based_on_id FOREIGN KEY (suitability_based_on_id) REFERENCES assessment (id);
ALTER TABLE suitability_determination ADD CONSTRAINT fk_suitability_determination__suitability_for_account_id FOREIGN KEY (suitability_for_account_id) REFERENCES account (id);
ALTER TABLE suitability_determination ADD CONSTRAINT fk_suitability_determination__suitability_ips_id FOREIGN KEY (suitability_ips_id) REFERENCES client_document (id);
ALTER TABLE target_allocation ADD CONSTRAINT fk_target_allocation__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE target_allocation ADD CONSTRAINT fk_target_allocation__allocation_asset_class_id FOREIGN KEY (allocation_asset_class_id) REFERENCES asset_class (id);
ALTER TABLE target_allocation ADD CONSTRAINT fk_target_allocation__target_allocation_of_id FOREIGN KEY (target_allocation_of_id) REFERENCES record (id);
ALTER TABLE tax_identifier ADD CONSTRAINT fk_tax_identifier__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE tax_identifier ADD CONSTRAINT fk_tax_identifier__tax_identifier_of_id FOREIGN KEY (tax_identifier_of_id) REFERENCES party (id);
ALTER TABLE tax_lot ADD CONSTRAINT fk_tax_lot__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE tax_lot ADD CONSTRAINT fk_tax_lot__lot_of_position_id FOREIGN KEY (lot_of_position_id) REFERENCES position (id);
ALTER TABLE trust ADD CONSTRAINT fk_trust__id FOREIGN KEY (id) REFERENCES party (id);
ALTER TABLE trust ADD CONSTRAINT fk_trust__trust_governing_jurisdiction_id FOREIGN KEY (trust_governing_jurisdiction_id) REFERENCES jurisdiction (id);
ALTER TABLE truth_contract ADD CONSTRAINT fk_truth_contract__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE valuation ADD CONSTRAINT fk_valuation__id FOREIGN KEY (id) REFERENCES record (id);
ALTER TABLE valuation ADD CONSTRAINT fk_valuation__valuation_of_id FOREIGN KEY (valuation_of_id) REFERENCES record (id);
ALTER TABLE record__has_source_evidence ADD CONSTRAINT fk_record__has_source_evidence__record_id FOREIGN KEY (record_id) REFERENCES record (id);
ALTER TABLE record__has_source_evidence ADD CONSTRAINT fk_record__has_source_evidence__source_record_id FOREIGN KEY (source_record_id) REFERENCES source_record (id);
ALTER TABLE invoice__invoice_includes ADD CONSTRAINT fk_invoice__invoice_includes__invoice_id FOREIGN KEY (invoice_id) REFERENCES invoice (id);
ALTER TABLE invoice__invoice_includes ADD CONSTRAINT fk_invoice__invoice_includes__fee_calculation_id FOREIGN KEY (fee_calculation_id) REFERENCES fee_calculation (id);
ALTER TABLE invoice__invoice_service_charge ADD CONSTRAINT fk_invoice__invoice_service_charge__invoice_id FOREIGN KEY (invoice_id) REFERENCES invoice (id);
ALTER TABLE invoice__invoice_service_charge ADD CONSTRAINT fk_invoice__invoice_service_charge__service_charge_id FOREIGN KEY (service_charge_id) REFERENCES service_charge (id);

CREATE INDEX ix_record__in_scenario_id ON record (in_scenario_id);
CREATE INDEX ix_record__observed_in_period_id ON record (observed_in_period_id);
CREATE INDEX ix_account__account_jurisdiction_id ON account (account_jurisdiction_id);
CREATE INDEX ix_account__advised_by_entity_id ON account (advised_by_entity_id);
CREATE INDEX ix_account__follows_strategy_id ON account (follows_strategy_id);
CREATE INDEX ix_account__held_at_custodian_id ON account (held_at_custodian_id);
CREATE INDEX ix_account__in_billing_group_id ON account (in_billing_group_id);
CREATE INDEX ix_account__account_id_value ON account (account_id_value);
CREATE INDEX ix_account_application__application_for_account_id ON account_application (application_for_account_id);
CREATE INDEX ix_account_application__application_submitted_to_id ON account_application (application_submitted_to_id);
CREATE INDEX ix_account_balance__balance_account_id ON account_balance (balance_account_id);
CREATE INDEX ix_account_balance__balance_entity_id ON account_balance (balance_entity_id);
CREATE INDEX ix_account_balance__balance_period_id ON account_balance (balance_period_id);
CREATE INDEX ix_account_mapping__maps_from_account_id ON account_mapping (maps_from_account_id);
CREATE INDEX ix_account_mapping__maps_to_account_id ON account_mapping (maps_to_account_id);
CREATE INDEX ix_account_mapping__maps_to_statement_line_id ON account_mapping (maps_to_statement_line_id);
CREATE INDEX ix_account_role__role_on_account_id ON account_role (role_on_account_id);
CREATE INDEX ix_account_role__role_played_by_id ON account_role (role_played_by_id);
CREATE INDEX ix_account_transaction__transaction_in_security_id ON account_transaction (transaction_in_security_id);
CREATE INDEX ix_account_transaction__transaction_on_account_id ON account_transaction (transaction_on_account_id);
CREATE INDEX ix_account_transaction__transaction_id_value ON account_transaction (transaction_id_value);
CREATE INDEX ix_accounting_event__event_entity_id ON accounting_event (event_entity_id);
CREATE INDEX ix_accounting_event__event_from_cash_id ON accounting_event (event_from_cash_id);
CREATE INDEX ix_accounting_event__event_from_charge_id ON accounting_event (event_from_charge_id);
CREATE INDEX ix_accounting_event__event_from_comp_id ON accounting_event (event_from_comp_id);
CREATE INDEX ix_accounting_event__event_from_fee_id ON accounting_event (event_from_fee_id);
CREATE INDEX ix_accounting_event__event_period_id ON accounting_event (event_period_id);
CREATE INDEX ix_address__address_of_id ON address (address_of_id);
CREATE INDEX ix_party__domiciled_in_id ON party (domiciled_in_id);
CREATE INDEX ix_party__member_of_household_id ON party (member_of_household_id);
CREATE INDEX ix_party__party_id_value ON party (party_id_value);
CREATE INDEX ix_advisor__based_in_office_id ON advisor (based_in_office_id);
CREATE INDEX ix_advisor__employed_by_id ON advisor (employed_by_id);
CREATE INDEX ix_advisor__paid_under_plan_id ON advisor (paid_under_plan_id);
CREATE INDEX ix_advisor__advisor_id_value ON advisor (advisor_id_value);
CREATE INDEX ix_advisor_action__action_affects_id ON advisor_action (action_affects_id);
CREATE INDEX ix_advisor_action__action_by_advisor_id ON advisor_action (action_by_advisor_id);
CREATE INDEX ix_advisor_action__action_for_event_id ON advisor_action (action_for_event_id);
CREATE INDEX ix_advisor_assignment__account_exception_id ON advisor_assignment (account_exception_id);
CREATE INDEX ix_advisor_assignment__assigned_advisor_id ON advisor_assignment (assigned_advisor_id);
CREATE INDEX ix_advisor_assignment__assigned_household_id ON advisor_assignment (assigned_household_id);
CREATE INDEX ix_advisor_assignment__assignment_product_line_id ON advisor_assignment (assignment_product_line_id);
CREATE INDEX ix_advisor_compensation__comp_for_advisor_id ON advisor_compensation (comp_for_advisor_id);
CREATE INDEX ix_advisor_compensation__comp_period_id ON advisor_compensation (comp_period_id);
CREATE INDEX ix_advisor_compensation__comp_under_plan_id ON advisor_compensation (comp_under_plan_id);
CREATE INDEX ix_assertion__assertion_subject_id ON assertion (assertion_subject_id);
CREATE INDEX ix_assessment__assessment_of_id ON assessment (assessment_of_id);
CREATE INDEX ix_asset_transfer__ceding_custodian_id ON asset_transfer (ceding_custodian_id);
CREATE INDEX ix_asset_transfer__transfer_form_id ON asset_transfer (transfer_form_id);
CREATE INDEX ix_asset_transfer__transfer_into_account_id ON asset_transfer (transfer_into_account_id);
CREATE INDEX ix_billing_authorization__billing_authorization_for_id ON billing_authorization (billing_authorization_for_id);
CREATE INDEX ix_billing_authorization__billing_authorization_signed_by_id ON billing_authorization (billing_authorization_signed_by_id);
CREATE INDEX ix_billing_group__group_of_household_id ON billing_group (group_of_household_id);
CREATE INDEX ix_billing_group__uses_fee_schedule_id ON billing_group (uses_fee_schedule_id);
CREATE INDEX ix_billing_group__billing_group_id_value ON billing_group (billing_group_id_value);
CREATE INDEX ix_budget_line__budget_account_id ON budget_line (budget_account_id);
CREATE INDEX ix_budget_line__budget_cost_center_id ON budget_line (budget_cost_center_id);
CREATE INDEX ix_budget_line__budget_entity_id ON budget_line (budget_entity_id);
CREATE INDEX ix_budget_line__budget_period_id ON budget_line (budget_period_id);
CREATE INDEX ix_case_milestone__milestone_assigned_to_id ON case_milestone (milestone_assigned_to_id);
CREATE INDEX ix_case_milestone__milestone_of_case_id ON case_milestone (milestone_of_case_id);
CREATE INDEX ix_cash_application__applied_to_fee_id ON cash_application (applied_to_fee_id);
CREATE INDEX ix_cash_application__applied_to_invoice_id ON cash_application (applied_to_invoice_id);
CREATE INDEX ix_cash_application__applies_receipt_id ON cash_application (applies_receipt_id);
CREATE INDEX ix_cash_receipt__received_from_party_id ON cash_receipt (received_from_party_id);
CREATE INDEX ix_cash_receipt__settled_by_transaction_id ON cash_receipt (settled_by_transaction_id);
CREATE INDEX ix_chart_of_accounts__chart_of_entity_id ON chart_of_accounts (chart_of_entity_id);
CREATE INDEX ix_client_document__document_for_household_id ON client_document (document_for_household_id);
CREATE INDEX ix_client_document__document_for_party_id ON client_document (document_for_party_id);
CREATE INDEX ix_contact_point__contact_point_of_id ON contact_point (contact_point_of_id);
CREATE INDEX ix_cost_center__cost_center_of_entity_id ON cost_center (cost_center_of_entity_id);
CREATE INDEX ix_cost_center__cost_center_office_id ON cost_center (cost_center_office_id);
CREATE INDEX ix_organization__formation_jurisdiction_id ON organization (formation_jurisdiction_id);
CREATE INDEX ix_dependent_relationship__dependent_of_person_id ON dependent_relationship (dependent_of_person_id);
CREATE INDEX ix_dependent_relationship__dependent_person_id ON dependent_relationship (dependent_person_id);
CREATE INDEX ix_digital_access_enrollment__enrollment_for_party_id ON digital_access_enrollment (enrollment_for_party_id);
CREATE INDEX ix_disclosure_delivery__disclosure_delivered_to_id ON disclosure_delivery (disclosure_delivered_to_id);
CREATE INDEX ix_disclosure_delivery__disclosure_document_id ON disclosure_delivery (disclosure_document_id);
CREATE INDEX ix_document_assessment__assessed_document_id ON document_assessment (assessed_document_id);
CREATE INDEX ix_document_assessment__document_assessment_of_id ON document_assessment (document_assessment_of_id);
CREATE INDEX ix_fee_bundle__fee_bundle_id_value ON fee_bundle (fee_bundle_id_value);
CREATE INDEX ix_fee_calculation__adjustment_approved_by_id ON fee_calculation (adjustment_approved_by_id);
CREATE INDEX ix_fee_calculation__calculated_for_account_id ON fee_calculation (calculated_for_account_id);
CREATE INDEX ix_fee_calculation__calculated_for_group_id ON fee_calculation (calculated_for_group_id);
CREATE INDEX ix_fee_calculation__calculated_using_schedule_id ON fee_calculation (calculated_using_schedule_id);
CREATE INDEX ix_fee_schedule__fee_mechanic_id ON fee_schedule (fee_mechanic_id);
CREATE INDEX ix_fee_schedule__for_product_line_id ON fee_schedule (for_product_line_id);
CREATE INDEX ix_fee_schedule_assignment__assigned_fee_schedule_id ON fee_schedule_assignment (assigned_fee_schedule_id);
CREATE INDEX ix_fee_schedule_assignment__schedule_assigned_to_id ON fee_schedule_assignment (schedule_assigned_to_id);
CREATE INDEX ix_fee_tier__tier_of_id ON fee_tier (tier_of_id);
CREATE INDEX ix_financial_goal__goal_for_id ON financial_goal (goal_for_id);
CREATE INDEX ix_g_l_account__in_chart_id ON g_l_account (in_chart_id);
CREATE INDEX ix_g_l_account__parent_account_id ON g_l_account (parent_account_id);
CREATE INDEX ix_g_l_account__presented_on_id ON g_l_account (presented_on_id);
CREATE INDEX ix_holding_classification__classification_of_id ON holding_classification (classification_of_id);
CREATE INDEX ix_household__household_id_value ON household (household_id_value);
CREATE INDEX ix_household_membership__membership_household_id ON household_membership (membership_household_id);
CREATE INDEX ix_household_membership__membership_party_id ON household_membership (membership_party_id);
CREATE INDEX ix_identity_verification__id_issuing_jurisdiction_id ON identity_verification (id_issuing_jurisdiction_id);
CREATE INDEX ix_identity_verification__proof_of_address_document_id ON identity_verification (proof_of_address_document_id);
CREATE INDEX ix_identity_verification__verification_of_party_id ON identity_verification (verification_of_party_id);
CREATE INDEX ix_interaction__interaction_with_id ON interaction (interaction_with_id);
CREATE INDEX ix_invoice__bill_to_party_id ON invoice (bill_to_party_id);
CREATE INDEX ix_invoice__invoice_for_group_id ON invoice (invoice_for_group_id);
CREATE INDEX ix_journal_entry__applies_rule_id ON journal_entry (applies_rule_id);
CREATE INDEX ix_journal_entry__entry_period_id ON journal_entry (entry_period_id);
CREATE INDEX ix_journal_entry__generated_from_id ON journal_entry (generated_from_id);
CREATE INDEX ix_journal_entry__reverses_entry_id ON journal_entry (reverses_entry_id);
CREATE INDEX ix_journal_line__line_account_id ON journal_line (line_account_id);
CREATE INDEX ix_journal_line__line_advisor_id ON journal_line (line_advisor_id);
CREATE INDEX ix_journal_line__line_cost_center_id ON journal_line (line_cost_center_id);
CREATE INDEX ix_journal_line__line_entity_id ON journal_line (line_entity_id);
CREATE INDEX ix_journal_line__line_of_id ON journal_line (line_of_id);
CREATE INDEX ix_journal_line__line_office_id ON journal_line (line_office_id);
CREATE INDEX ix_journal_line__line_product_line_id ON journal_line (line_product_line_id);
CREATE INDEX ix_journal_line__line_profit_center_id ON journal_line (line_profit_center_id);
CREATE INDEX ix_journal_line__line_region_id ON journal_line (line_region_id);
CREATE INDEX ix_ledger_dimension_map__dimension_map_for_entity_id ON ledger_dimension_map (dimension_map_for_entity_id);
CREATE INDEX ix_life_event__life_event_affects_id ON life_event (life_event_affects_id);
CREATE INDEX ix_money_movement_instruction__instruction_document_id ON money_movement_instruction (instruction_document_id);
CREATE INDEX ix_money_movement_instruction__instruction_for_account_id ON money_movement_instruction (instruction_for_account_id);
CREATE INDEX ix_office__in_region_id ON office (in_region_id);
CREATE INDEX ix_opportunity__opportunity_for_id ON opportunity (opportunity_for_id);
CREATE INDEX ix_party_relationship__relationship_from_party_id ON party_relationship (relationship_from_party_id);
CREATE INDEX ix_party_relationship__relationship_to_party_id ON party_relationship (relationship_to_party_id);
CREATE INDEX ix_person_profile__profile_of_person_id ON person_profile (profile_of_person_id);
CREATE INDEX ix_plan_review__review_of_id ON plan_review (review_of_id);
CREATE INDEX ix_position__position_in_account_id ON position (position_in_account_id);
CREATE INDEX ix_position__position_in_security_id ON position (position_in_security_id);
CREATE INDEX ix_posting_rule__credit_account_id ON posting_rule (credit_account_id);
CREATE INDEX ix_posting_rule__debit_account_id ON posting_rule (debit_account_id);
CREATE INDEX ix_product_line__in_profit_center_id ON product_line (in_profit_center_id);
CREATE INDEX ix_product_line__owned_by_entity_id ON product_line (owned_by_entity_id);
CREATE INDEX ix_profit_center__profit_center_of_entity_id ON profit_center (profit_center_of_entity_id);
CREATE INDEX ix_reporting_entity__parent_entity_id ON reporting_entity (parent_entity_id);
CREATE INDEX ix_reporting_entity__registered_in_id ON reporting_entity (registered_in_id);
CREATE INDEX ix_screening_result__screened_party_id ON screening_result (screened_party_id);
CREATE INDEX ix_security__in_asset_class_id ON security (in_asset_class_id);
CREATE INDEX ix_service_agreement__agreed_fee_schedule_id ON service_agreement (agreed_fee_schedule_id);
CREATE INDEX ix_service_agreement__agreement_document_id ON service_agreement (agreement_document_id);
CREATE INDEX ix_service_agreement__agreement_fee_mechanic_id ON service_agreement (agreement_fee_mechanic_id);
CREATE INDEX ix_service_agreement__agreement_for_household_id ON service_agreement (agreement_for_household_id);
CREATE INDEX ix_service_agreement__agreement_product_line_id ON service_agreement (agreement_product_line_id);
CREATE INDEX ix_service_agreement__service_agreement_id_value ON service_agreement (service_agreement_id_value);
CREATE INDEX ix_service_case__case_for_id ON service_case (case_for_id);
CREATE INDEX ix_service_charge__charge_in_bundle_id ON service_charge (charge_in_bundle_id);
CREATE INDEX ix_service_charge__charge_under_agreement_id ON service_charge (charge_under_agreement_id);
CREATE INDEX ix_service_plan__service_plan_for_household_id ON service_plan (service_plan_for_household_id);
CREATE INDEX ix_service_scope_item__scope_item_of_id ON service_scope_item (scope_item_of_id);
CREATE INDEX ix_source_identifier__identifies_record_id ON source_identifier (identifies_record_id);
CREATE INDEX ix_strategy__in_product_line_id ON strategy (in_product_line_id);
CREATE INDEX ix_suitability_determination__suitability_approved_by_id ON suitability_determination (suitability_approved_by_id);
CREATE INDEX ix_suitability_determination__suitability_approved_strategy_id ON suitability_determination (suitability_approved_strategy_id);
CREATE INDEX ix_suitability_determination__suitability_based_on_id ON suitability_determination (suitability_based_on_id);
CREATE INDEX ix_suitability_determination__suitability_for_account_id ON suitability_determination (suitability_for_account_id);
CREATE INDEX ix_suitability_determination__suitability_ips_id ON suitability_determination (suitability_ips_id);
CREATE INDEX ix_target_allocation__allocation_asset_class_id ON target_allocation (allocation_asset_class_id);
CREATE INDEX ix_target_allocation__target_allocation_of_id ON target_allocation (target_allocation_of_id);
CREATE INDEX ix_tax_identifier__tax_identifier_of_id ON tax_identifier (tax_identifier_of_id);
CREATE INDEX ix_tax_lot__lot_of_position_id ON tax_lot (lot_of_position_id);
CREATE INDEX ix_trust__trust_governing_jurisdiction_id ON trust (trust_governing_jurisdiction_id);
CREATE INDEX ix_valuation__valuation_of_id ON valuation (valuation_of_id);
