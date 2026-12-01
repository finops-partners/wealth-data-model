![FinOps Wealth Data Model: one shared meaning across your systems](docs/images/banner.png)

# FinOps Partners Wealth Data Model [WDM]

### Canonical Wealth Management Data Model and Ontology

Release 1.0.0 · December 2026 · Published by [FinOps Partners](https://finopspartners.io) under the [MIT License](LICENSE)

**[Open the lineage map →](https://finops-partners.github.io/wealth-data-model/)**

> **Need help with data at your firm or want to implement the firmwide data model? FinOps Partners provides data and data model implementation support.** [See how we help](#implementation-support) or write to [data@finopspartners.io](mailto:data@finopspartners.io).

---

## Purpose

Registered investment advisers and wealth managers run their businesses across a CRM, a portfolio management system, one or more custodians, a billing engine, a planning tool and a general ledger. Each one defines clients, households, accounts, assets and fees in its own way. Operations, finance and compliance teams carry the cost of reconciling them. Data that doesn't agree across systems stalls automation and AI monetization, and key client or management reports end up with conflicting figures.

This model gives that data one end-to-end definition: what each concept means, how concepts relate, which system is the source of record, and how key figures are calculated and checked. It doesn't replace the platforms a firm already runs. Where a client-lifecycle platform, CRM, portfolio management system or custodian covers part of the line, the model uses it as a source and carries the same records through billing, the ledger and supervision. It is open, and firms can adopt it one business process at a time.

![Point solutions cover the front part or individual motions; the WDM carries motions across the enterprise](docs/images/lifecycle-diagram.png)

### Why it matters

One aligned set of data gives firms:

- faster, cleaner reporting on client profitability, advisor revenue, and financial and regulatory results;
- workflows that can be automated end to end;
- a data foundation that can reliably enable AI capabilities.

Whether you are integrating an acquired firm with inconsistent data, or aligning data across systems so AI can deliver, the place to start is your data model, and this model is built to be that starting point. In our experience, firms can find up to twenty cents of every revenue dollar in better data, processes, capacity and tooling. The opportunity grows as they scale and deploy AI.

**How much are sub-optimal processes worth to your firm?** [See how we help →](#implementation-support)

## Scope

- **Clients and relationships:** parties, households, accounts, advisors and revenue splits
- **Portfolio:** instruments, positions, transactions, valuations, AUM and regulatory AUM
- **Revenue:** fee schedules, billing, invoices and cash receipts
- **Finance:** accounting events, proposed journal entries, profit and cost centers, reporting entities
- **Onboarding and servicing:** account opening, KYC, suitability, disclosures, transfers and service cases
- **Planning and evidence:** goals, life events and client documents
- **Governance:** data provenance, sensitivity and controls

The model does not post to the ledger, calculate tax or run workflows. It can prepare proposed journal entries for review; the firm's ERP posts them. Charts of accounts and posting rules remain with each firm.

## Design principles

- **Shared definitions, local choices.** Meaning and logic are common; thresholds and systems of record are set by each firm.
- **Built around business processes.** Firms adopt the part of the model a process needs, not the whole model.
- **Traceable.** Every reported figure can be traced to the source fields behind it.
- **Aligned with industry standards.** Concepts are mapped to FIBO, the EDM Council's financial industry ontology.

## Structure

The model is organized into **playbooks**, each grouping related **motions**. A motion is a business process the model supports end to end, with a named primary and supporting role.

| Playbook | Motions include |
|---|---|
| Advisor Services | Meeting preparation, life-event opportunities, held-away assets and idle cash |
| Revenue Operations | Fee and invoice assurance, cash application, advisor compensation |
| Client Onboarding and Records | Six onboarding stages, from engagement to the first 100 days |
| Finance and Reporting | Revenue and cash posting preparation, ledger reconciliation, profitability, budget versus actual |
| Risk and Supervision | Billing evidence, supervisory exceptions, AUM and regulatory AUM |

Roles: Client Operations, Advisor team, A/R accounting, Finance, Compliance & Legal, HR.

### Adoption layers

| Layer | Contents | Location |
|---|---|---|
| **Canonical core** | Definitions, relationships, value lists and calculation logic | This repository |
| **Reference defaults** | Recommended thresholds and policy choices |Provided with [implementation support](#implementation-support) |
| **Firm profile** | A firm's motions, systems of record, settings and local extensions | The firm's own environment|

Keeping firm choices in the profile, rather than in a modified copy of the model, allows each new release to be adopted without rework.

### Release 1.0.0 at a glance

| | |
|---|---|
| Business concepts (classes) | 90 |
| Fields and relationships | 471 |
| Playbooks / motions | 5 / 24 (23 active) |
| Roles | 6 |
| Governed value lists | 90 |
| Reference defaults | 29 |
| Concepts aligned to FIBO or OMG Commons | 68 |
| Derived values / checks in the lineage | 45 / 58 |
| Source fields traced to deliverables | 488 |

## Documentation

An interactive lineage map is available at <https://finops-partners.github.io/wealth-data-model/>.

| Topic | Document |
|---|---|
| Processes covered | [Playbooks and motions](docs/playbooks-and-motions.md) |
| Definitions | [Data dictionary](docs/dictionary.md) |
| Calculations and checks |Derived values (rule, steps, formula) and the purpose of each check, in the [lineage map](https://finops-partners.github.io/wealth-data-model/) and [`catalog/lineage.json`](catalog/lineage.json) |
| Data sources | [Lineage](docs/lineage.md) |
| Data required per process | [Checklists](docs/checklists/) |
| Industry alignment | [FIBO alignment](docs/fibo-alignment.md) |
| Design | [Architecture](docs/architecture.md) |
| Browse the model | [Model explorer](https://finops-partners.github.io/wealth-data-model/explorer/) |

## Getting started

1. **Explore the lineage map** to see where each field comes from and which processes use it.
2. **Select a motion** relevant to current priorities, for example fee and invoice assurance (M-05), and review its [checklist](docs/checklists/) of required fields and their usual source systems.
3. **Read the definitions and calculations** in the [data dictionary](docs/dictionary.md) and the lineage map.
4. **Compare existing data** against the checklist to identify gaps. FinOps Partners can help with mapping and adoption.

## Status and limitations

This release is a **proposed standard, published for review and early adoption**.

- Calculation rules include recommended defaults; each firm confirms its own. Compliance-related defaults (records retention, regulatory AUM method, required documents) should be confirmed by the firm's CCO.
- Source-system mappings are proposed. They are derived from public vendor documentation and general industry practice and have not been tested against live tenants. Each firm's configuration must be confirmed before a mapping is implemented.
- FIBO alignment is proposed and is not a claim of conformance.
- Field requirements for M-01, M-06 and M-10 are the most recent additions and are under review.
- The model has been exercised against synthetic firm data sets, not yet against a live firm's systems.
- Legal and regulatory motions (annual Form ADV and CRS updates, retention review, privacy, marketing rule) are not yet in the catalogue.
- Automated checks confirm the model's internal consistency. They do not test vendor integrations or regulatory reporting.

Known gaps are collected between releases and addressed in the next one; report anything else you find as an issue. Changes are recorded in the [changelog](CHANGELOG.md).

## Not published

The following elements are not included in this public release. Contact FinOps Partners if you want to learn more.

- **Check logic.** How each of the 58 checks and 13 truth contracts decides: its steps, formulas, thresholds, edge cases and test cases. The model publishes what each check is for and which fields feed it.
- **Validation rules and controls.** Executable validation rules, data-quality controls and control classifications.
- **Reference defaults.** The 29 recommended thresholds and policy settings the rules apply, along with the edge cases and test cases behind each derived value.
- **Application mappings.** Mappings from named CRM, portfolio, custodian, billing and ledger applications to the model, and vendor field names. Throughout the model, systems are identified by type, not by product.
- **Lineage detail.** The transformation and condition behind each link. A conditional link shows only that it is conditional.
- **Implementation material.** Data-element crosswalks, assessment and gap-analysis tools, worked examples and sample overlays such as posting rules.
- **Internal records.** The decision record, test runs, test data, answer keys and the detailed limitations list.

<!-- implementation:start -->
## Implementation support

If you would like support implementing the model at your firm, FinOps Partners can help.

Adopting a common data model brings real challenges. The same data often has more than one system of record, and fields have been repurposed and no longer align to their out-of-the-box definitions. Data is often incomplete, inconsistent or out of date. The logic behind fees, revenue and reporting often sits in spreadsheets rather than systems. And every firm has its own requirements, which the model must accommodate without losing consistency. Our approach addresses each of these:

- **Assess.** We start with the motions that matter most to the firm, measure its data against what they require, and quantify each gap and its business impact.
- **Map.** We maintain mapping tables to the applications wealth firms run, with more than 60 mappings to Salesforce, Orion, Addepar, eMoney, Sage Intacct and others. We establish the authoritative source for each data point and realign repurposed fields, deriving values where necessary.
- **Tailor.** We capture the firm's own requirements and business logic as extensions to the model, kept separate from the core so future releases apply without rework.
- **Verify.** We apply our proprietary data-quality checks and controls, and regression-test every mapping and derivation against scenarios with known outcomes, so accuracy is demonstrated, not assumed.
- **Remediate.** We trace each exception to its source, resolve it there, and put controls in place to keep it resolved.
- **Operationalise.** With trusted data in place, we help the firm run its motions end to end, including with automation and AI agents, with people approving what matters.

The checks, controls, mappings and testing methods we use in this work are not available in the public repo.

If you would like to learn more, please contact us at [data@finopspartners.io](mailto:data@finopspartners.io).
<!-- implementation:end -->

## License

Released under the [MIT License](LICENSE): free to use, modify and share, commercially or otherwise, provided the copyright notice is retained. This model incorporates concepts derived from the Financial Industry Business Ontology (FIBO®), developed by the EDM Council. FIBO source materials are available under the MIT License.

The FinOps Partners name, trademarks, branding, implementation methodology, and [proprietary implementation assets](#not-published) are not licensed. Derivative works may use, modify, and distribute the public model in accordance with the MIT License, but must not be presented as, endorsed by, certified by, or affiliated with FinOps Partners, nor described as the official FinOps Partners Wealth Data Model. Any modified version should clearly identify itself as an independent derivative.

FinOps Partners™, Wealth Data Model™, and associated branding are proprietary. The MIT License grants rights to the contents of this repository but does not grant rights to use FinOps Partners branding, trademarks, logos, certification marks, or product names.

## Contributing

Questions and comments are welcome: open an issue. See [CONTRIBUTING.md](CONTRIBUTING.md).

---

## For technical teams

<details>
<summary>Repository layout</summary>

`ontology/candidate-all.ttl` is the complete review graph, not a deployment configuration.

### Repository layout

| Folder | Contents |
|---|---|
| `ontology/` | OWL/RDF modules and cross-module bridges |
| `model/` | Logical model catalogue and relational DDL (PostgreSQL, SQLite) |
| `config/` | Code sets, rules, defaults, controls, lineage and alignment inputs |
| `catalog/` | Generated catalogues: motions, roles, requirements, lineage |
| `validation/` | SHACL shapes: governance checks and per-motion contracts |
| `overlays/` | Optional, firm-specific additions such as sample posting rules |
| `docs/` | Generated documentation and the interactive site pages |

### Generated files

The ontology, catalogs, schemas and most documents are generated from the configuration in `config/` by build tools that FinOps Partners maintains. Each release publishes the generated files, so no build step is needed to use the model.

</details>
