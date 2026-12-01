# Playbooks and motions

The standard is organized around business capabilities. A playbook groups related motions; a motion is a business process the model supports end to end. Playbooks are thematic groupings over one shared model, not separate schemas, and each motion draws on the modules it requires. Motions are executed by the adopting firm or its service providers; the model defines the data each one needs.

Every active motion has field-level requirements and field-level lineage from its outputs to source fields (see [lineage](lineage.md)). The requirements for M-01, M-06 and M-10 are proposed and pending review. Each motion names a primary and supporting role ([catalog/roles.json](../catalog/roles.json)).

## Advisor Services

Prepare advisors to deepen relationships, identify supported opportunities and follow through.

| Motion | Priority | Primary role | Supporting role | Required domains | Output |
|---|---|---|---|---|---|
| M-01 Advisor meeting preparation | initial | Advisor team | Client Operations | engagement, evidence, foundation, planning, portfolio, relationships | Evidence-linked meeting brief inputs with unresolved facts and dates visible. |
| M-02 Life-event and service opportunity identification | next | Advisor team | Client Operations | engagement, evidence, foundation, planning | Reviewable opportunity candidates tied to observed events or explicitly labeled scenarios. |
| M-03 Held-away asset and idle-cash opportunity review | later | Advisor team | Client Operations | foundation, portfolio | Supported review candidates; held-away ownership and cash classifications remain unresolved until enriched. |
| M-04 Meeting follow-up and CRM update preparation | next | Advisor team | Client Operations | engagement, foundation, planning | Draft follow-up and proposed CRM changes for the execution partner to review and apply. |

## Revenue Operations

Make billing, collections, revenue attribution and compensation explainable and reconcilable.

| Motion | Priority | Primary role | Supporting role | Required domains | Output |
|---|---|---|---|---|---|
| M-05 Fee and invoice assurance | initial | Client Operations | A/R accounting | foundation, portfolio, revenue, servicing | Expected-versus-billed reconciliation inputs and exception reasons; source formula parameters required. |
| M-06 Cash application and receivables reconciliation | initial | Client Operations | A/R accounting | foundation, portfolio, revenue, servicing | Matched and unmatched receipt/application records; amount, currency, date and identity evidence. |
| M-07 Revenue attribution and advisor compensation review | next | Finance and HR | Advisor team | compensation, finance, foundation, organization, relationships, revenue | Explainable allocation and payout inputs by effective assignment and plan. |
| M-08 Multi-service fee consolidation review | next | Client Operations | Finance | compensation, foundation, organization, revenue | Charge-to-bundle reconciliation with service and legal-entity allocations visible. |

## Client Onboarding and Records

Take a new client from signed engagement to a funded, invested, oriented relationship with reusable client data, and resolve service exceptions.

| Motion | Priority | Primary role | Supporting role | Required domains | Output |
|---|---|---|---|---|---|
| M-09 Client intake and account-opening data preparation (superseded by M-18 and M-20) | superseded |  |  | evidence, foundation | Reusable intake data and missing/conflicting field exceptions; full KYC/authority requirements remain extensions. |
| M-10 Client and household record reconciliation | initial | Client Operations | Advisor team | foundation, revenue | Candidate identity and relationship conflicts; no automatic identity merges. |
| M-11 Document and planning-review completeness | next | Client Operations | Advisor team | engagement, evidence, foundation, planning, revenue | Dated missing-document and review-age exceptions, without asserting legal validity. |
| M-17 Onboarding 1: engagement setup and disclosures | initial | Client Operations | Advisor team | engagement, evidence, foundation, organization, regulatory, revenue | Executed agreement with defined scope and fee terms, evidenced disclosure delivery, billing authorization and an open onboarding case with welcome contact logged. |
| M-18 Onboarding 2: client data intake and discovery | initial | Client Operations | Advisor team | evidence, foundation, planning | Complete, reconciled client and household profile, collected documents and a dated risk and goals profile; missing or conflicting fields listed as exceptions. |
| M-19 Onboarding 3: KYC/AML and suitability | initial | Compliance & Legal | Client Operations | evidence, foundation, planning, portfolio, regulatory, servicing | Verified identity, clear screening and a documented suitability determination tied to an executed IPS. |
| M-20 Onboarding 4: account opening and registration | initial | Client Operations |  | evidence, foundation, organization, portfolio, regulatory, revenue, servicing | Custodian-ready applications whose registration matches legal documents, tracked to acceptance; NIGO reasons captured. |
| M-21 Onboarding 5: asset transfer and portfolio transition | initial | Client Operations | Advisor team | evidence, foundation, portfolio, servicing | Tracked transfers, tax-aware in-kind versus liquidate decisions and accounts aligned to target allocation. |
| M-22 Onboarding 6: orientation and first 100 days | next | Advisor team | Client Operations | engagement, foundation, relationships | Portal enrollment status, agreed service cadence and scheduled 30/90-day check-ins; onboarding case closed. |

## Finance and Reporting

Connect revenue events to financial results and management measures.

| Motion | Priority | Primary role | Supporting role | Required domains | Output |
|---|---|---|---|---|---|
| M-12 Revenue-to-ledger reconciliation | next | A/R accounting | Finance | compensation, finance, foundation, organization, revenue | Traceable revenue-event to journal reconciliation inputs with unmatched items explicit. |
| M-13 Advisor and household profitability inputs | later | Finance | Advisor team | compensation, finance, foundation, organization, portfolio, relationships, revenue | Attributed revenue/cost measures; complete profitability requires cost allocation policy and missing expense data. |
| M-14 Budget versus actual reporting inputs | later | Finance |  | finance, foundation, organization | Comparable actual/budget slices with version and currency alignment. |
| M-23 Revenue posting preparation | next | A/R accounting | Finance | compensation, finance, foundation, organization, revenue | Proposed journal entries from fee and service-charge accounting events (billed in arrears, billed in advance and deferred, released as earned), by entity and ledger dimension, for the ERP to post. The model proposes; the ERP posts. |
| M-24 Cash posting preparation | next | A/R accounting | Client Operations | compensation, finance, foundation, organization, portfolio, revenue | Proposed cash and receivable-relief entries from applied receipts (bank and custodian remittance), with unapplied and defective cash held on an exception list, for the ERP to post. |

## Risk and Supervision

Provide evidence and review inputs for supervised processes; later module depth.

| Motion | Priority | Primary role | Supporting role | Required domains | Output |
|---|---|---|---|---|---|
| M-15 Billing evidence and supervisory exception review | later | Compliance & Legal | Client Operations | evidence, foundation, portfolio, revenue | Evidence-linked billing exceptions for authorized supervisors; not a compliance certification. |
| M-16 AUM and RAUM classification review | later | Compliance & Legal | Finance | foundation, organization, portfolio | Eligibility and measure-reconciliation inputs; full regulatory calculation methodology remains unimplemented. |

## Field-level requirements

For each motion with field-level requirements, the checklist lists every attribute and relationship required, with its obligation, condition, process step, source-system category, critical data elements and sensitivity. See requirements layer and the generated [checklists](checklists/).

| Motion | Steps | Attributes and relationships | Required | Key | Conditional | Contextual | Deployment |
|---|---|---|---|---|---|---|---|
| [M-01 Advisor meeting preparation](checklists/M-01.md) | 5 | 66 | 32 | 4 | 2 | 2 | 26 |
| [M-02 Life-event and service opportunity identification](checklists/M-02.md) | 2 | 52 | 24 | 3 | 1 | 0 | 24 |
| [M-03 Held-away asset and idle-cash opportunity review](checklists/M-03.md) | 3 | 33 | 12 | 1 | 4 | 0 | 16 |
| [M-04 Meeting follow-up and CRM update preparation](checklists/M-04.md) | 2 | 23 | 11 | 1 | 1 | 0 | 10 |
| [M-05 Fee and invoice assurance](checklists/M-05.md) | 6 | 89 | 23 | 2 | 29 | 5 | 30 |
| [M-06 Cash application and receivables reconciliation](checklists/M-06.md) | 3 | 49 | 18 | 3 | 10 | 0 | 18 |
| [M-07 Revenue attribution and advisor compensation review](checklists/M-07.md) | 3 | 62 | 28 | 2 | 4 | 0 | 28 |
| [M-08 Multi-service fee consolidation review](checklists/M-08.md) | 2 | 48 | 17 | 1 | 4 | 0 | 26 |
| [M-10 Client and household record reconciliation](checklists/M-10.md) | 3 | 52 | 21 | 4 | 1 | 4 | 22 |
| [M-11 Document and planning-review completeness](checklists/M-11.md) | 3 | 36 | 16 | 3 | 1 | 0 | 16 |
| [M-17 Onboarding 1: engagement setup and disclosures](checklists/M-17.md) | 3 | 103 | 44 | 2 | 14 | 7 | 36 |
| [M-18 Onboarding 2: client data intake and discovery](checklists/M-18.md) | 3 | 98 | 44 | 3 | 11 | 8 | 32 |
| [M-19 Onboarding 3: KYC/AML and suitability](checklists/M-19.md) | 2 | 70 | 32 | 4 | 2 | 2 | 30 |
| [M-20 Onboarding 4: account opening and registration](checklists/M-20.md) | 2 | 90 | 22 | 6 | 23 | 5 | 34 |
| [M-21 Onboarding 5: asset transfer and portfolio transition](checklists/M-21.md) | 3 | 60 | 28 | 1 | 8 | 3 | 20 |
| [M-22 Onboarding 6: orientation and first 100 days](checklists/M-22.md) | 2 | 42 | 19 | 3 | 2 | 0 | 18 |
| [M-12 Revenue-to-ledger reconciliation](checklists/M-12.md) | 2 | 91 | 50 | 0 | 3 | 0 | 38 |
| [M-13 Advisor and household profitability inputs](checklists/M-13.md) | 2 | 89 | 35 | 5 | 7 | 0 | 42 |
| [M-14 Budget versus actual reporting inputs](checklists/M-14.md) | 2 | 28 | 14 | 0 | 0 | 0 | 14 |
| [M-15 Billing evidence and supervisory exception review](checklists/M-15.md) | 1 | 94 | 43 | 5 | 8 | 0 | 38 |
| [M-16 AUM and RAUM classification review](checklists/M-16.md) | 4 | 32 | 15 | 2 | 1 | 0 | 14 |
| [M-23 Revenue posting preparation](checklists/M-23.md) | 3 | 93 | 42 | 1 | 10 | 2 | 38 |
| [M-24 Cash posting preparation](checklists/M-24.md) | 2 | 91 | 42 | 3 | 4 | 2 | 40 |

