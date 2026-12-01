# Architecture and module boundaries

The canonical logical model specifies records, relationships, identity, time and measures. The ontology specifies their meaning. Playbooks group capabilities; motions reference the specific concepts and attributes they need. Source adapters map external objects and fields to those same term IRIs. These layers share identifiers so they can evolve together.

## Modules

| Module | Responsibility | Important boundaries |
|---|---|---|
| Foundation | Parties, households, accounts, account roles, source identity, provenance, time, addresses, scenarios | Household membership is not account ownership, legal authority, access or fee grouping. |
| Organization | Reporting entities, offices, regions, cost centers, product lines | Legal entity hierarchy differs from client household hierarchy. |
| Relationships | Advisor assignments, roles, effective dates and splits | A source “owning advisor” does not establish a lead role or revenue share. |
| Portfolio | Instruments, positions, transactions, strategies, asset classes, qualified valuations and source classifications | AUM, RAUM, market value, net worth and taxable-estate estimates are distinct measures. |
| Revenue | Schedules, tiers, calculations, invoices, receipts, applications, accounting events, service agreements, charges and fee bundles | Custodial accounts and service fees are separate grains. Billing, collection and revenue recognition are separate events. |
| Finance | GL accounts, journals, periods, budgets, statement lines and posting-rule references | Journal dimensions are firm and entity dimensions; client identifiers stop at the accounting-event bridge. |
| Compensation | Advisor plans and compensation calculations | Billing allocation, advisor credit and compensation payout are distinct. |
| Planning | Profiles, dependent relationships, assessments, planning reviews and life events | Observed facts, estimates and modeled scenarios remain distinguishable. |
| Evidence | Client documents and availability assessments | Document presence does not prove legal effectiveness or authority. |
| Engagement | Interactions, recorded actions, candidate opportunities and service cases | Records support partner execution; they do not authorize actions. |
| Governance | Report and cross-system consistency check (truth contract) definitions | Design anchors, not a governance platform. |

The foundation and metadata are always present. Optional modules import the foundation. Object properties crossing domain boundaries live in bridge files that import only their participating modules. A motion selects its domain requirements and the corresponding bridges. This avoids a foundation that silently imports every business domain and avoids circular imports between, for example, revenue and finance.

`catalog/module-manifest.json` records the local import map; `catalog/motions.json` records each motion's closure.
## Identity, provenance and time

Opaque canonical IDs identify records. `SourceIdentifier` qualifies a source value by application, tenant and object type. A matching name or unqualified integer cannot establish identity. Conflicting mappings remain review items; destructive identity merging is not implemented.

`CanonicalRecord` supplies inherited fields for canonical ID, recorded time, validity, classification and common monetary currency. `validFrom` is inclusive and `validTo` exclusive. The source observation-period dates are inclusive calendar dates. Those conventions must not be mixed. This logical model permits historical versions but does not implement a bitemporal storage engine.

`Assertion` carries subject, property, lexical value/datatype, knowledge status, source evidence, method and scenario when applicable. Direct properties remain convenient current observations; assertions preserve field-level evidence and disagreement. A later physical schema must define assertion selection and source-precedence rules. Access classification is metadata; actual permissions belong in the consuming systems.

## Model and schema relationship

Term IRIs are stable and are not changed to reflect module reorganisation. Domain modularity comes from files and dependency declarations, not renamed concepts. `model/logical-model.json` mirrors declared classes, inheritance, attribute ranges and relationship targets. It is a logical schema, not SQL DDL or a physical persistence design. Cardinalities are not assumed globally; constraints are scoped explicitly in SHACL.

Class maturity is recorded with the annotation `modelMaturity`, distinct from the `ProductLine.modelStatus` datatype property. Proposed external alignments are held in a separate review file. Every triple added to or removed from the source model is recorded under `audit/`.

## Shared contracts and missing depth

The model introduces the classes required to represent the critical data elements and priority motions without conflating their meaning. Deeper capabilities are deliberately left as outlines: full financial plans, goals, liabilities, insurance policies, beneficial ownership, tax lots, corporate actions, entitlements, service-pricing formulas, consolidation and workflow state machines need separate requirements and module decisions.

A module is selectable only with its dependencies. “A la carte” does not mean arbitrarily independent: fee assurance depends on identity, accounts, billing relationships and valuation policy; advisor preparation depends on identity, evidence and client context. The catalogs make those dependencies visible without prescribing an engagement method.

## FIBO anchoring

The external reference audit pins FIBO `master_2026Q3` and identifies the cited OMG Commons files by version and hash. Target existence, conceptual compatibility and formal reasoning are separate checks. Proposed `rdfs:subClassOf` axioms are held for review; none uses `owl:equivalentClass`. The unresolved trust/estate and account-role meanings must be addressed before stronger bindings. The full upstream import closure has not been loaded or reasoned over.

## Element kinds

OWL declares every business concept as a class, which makes a household, a membership and a fee calculation look like the same kind of thing. The `fop:elementKind` annotation records what each class represents:

| Kind | Meaning | Examples |
|---|---|---|
| entity | Exists on its own with its own identity | Party, Household, Account, FeeSchedule |
| relationship | Exists only to link classes and carries facts about the link | HouseholdMembership, AccountRole, AdvisorAssignment, CashApplication |
| record | A dated fact, event or measure | Valuation, FeeCalculation, Invoice, CashReceipt, JournalEntry |
| reference | Controlled classification or period | Jurisdiction, AssetClass, AccountingPeriod |
| identifier | Qualified source key | SourceIdentifier |
| provenance | Evidence and context | SourceRecord, Assertion, Scenario |
| rule | Firm-governed configuration | PostingRule |
| governance | Report and truth-contract definitions | Report, TruthContract |
| abstract | Shared base | CanonicalRecord |

Kinds are annotations, not superclasses, so they do not alter inheritance or FIBO bindings. Conventions are tested: relationships link at least two classes and are time-bounded; records name a time anchor (`fop:recordTimeAnchor`). A link with no attributes of its own stays an object property; it becomes a relationship class once it carries role, dates, share or amount.

## Field-level lineage

Traceability runs attribute to attribute: motion output → derived values and checks → model attributes → source fields. Each edge into an attribute is typed. **Authoritative** and **conditional** sources fill it; conditional sources state when they apply (for example, a receipt amount comes from the custodian for fee remittances and from the bank for ACH or wire). **Posted copies** come from recording systems such as the ERP for AR, and **comparisons** come from systems that hold their own version (such as a PMS household); both are compared and never fill. The ERP is authoritative for the ledger but only records billing and cash.

Source fields are logical: described by what they hold, never by a product's field name. A firm confirms each mapping against its own systems before implementing it. The lineage graph is published as JSON for tools and as RDF (`catalog/lineage.ttl`) outside the default ontology closure, so it does not change the meaning of any term. See [lineage.md](lineage.md).

## Scope rule and overlays

The canonical model and ontology describe data elements and trace them. They do not post, calculate or decide accounts, and they are not an accounting engine or an ERP. The test for any addition: does it describe or compare data the client's systems produce, or does it produce an accounting result itself? Only the first belongs here.

| Layer | Holds | Who owns the logic |
|---|---|---|
| Canonical model and ontology | Accounting event, journal entry and line, GL account, period, dimensions, and the links between them. A journal entry keeps a reference to the rule and version that produced it, so lineage works | Nobody. It is description only |
| Overlay (optional, per case) | Posting rule records, a chart of accounts, account determination and anything an agent needs to post | The client, or the partner running the agents |

An overlay imports the canonical modules it needs. No canonical module imports or refers to an overlay, and no motion export contains overlay records. The descriptive ledger classes (`ChartOfAccounts`, `AccountMapping`, `LedgerDimensionMap`, `AccountBalance`, and the journal and invoice attributes) record what the client's ERP and billing system hold. Reconciliation checks such as the truth contracts read and compare that data; they never post.

`PostingRule` remains in the canonical finance module as a thin descriptor (event type, version and attribution). Its `debitAccount` and `creditAccount` properties, carried from the original operational model, are deprecated and will be removed in the next major release; accounts are supplied by overlays.

