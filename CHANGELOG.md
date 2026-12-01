# Changelog

All notable changes to the Wealth Data Model are recorded here. Releases follow the policy in [VERSIONING.md](VERSIONING.md).

---

## 1.0.0 (1 December 2026)

First public release of the Wealth Data Model, published by FinOps Partners as a proposed open standard for wealth-management operations data.

### Included

- **Canonical model:** the business concepts, fields and relationships of an RIA's client, portfolio, revenue, ledger, compensation and compliance data, as an OWL/RDF ontology, a logical model and relational schemas (PostgreSQL, SQLite).
- **Value lists:** governed code sets, published as SKOS concept schemes.
- **Industry alignment:** concepts aligned to FIBO or OMG Commons (proposed, not a claim of conformance).
- **Processes:** 5 playbooks and 24 motions, each with its deliverables and a primary and supporting role.
- **Lineage:** source field to model attribute to derived value or check to deliverable, with typed links, as JSON, as RDF and as an interactive lineage map.
- **Derived values:** how each of the 45 derived values is calculated: its rule, steps and formula.
- **Checks:** what each of the 58 checks and 13 truth contracts is for, in one line.
- **Field requirements:** the data each motion needs, field by field, as JSON, as RDF and as a checklist per motion.
- **Model explorer:** a browsable view of the classes, their relationships and the motions that use them.

### Not included

- How checks decide: their logic, thresholds and test cases. Validation shapes, firm-level parameters and reference defaults.
- Mappings to named products. Systems are named by type (CRM, PMS, custodian, ERP).

### Status

The lineage is proposed and has not been tested against live source systems. Confirm each mapping against your own systems before relying on it.
