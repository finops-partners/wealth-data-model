# Relational model

Generated from the logical model (1.0.0): 90 tables, 3 join tables and 249 foreign keys (140 business relationships, 89 inheritance keys, 14 links to any record, 6 join-table keys). Files: `model/relational/schema-postgres.sql`, `schema-sqlite.sql`, `relational-model.json` and `foreign-keys.csv`.

A client with an existing data layer maps its tables to these; a client without one can create it from the schema. Either way, the foreign keys below are where the model says records must link.

## Projection rules

- Every record is registered once in table `record` (id, record_type and the CanonicalRecord metadata).
  Each class table's primary key `id` is also a foreign key: to `record` for top-level classes, or to the
  parent class table for subclasses (class-table inheritance: a person row is also a party row).
- Attributes declared on a class become columns of its table (snake_case); inherited attributes stay on the
  parent table.
- A single-valued relationship becomes a foreign-key column `<relationship>_id` on the table that holds it.
  A relationship to any record (range CanonicalRecord) references `record(id)`; `record.record_type` says
  which table the target is in.
- Many-valued relationships (listed in MANY) become join tables `<table>__<relationship>`.
- Business keys (such as account_id_value for accountId) are indexed, not unique: uniqueness is per source
  system and is held in `source_identifier`.

## Design choices to confirm

- **Shared record table.** Every row is registered in `record`, which carries identity, validity and lineage once and lets links to any record keep a real foreign key. The alternative is to copy those columns onto every table and drop the foreign key on polymorphic links.
- **Class-table inheritance.** Party, Person, Organization, Trust, Advisor and Custodian share one key; a person is a party row plus a person row. The alternative is one wide party table with a type column.
- **No NOT NULL on business columns.** Which columns are mandatory depends on the motions a client enables; the motion checklists give that per column (`Table.column`).
- **Cardinality.** Relationships are single-valued except hasSourceEvidence, invoiceIncludes, invoiceServiceCharge; the model does not declare cardinality, so this is a projection choice to confirm.

## Tables by subject area

### compensation

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| advisor_compensation | record |  | comp_for_advisor_id → advisor; comp_period_id → accounting_period; comp_under_plan_id → compensation_plan |
| compensation_plan | record |  |  |

### engagement

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| advisor_action | record |  | action_affects_id → record; action_by_advisor_id → advisor; action_for_event_id → life_event |
| case_milestone | record |  | milestone_assigned_to_id → staff_member; milestone_of_case_id → service_case |
| digital_access_enrollment | record |  | enrollment_for_party_id → party |
| interaction | record |  | interaction_with_id → party |
| opportunity | record |  | opportunity_for_id → record |
| service_case | record |  | case_for_id → record |
| service_plan | record |  | service_plan_for_household_id → household |

### evidence

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| client_document | record |  | document_for_household_id → household; document_for_party_id → party |
| document_assessment | record |  | assessed_document_id → client_document; document_assessment_of_id → record |

### finance

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| account_balance | record |  | balance_account_id → g_l_account; balance_entity_id → reporting_entity; balance_period_id → accounting_period |
| account_mapping | record |  | maps_from_account_id → g_l_account; maps_to_account_id → g_l_account; maps_to_statement_line_id → financial_statement_line |
| accounting_period | record |  |  |
| budget_line | record |  | budget_account_id → g_l_account; budget_cost_center_id → cost_center; budget_entity_id → reporting_entity; budget_period_id → accounting_period |
| chart_of_accounts | record |  | chart_of_entity_id → reporting_entity |
| financial_statement_line | record |  |  |
| g_l_account | record |  | in_chart_id → chart_of_accounts; parent_account_id → g_l_account; presented_on_id → financial_statement_line |
| journal_entry | record |  | applies_rule_id → posting_rule; entry_period_id → accounting_period; generated_from_id → accounting_event; reverses_entry_id → journal_entry |
| journal_line | record |  | line_account_id → g_l_account; line_advisor_id → advisor; line_cost_center_id → cost_center; line_entity_id → reporting_entity; line_of_id → journal_entry; line_office_id → office; line_product_line_id → product_line; line_profit_center_id → profit_center; line_region_id → region |
| ledger_dimension_map | record |  | dimension_map_for_entity_id → reporting_entity |
| posting_rule | record |  | credit_account_id → g_l_account; debit_account_id → g_l_account |

### foundation

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| record |  |  | in_scenario_id → scenario; observed_in_period_id → observation_period |
| account | record | account_id_value | account_jurisdiction_id → jurisdiction; advised_by_entity_id → reporting_entity; follows_strategy_id → strategy; held_at_custodian_id → custodian; in_billing_group_id → billing_group |
| account_role | record |  | role_on_account_id → account; role_played_by_id → party |
| address | record |  | address_of_id → record |
| party | record | party_id_value | domiciled_in_id → jurisdiction; member_of_household_id → household |
| person | party |  |  |
| staff_member | person |  |  |
| advisor | staff_member | advisor_id_value | based_in_office_id → office; employed_by_id → reporting_entity; paid_under_plan_id → compensation_plan |
| assertion | record |  | assertion_subject_id → record |
| contact_point | record |  | contact_point_of_id → party |
| organization | party |  | formation_jurisdiction_id → jurisdiction |
| custodian | organization |  |  |
| household | record | household_id_value |  |
| household_membership | record |  | membership_household_id → household; membership_party_id → party |
| jurisdiction | record |  |  |
| observation_period | record |  |  |
| party_relationship | record |  | relationship_from_party_id → party; relationship_to_party_id → party |
| scenario | record |  |  |
| source_identifier | record |  | identifies_record_id → record |
| source_record | record |  |  |
| tax_identifier | record |  | tax_identifier_of_id → party |
| trust | party |  | trust_governing_jurisdiction_id → jurisdiction |

### governance

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| report | record |  |  |
| truth_contract | record |  |  |

### organization

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| cost_center | record |  | cost_center_of_entity_id → reporting_entity; cost_center_office_id → office |
| office | record |  | in_region_id → region |
| product_line | record |  | in_profit_center_id → profit_center; owned_by_entity_id → reporting_entity |
| profit_center | record |  | profit_center_of_entity_id → reporting_entity |
| region | record |  |  |
| reporting_entity | record |  | parent_entity_id → reporting_entity; registered_in_id → jurisdiction |

### planning

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| assessment | record |  | assessment_of_id → record |
| dependent_relationship | record |  | dependent_of_person_id → person; dependent_person_id → person |
| financial_goal | record |  | goal_for_id → record |
| life_event | record |  | life_event_affects_id → record |
| person_profile | record |  | profile_of_person_id → person |
| plan_review | record |  | review_of_id → record |

### portfolio

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| account_transaction | record | transaction_id_value | transaction_in_security_id → security; transaction_on_account_id → account |
| asset_class | record |  |  |
| holding_classification | record |  | classification_of_id → record |
| position | record |  | position_in_account_id → account; position_in_security_id → security |
| security | record |  | in_asset_class_id → asset_class |
| strategy | record |  | in_product_line_id → product_line |
| target_allocation | record |  | allocation_asset_class_id → asset_class; target_allocation_of_id → record |
| tax_lot | record |  | lot_of_position_id → position |
| valuation | record |  | valuation_of_id → record |

### regulatory

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| disclosure_delivery | record |  | disclosure_delivered_to_id → party; disclosure_document_id → client_document |
| identity_verification | record |  | id_issuing_jurisdiction_id → jurisdiction; proof_of_address_document_id → client_document; verification_of_party_id → party |
| screening_result | record |  | screened_party_id → party |
| suitability_determination | record |  | suitability_approved_by_id → staff_member; suitability_approved_strategy_id → strategy; suitability_based_on_id → assessment; suitability_for_account_id → account; suitability_ips_id → client_document |

### relationships

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| advisor_assignment | record |  | account_exception_id → account; assigned_advisor_id → advisor; assigned_household_id → household; assignment_product_line_id → product_line |

### revenue

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| accounting_event | record |  | event_entity_id → reporting_entity; event_from_cash_id → cash_application; event_from_charge_id → service_charge; event_from_comp_id → advisor_compensation; event_from_fee_id → fee_calculation; event_period_id → accounting_period |
| billing_authorization | record |  | billing_authorization_for_id → account; billing_authorization_signed_by_id → party |
| billing_group | record | billing_group_id_value | group_of_household_id → household; uses_fee_schedule_id → fee_schedule |
| cash_application | record |  | applied_to_fee_id → fee_calculation; applied_to_invoice_id → invoice; applies_receipt_id → cash_receipt |
| cash_receipt | record |  | received_from_party_id → party; settled_by_transaction_id → account_transaction |
| fee_bundle | record | fee_bundle_id_value |  |
| fee_calculation | record |  | adjustment_approved_by_id → staff_member; calculated_for_account_id → account; calculated_for_group_id → billing_group; calculated_using_schedule_id → fee_schedule |
| fee_mechanic | record |  |  |
| fee_schedule | record |  | fee_mechanic_id → fee_mechanic; for_product_line_id → product_line |
| fee_schedule_assignment | record |  | assigned_fee_schedule_id → fee_schedule; schedule_assigned_to_id → billing_group |
| fee_tier | record |  | tier_of_id → fee_schedule |
| invoice | record |  | bill_to_party_id → party; invoice_for_group_id → billing_group |
| service_agreement | record | service_agreement_id_value | agreed_fee_schedule_id → fee_schedule; agreement_document_id → client_document; agreement_fee_mechanic_id → fee_mechanic; agreement_for_household_id → household; agreement_product_line_id → product_line |
| service_charge | record |  | charge_in_bundle_id → fee_bundle; charge_under_agreement_id → service_agreement |
| service_scope_item | record |  | scope_item_of_id → service_agreement |

### servicing

| Table | Parent | Business key | Foreign keys |
|---|---|---|---|
| account_application | record |  | application_for_account_id → account; application_submitted_to_id → custodian |
| asset_transfer | record |  | ceding_custodian_id → custodian; transfer_form_id → client_document; transfer_into_account_id → account |
| money_movement_instruction | record |  | instruction_document_id → client_document; instruction_for_account_id → account |

## Join tables

| Table | Columns | Why |
|---|---|---|
| record__has_source_evidence | record_id, source_record_id | a record may cite several source records |
| invoice__invoice_includes | invoice_id, fee_calculation_id | an invoice bills several fee calculations |
| invoice__invoice_service_charge | invoice_id, service_charge_id | an invoice bills several service charges |
