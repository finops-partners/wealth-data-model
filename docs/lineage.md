# Lineage: where the data comes from

Lineage shows where each figure comes from. For every deliverable a motion produces, it traces each value back
through the model to the source system fields behind it, and forward from any source field to every deliverable it
reaches.

This publication is the **flow**: which fields feed which attributes, derived values, checks and deliverables, and
what kind of link each one is. Each derived value carries its rule, steps and formula. Each check carries a
one-line statement of what it is for; how it decides is not part of this publication.

| | |
|---|---|
| Release | 1.0.0 |
| Motions with lineage | 24 of 24 |
| Deliverables | 69 |
| Source system types | 16 |
| Source fields | 488 |
| Model attributes reached | 456 |
| Derived values / checks | 45 / 58 |
| Typed links | 1549 |

Source fields are described by what they hold, not by any product's field name. Systems are named by type. The
lineage is a proposed starting point (proposed; mappings not tested against live sources) and should be confirmed against each firm's own systems.

The [interactive lineage map](lineage-map/index.html) shows the same content as a graph: select any field, check or
deliverable to see everything upstream and downstream of it. The machine-readable form is
[`catalog/lineage.json`](../catalog/lineage.json) and [`catalog/lineage.ttl`](../catalog/lineage.ttl).

## Edge types

| Type | Meaning |
|---|---|
| authoritative | The system of record for this attribute. |
| conditional | Authoritative only under a firm-specific condition (for example, by payment method). Alternatives for the same attribute apply under different conditions. |
| posted_copy | A recording system posts this value from an upstream source. Compared, never used as the source. |
| comparison | Independently maintained in another system. Used to detect disagreement, never to fill the attribute. |
| derived | Computed from other model attributes. |
| input | Input to a derived value, check or deliverable. |

## Source system types

| Key | System | System of record for |
|---|---|---|
| `crm` | CRM | parties, households and memberships, advisor teams, interactions, tasks, opportunities, service cases, client service agreements |
| `pms` | Portfolio management and billing | billing groups, fee schedules as configured, fee calculations, billing invoices, account administration flags, strategies, reported valuations |
| `billing_engine` | Standalone billing engine | billing groups, fee schedules as configured, fee calculations and billing invoices, when the firm bills outside its PMS (an alternative master; the default lineage keeps billing in the PMS) |
| `custodian` | Custodian feed | custodial accounts and registrations, account owners, positions, transactions, security identifiers, advisory-fee debits and remittances |
| `bank` | Bank feed | client payments by ACH, wire or check |
| `erp` | ERP | chart of accounts, journals, accounting periods, legal entities, ledger dimensions |
| `planning` | Planning tool | client profiles, dependents, risk profiles, plans and reviews, net worth, held-away and aggregated accounts |
| `docs` | Document store | client documents and their index |
| `meeting` | Meeting intelligence | meeting records, extracted action items and stated facts (as proposals, not CRM truth) |
| `fpa` | Budgeting | budget versions and amounts |
| `service_billing` | Service billing | non-AUM service charges and their invoices |
| `firm_policy` | Firm-governed configuration | routing, posting and allocation rules, compensation plans and splits, product lines, regions, asset-class maps, required-document and review-cycle rules, AUM definition |
| `public_reference` | Public regulatory reference | CRD numbers, SEC file numbers |
| `pipeline` | Pipeline and run metadata | source qualification, record versions, assertions, posting run logs |
| `compliance` | Compliance system | identity verification and screening outcomes |
| `hr` | HR system | staff records, organization structure and compensation plans (plan terms and payout rates). AUM and fee inputs to compensation still come from the PMS and CRM. |
