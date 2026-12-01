# FIBO / Commons alignment

This document sets out the proposed alignment of Wealth Data Model classes and properties with the Financial Industry Business Ontology (FIBO) and the OMG Commons ontologies. Alignment is expressed with standard OWL and SKOS mapping relations. It indicates where WDM terms correspond to industry vocabulary; it is not a claim of conformance.

Pinned FIBO release master_2026Q3 and OMG Commons 20250801. SHA-256 matched all 114 pinned module files (targets plus owl:imports closure). Upstream files are not redistributed.

All 90 model classes have a disposition, and 116 of 471 properties are mapped. Every cited target is declared in the pinned release. The review file [ontology/external-alignment-review.ttl](../ontology/external-alignment-review.ttl) holds 17 proposed subclass axioms and the SKOS mapping annotations. It is outside the default import closure pending approval.

## Summary

| Disposition | Classes | Meaning |
|---|---|---|
| rdfs:subClassOf | 17 | Every instance of the FinOps class is an instance of the target. Written as an OWL axiom in the review file. |
| skos:closeMatch | 20 | Same concept, but scope, grain or modeling pattern differs (for example a dated record versus a real-world thing, or a literal versus a structured node). No axiom. |
| skos:broadMatch | 18 | The target is a broader, more generic concept. Useful for navigation and search, not for inference. |
| skos:relatedMatch | 7 | Associated concept a mapper should know about; not a substitute. |
| deferred | 1 | A counterpart exists, but the local definition must change before binding. |
| none | 27 | No FIBO or Commons counterpart in the pinned release. The class is a FinOps extension; any nearest concept is recorded. |

Disjointness check: 0 conflicts. No proposed axiom places a WDM class under two classes that FIBO or Commons declares disjoint. This checks declared axioms only; it is not a full OWL DL reasoner run.

## Classes

| WDM class | Primary binding | Other links | Notes |
|---|---|---|---|
| Account | rdfs:subClassOf `fibo-fbc-pas-caa:InvestmentAccount` | — | Narrowed from FIBO Account to InvestmentAccount: an advisory account holding funds and securities at a financial institution. Held-away accounts from planning aggregation may include bank or loan accounts; if they load into this class, bind to FIBO Account instead. |
| AccountApplication | none | — | Not yet reviewed. No FIBO or Commons counterpart: FIBO models loan applications only. |
| AccountBalance | skos:relatedMatch `fibo-fbc-pas-caa:Balance` | — | Not yet reviewed. FIBO Balance is a monetary amount available or owed. The FinOps class is a dated record of a GL account's balance for a period and entity, as the ERP reports it. |
| AccountMapping | none | — | Not yet reviewed. No FIBO or Commons counterpart was identified for a dated mapping between charts of accounts; not searched exhaustively. |
| AccountRole | skos:broadMatch `cmns-pts:PartyRole` | skos:relatedMatch `fibo-fbc-pas-caa:AccountOwnership` | A qualified link record, not a role class. roleType values map to separate FIBO roles; see value_mappings. Do not equate with AccountHolder. |
| AccountingEvent | skos:relatedMatch `fibo-fbc-pas-caa:AccountingTransaction` | — | The business event before posting. FIBO AccountingTransaction is the event as recognized by an entry, which is closer to JournalEntry. |
| AccountingPeriod | skos:closeMatch `fibo-fnd-dt-fd:CalendarPeriod` | skos:broadMatch `cmns-dt:ExplicitDatePeriod` | Fiscal period under the firm's fiscal calendar; open/closed status is a FinOps extension. |
| Address | skos:closeMatch `fibo-fnd-plc-adr:Address` | — | FinOps Address carries purpose and valid time for one record; FIBO Address is the location index itself. |
| Advisor | skos:closeMatch `fibo-fbc-pas-caa:RelationshipManager` | skos:relatedMatch `fibo-fnd-org-fm:Employee` | FIBO models these as roles; FinOps Advisor is a Person subclass. Affiliated advisers are not always employees. |
| AdvisorAction | skos:broadMatch `fibo-fnd-dt-oc:Occurrence` | — | FinOps extension: recorded advisor actions have no FIBO class. |
| AdvisorAssignment | skos:broadMatch `cmns-pts:PartyRole` | skos:relatedMatch `fibo-fbc-pas-caa:RelationshipManager` | Time-bound role of an advisor for a household, with revenue split and access scope (FinOps extensions). |
| AdvisorCompensation | none | skos:relatedMatch `fibo-fnd-org-fm:Employment` | FIBO has no compensation or payout model. |
| Assertion | none | — | Field-level provenance has no FIBO counterpart. Align to W3C PROV-O (prov:Entity, prov:wasDerivedFrom) or RDF 1.2 reification rather than FIBO. |
| Assessment | rdfs:subClassOf `fibo-fnd-arr-asmt:AssessmentEvent` | — | A dated evaluation of the nature, quality or ability of a subject. |
| AssetClass | rdfs:subClassOf `fibo-sec-sec-cls:FinancialInstrumentClassifier` | skos:closeMatch `fibo-sec-sec-cls:AssetClass` | Firm-defined roll-up classes need not meet FIBO AssetClass's 'subject to the same laws and regulations' test, so the axiom targets the broader classifier. |
| AssetTransfer | none | — | Not yet reviewed. No FIBO or Commons counterpart: FIBO has no ACAT or asset transfer request. |
| BillingAuthorization | none | — | Not yet reviewed. No FIBO or Commons counterpart: Fee collection authorization. |
| BillingGroup | skos:broadMatch `cmns-col:Collection` | — | FinOps extension: breakpoint aggregation group under one fee schedule. |
| BudgetLine | none | — | FIBO has no budgeting model. |
| CanonicalRecord | skos:closeMatch `cmns-doc:Record` | — | Not bound as a subclass. FinOps classes such as Person and Account are both records and real-world things; asserting CanonicalRecord subClassOf cmns Record would make every Person a Document. Settle the record-versus-thing pattern before any axiom here. |
| CaseMilestone | skos:relatedMatch `fibo-fnd-agr-ctr:MilestoneEvent` | — | Not yet reviewed. FIBO milestones are contract-fulfilment events; ours are service-case steps. |
| CashApplication | none | skos:relatedMatch `fibo-fnd-pas-psch:Payment` | Cash-to-receivable matching has no FIBO class. |
| CashReceipt | rdfs:subClassOf `fibo-fnd-pas-psch:Payment` | — | Delivery of money in fulfillment of a fee obligation: a custodian remittance or a client ACH, wire or check payment. |
| ChartOfAccounts | skos:closeMatch `fibo-fbc-pas-caa:ChartOfAccounts` | — | Not yet reviewed. FIBO: a structured system of financial account codes used to classify and record an entity's transactions. The FinOps class records a client's chart per reporting entity as the ERP holds it. |
| ClientDocument | rdfs:subClassOf `cmns-doc:Document` | skos:relatedMatch `fibo-fnd-agr-ctr:ContractDocument` | Advisory agreements are FIBO ContractDocuments; tax returns and IPS documents are not. |
| CompensationPlan | none | skos:relatedMatch `fibo-fnd-org-fm:Employment` | FIBO has no compensation plan or payout grid. |
| ContactPoint | skos:relatedMatch `fibo-fnd-plc-adr:VirtualAddress` | — | Not yet reviewed. Email and phone are FIBO virtual addresses (telephone number, electronic mail address). Property links from contactPointValue to FIBO telephone-number and e-mail-address properties are not carried: their FIBO module (FND/Places/VirtualPlaces) is not in the pinned file set. |
| CostCenter | skos:broadMatch `cmns-cls:Classifier` | skos:relatedMatch `fibo-fbc-pas-caa:LedgerAccountClassifier` | A ledger dimension, not an organizational unit. |
| Custodian | skos:closeMatch `fibo-sec-eq-eq:Custodian` | — | Same concept, but not a subclass: FIBO Custodian inherits from ThirdPartyAgent, a role, and Commons declares Role disjoint with Party. FinOps Custodian is an Organization (a Party), so the axiom would make the model inconsistent. Found by the disjointness check. |
| DependentRelationship | skos:broadMatch `cmns-pts:Situation` | — | FIBO has no family or dependency relationships. |
| DigitalAccessEnrollment | none | — | Not yet reviewed. No FIBO or Commons counterpart: Client portal enrollment. |
| DisclosureDelivery | none | — | Not yet reviewed. No FIBO or Commons counterpart: FIBO has disclosure provisions in contracts, not delivery of regulatory disclosures. |
| DocumentAssessment | rdfs:subClassOf `fibo-fnd-arr-asmt:AssessmentEvent` | — | An assessment of whether a document of a given type is available. |
| FeeBundle | skos:broadMatch `cmns-col:Collection` | skos:relatedMatch `fibo-fbc-fct-fse:WealthManagementService` | FIBO WealthManagementService covers combined services 'for one set fee'; the bundle record itself is a FinOps extension. |
| FeeCalculation | skos:closeMatch `fibo-fnd-dt-oc:Calculation` | skos:relatedMatch `fibo-fbc-pas-caa:Fee` | Calculation occurrence plus its results (billable value, fee, adjustments). |
| FeeMechanic | none | — | Not yet reviewed. No FIBO or Commons counterpart: FinOps governed vocabulary. |
| FeeSchedule | skos:broadMatch `fibo-fnd-agr-ctr:ContractualElement` | skos:relatedMatch `fibo-fbc-pas-caa:Fee` | FIBO has Fee (an amount) and Schedule (dated events) but no fee-terms schedule. |
| FeeScheduleAssignment | none | — | Not yet reviewed. No FIBO or Commons counterpart: FinOps billing construct. |
| FeeTier | skos:broadMatch `fibo-fnd-agr-ctr:ContractualElement` | — | Breakpoint bands are a FinOps extension. |
| FinancialGoal | skos:closeMatch `fibo-fnd-gao-obj:FinancialObjective` | — | Not yet reviewed. Measurable and time-bound, so closer to FIBO Objective than to FIBO Goal (broad, aspirational). |
| FinancialStatementLine | none | — | FIBO does not model financial statement presentation. Align to the US GAAP Financial Reporting Taxonomy (XBRL) if needed. |
| GLAccount | rdfs:subClassOf `fibo-fbc-pas-caa:LedgerAccount` | — | Chart-of-accounts entry in the general ledger. |
| HoldingClassification | skos:broadMatch `cmns-cls:Classifier` | — | A source-reported classification record, not the classifier scheme itself. |
| Household | rdfs:subClassOf `fibo-fnd-org-fm:Group` | rejected `fibo-ind-ei-ei:Household` | A group of parties served as a unit. FIBO IND Household is rejected: it is the statistical housing-unit household used in economic indicators. |
| HouseholdMembership | skos:broadMatch `cmns-pts:Situation` | skos:relatedMatch `cmns-org:Membership` | Commons Membership is defined for organizations; a household is not one. |
| IdentityVerification | skos:relatedMatch `fibo-fnd-aap-ppl:IdentityDocument` | — | Not yet reviewed. Ours records the verification of an identity document; FIBO models the document (passport and driver license are subclasses). |
| Interaction | skos:broadMatch `fibo-fnd-dt-oc:Occurrence` | — | FIBO has no CRM interaction or meeting class. |
| Invoice | none | skos:relatedMatch `fibo-fnd-pas-psch:PaymentObligation` | FIBO has no invoice class. UBL Invoice or schema.org Invoice are the usual external anchors. |
| JournalEntry | skos:closeMatch `fibo-fbc-pas-caa:AccountingTransaction` | — | FIBO: event recognized by an entry in the records of an account. Balanced multi-line structure is a FinOps extension. |
| JournalLine | skos:closeMatch `fibo-fbc-pas-caa:IndividualTransaction` | — | One debit or credit to a ledger account. |
| Jurisdiction | skos:closeMatch `cmns-loc:GeopoliticalEntity` | rejected `cmns-rga:Jurisdiction` | FinOps Jurisdiction is a country or US state code. Commons Jurisdiction is rejected despite the shared name: it is the legal power of a court or agency over an area. |
| LedgerDimensionMap | none | — | Not yet reviewed. No FIBO or Commons counterpart was identified for a record of which ERP dimension carries a tag; not searched exhaustively. |
| LifeEvent | skos:broadMatch `fibo-fnd-dt-oc:Occurrence` | — | FIBO has no personal life-event model. |
| MoneyMovementInstruction | none | — | Not yet reviewed. No FIBO or Commons counterpart: FIBO has no standing instruction. |
| ObservationPeriod | skos:closeMatch `cmns-dt:ExplicitDatePeriod` | — | Source extract interval with inclusive end date. |
| Office | skos:closeMatch `cmns-org:OrganizationalSubUnit` | skos:relatedMatch `cmns-sf:Site` | Branch as an organizational unit; virtual offices have no site. |
| Opportunity | none | — | FIBO has no sales or service opportunity model. |
| Organization | rdfs:subClassOf `cmns-org:Organization` | — | Unchanged from 0.3. Retirement plans are FIBO Agreements (PensionPlan, provisional), not organizations; confirm whether plans belong in this class. |
| Party | rdfs:subClassOf `cmns-pts:Party` | — | Upgraded from candidate close match. The earlier blocker was that FinOps Party includes trusts, but FIBO Trust is itself a BusinessEntity under cmns Organization and therefore a cmns Party. Estates still need the an open design decision split. |
| PartyRelationship | none | — | Not yet reviewed. No FIBO or Commons counterpart: FIBO has no trusted-contact or general person-to-person relationship. |
| Person | rdfs:subClassOf `fibo-fnd-aap-ppl:Person` | — | Unchanged from 0.3. |
| PersonProfile | none | skos:relatedMatch `fibo-fnd-gao-obj:InvestmentObjective` | Reported or modeled personal circumstances have no FIBO class. |
| PlanReview | skos:broadMatch `fibo-fnd-dt-oc:Occurrence` | skos:relatedMatch `fibo-fnd-arr-asmt:AssessmentEvent` | Financial-planning reviews are a FinOps extension. |
| Position | skos:closeMatch `fibo-fbc-pas-fpas:Position` | skos:relatedMatch `fibo-fnd-oac-own:Holding` | FIBO Position is a financial exposure; FinOps Position is a dated custodial holding snapshot in one account. |
| PostingRule | skos:broadMatch `fibo-fnd-law-lcap:Policy` | — | Firm-governed accounting rule; no FIBO counterpart. |
| ProductLine | skos:broadMatch `cmns-cls:Classifier` | skos:relatedMatch `fibo-fbc-pas-fpas:FinancialService` | Revenue roll-up category (wealth advisory, trust, tax, CFO services). |
| ProfitCenter | skos:broadMatch `cmns-cls:Classifier` | — | A management reporting dimension, like CostCenter; not an organizational unit. |
| Region | none | rejected `cmns-loc:GeographicRegion` | A management grouping of offices, not a geographic area. Commons GeographicRegion is rejected. |
| Report | skos:relatedMatch `fibo-fnd-arr-rep:Report` | — | FinOps Report is a report definition the model must support; FIBO Report is a report document. |
| ReportingEntity | rdfs:subClassOf `cmns-org:LegalEntity` | skos:relatedMatch `fibo-fbc-fct-fse:RegisteredInvestmentAdvisor`; skos:relatedMatch `fibo-fbc-fct-fse:TrustCompany` | Unchanged axiom from 0.3. Individual entities can additionally be typed as RegisteredInvestmentAdvisor or TrustCompany by entityRole. |
| Scenario | none | — | Hypothetical-fact context has no FIBO counterpart. |
| ScreeningResult | none | — | Not yet reviewed. No FIBO or Commons counterpart: FIBO has no sanctions or PEP screening. |
| Security | rdfs:subClassOf `fibo-fbc-fi-fi:FinancialInstrument` | skos:closeMatch `fibo-fbc-fi-fi:Security` | Resolves the 0.3 deferral: the axiom targets the broader FinancialInstrument, so held instruments that are not tradable securities stay valid. |
| ServiceAgreement | rdfs:subClassOf `fibo-fnd-pas-pas:ServiceAgreement` | — | Written contract between client and provider for services in exchange for compensation. |
| ServiceCase | skos:closeMatch `fibo-fnd-arr-rep:Request` | — | Client service request; case workflow is a FinOps extension. |
| ServiceCharge | skos:closeMatch `fibo-fbc-pas-caa:Fee` | — | FIBO Fee is a monetary amount; FinOps ServiceCharge is a charge record for a service and period. |
| ServicePlan | none | — | Not yet reviewed. No FIBO or Commons counterpart: Service cadence. |
| ServiceScopeItem | none | — | Not yet reviewed. No FIBO or Commons counterpart: Agreement scope line. |
| SourceIdentifier | rdfs:subClassOf `cmns-cxtid:ContextualIdentifier` | — | Identifier unique within a context (source system, tenant and object type). |
| SourceRecord | skos:closeMatch `cmns-doc:Record` | — | Consider W3C PROV-O for extraction provenance. |
| StaffMember | skos:relatedMatch `fibo-fnd-org-fm:Employee` | — | A person working for the firm in any role. FIBO models employment as a role; affiliated staff are not always employees. |
| Strategy | rdfs:subClassOf `fibo-fnd-gao-obj:Strategy` | skos:closeMatch `fibo-sec-fund-civ:InvestmentStrategy` (provisional) | InvestmentStrategy is provisional in FIBO, so the axiom targets the released Strategy. |
| SuitabilityDetermination | skos:broadMatch `fibo-fnd-arr-asmt:AssessmentEvent` | — | Not yet reviewed. A suitability determination is an assessment event. Proposed as "narrower"; recorded here as skos:broadMatch pending review. |
| TargetAllocation | none | — | Not yet reviewed. No FIBO or Commons counterpart: FIBO has no target allocation or model portfolio. |
| TaxIdentifier | skos:closeMatch `fibo-fnd-pty-pty:TaxIdentifier` | — | Not yet reviewed. Same concept: identifier assigned to a taxpayer. Proposed as "exact"; recorded here as skos:closeMatch pending review. |
| TaxLot | skos:closeMatch `fibo-be-oac-cown:TaxLot` | — | Not yet reviewed. Same concept: block of securities with a distinct cost basis for tax reporting. Proposed as "exact"; recorded here as skos:closeMatch pending review. |
| Transaction | rdfs:subClassOf `fibo-fbc-pas-caa:IndividualTransaction` | — | Event with monetary impact recorded against an account. |
| Trust | deferred `fibo-be-tr-tr:Trust` | — | Still blocked by an open design decision: the local class covers trusts and estates. After the split, bind Trust subClassOf FIBO Trust; an Estate class has no FIBO counterpart. |
| TruthContract | none | — | Data-quality contracts are governance metadata; consider SHACL shapes rather than FIBO. |
| Valuation | skos:closeMatch `fibo-fnd-arr-asmt:ValueAssessment` | skos:relatedMatch `fibo-fnd-arr-asmt:MarketValue` | Dated monetary measure. Market value matches FIBO MarketValue; AUM, RAUM and net worth are aggregate regulatory or planning measures with no FIBO class. |

## Properties

FIBO and Commons mostly model dates, amounts, names and identifiers as structured nodes, while the WDM uses literals. These rows are therefore SKOS annotations, not `rdfs:subPropertyOf` axioms.

| WDM properties | Relation | Target | Notes |
|---|---|---|---|
| openDate | skos:closeMatch | `fibo-fbc-pas-caa:hasOpenDate` | — |
| closeDate | skos:closeMatch | `fibo-fbc-pas-caa:hasCloseDate` | — |
| postingDate | skos:closeMatch | `fibo-fbc-pas-caa:hasPostingDate` | — |
| tradeDate | skos:closeMatch | `fibo-fbc-pas-fpas:hasTradeDate` | — |
| birthYear | skos:relatedMatch | `fibo-fnd-aap-ppl:hasDateOfBirth` | FinOps keeps year precision only. |
| transactionAmount, receiptAmount, invoiceAmount, feeAmount, valuationAmount, marketValue, serviceChargeAmount, appliedAmount, eventAmount, budgetAmount, debitAmount, creditAmount, payoutAmount, creditedRevenue, billableValue, adjustmentAmount, minimumFee | skos:closeMatch | `fibo-fnd-acc-cur:hasMonetaryAmount` | FIBO pattern is a MonetaryAmount node with hasAmount and hasCurrency; FinOps uses a decimal plus a record-level currency. |
| amountCurrency, baseCurrency, valuationCurrency, chargeCurrency | skos:closeMatch | `fibo-fnd-acc-cur:hasCurrency` | FIBO points to Currency individuals; FinOps holds ISO 4217 codes. |
| entityName | skos:closeMatch | `fibo-fnd-rel-rel:hasLegalName` | Both are datatype properties; a subPropertyOf candidate once domains are checked. |
| partyName, householdName, accountName, accountDisplayName, assetClassName, productLineName, regionName, planName, securityName, strategyName, periodName | skos:closeMatch | `cmns-dsg:hasName` | — |
| isin | skos:relatedMatch | `fibo-sec-sec-id:InternationalSecuritiesIdentificationNumber` | FIBO models the identifier as a node linked by isIdentifiedBy. |
| cusip | skos:relatedMatch | `fibo-sec-sec-idind:CommitteeOnUniformSecuritiesIdentificationProceduresNumber` | — |
| figi | skos:relatedMatch | `fibo-sec-sec-idind:FinancialInstrumentGlobalIdentifier` | — |
| identifiesRecord | skos:closeMatch | `cmns-id:identifies` | — |
| canonicalId, partyId, accountId, advisorId, householdId, billingGroupId, scheduleId, entryId, transactionId, invoiceNumber, feeBundleId, serviceAgreementId, accountCode, costCenterCode, officeCode, strategyCode, custodianCode | skos:relatedMatch | `cmns-id:isIdentifiedBy` | FinOps keys are literals; Commons links to an Identifier node. |
| validFrom, effectiveFrom, periodStart, observationStart, billingPeriodStart | skos:closeMatch | `cmns-dt:hasStartDate` | — |
| validTo, effectiveTo, periodEnd, observationEnd, billingPeriodEnd | skos:closeMatch | `cmns-dt:hasEndDate` | Check end-date conventions: validTo is exclusive, observationEnd inclusive. |
| asOfDate, valuationDate, assessmentDate, documentAssessmentDate, receiptDate, invoiceDate, documentDate, eventDate, lifeEventDate, reviewDate, interactionAt, actionRecordedAt | skos:closeMatch | `cmns-dt:hasDate` | — |
| recordedAt | skos:relatedMatch | `cmns-dt:hasObservedDateTime` | recordedAt is transaction time (when recorded), not observation time. |
| billingFrequency | skos:closeMatch | `fibo-fnd-dt-fd:hasRecurrenceInterval` | — |
| rolePlayedBy | skos:closeMatch | `cmns-rlcmp:isPlayedBy` | — |
| transactionOnAccount | skos:closeMatch | `fibo-fbc-pas-caa:appliesToAccount` | — |
| inAssetClass | skos:closeMatch | `cmns-cls:isClassifiedBy` | — |
| classificationOf | skos:relatedMatch | `cmns-cls:classifies` | — |
| memberOfHousehold, inBillingGroup, chargeInBundle | skos:closeMatch | `cmns-col:isMemberOf` | — |
| membershipParty | skos:relatedMatch | `cmns-col:hasMember` | FinOps membership is an n-ary record. |
| tierOf, lineOf | skos:closeMatch | `cmns-col:isConstituentOf` | — |
| employedBy | skos:closeMatch | `fibo-fnd-org-fm:isEmployedBy` | — |
| domiciledIn | skos:relatedMatch | `cmns-org:isDomiciledIn` | Commons means an entity's principal place of business; client legal domicile differs. |
| registeredIn | skos:closeMatch | `cmns-rga:isOrganizedIn` | — |
| parentEntity | skos:closeMatch | `fibo-be-oac-cctl:isSubsidiaryOf` | — |
| addressOf | skos:closeMatch | `fibo-fnd-plc-adr:hasAddress` | Inverse direction. |
| heldAtCustodian | skos:closeMatch | `cmns-org:isProvidedBy` | — |
| followsStrategy | skos:closeMatch | `fibo-fnd-gao-obj:hasStrategy` | — |
| assessmentOf, documentAssessmentOf | skos:closeMatch | `fibo-fnd-rel-rel:evaluates` | — |
| assertionSubject, caseFor, opportunityFor, reviewOf, actionAffects, documentForParty, documentForHousehold, valuationOf, lifeEventAffects | skos:relatedMatch | `cmns-doc:isAbout` | — |
| agreementForHousehold | skos:relatedMatch | `fibo-fnd-agr-ctr:hasContractParty` | A household is not a legal contract party; the signing parties must be resolved. |
| accountJurisdiction | skos:relatedMatch | `cmns-rga:isApplicableInJurisdiction` | — |
| goalFor | skos:relatedMatch | `fibo-fnd-gao-obj:hasObjective` | Not yet reviewed. Inverse direction: FIBO relates a party to its objective. |
| idExpiryDate | skos:relatedMatch | `fibo-fbc-fct-breg:hasExpiryDate` | Not yet reviewed.  |
| lotAcquisitionDate | skos:closeMatch | `fibo-fnd-dt-fd:hasAcquisitionDate` | Not yet reviewed.  |

## Value mappings

| Field | Value | FIBO / Commons class |
|---|---|---|
| AccountRole.roleType | owner | `fibo-fbc-pas-caa:AccountHolder` |
| AccountRole.roleType | joint owner | `fibo-fbc-pas-caa:AccountHolder` |
| AccountRole.roleType | trustee | `fibo-be-tr-tr:Trustee` |
| AccountRole.roleType | beneficiary | `fibo-fnd-agr-agr:Beneficiary` |
| AccountRole.roleType | grantor | `fibo-be-tr-tr:Trustor` |
| AccountRole.roleType | authorized agent | `cmns-bza:AuthorizedParty` |
| Account.registrationType | IRA | `fibo-sec-fund-pp:IndividualRetirementAccount` (provisional) |
| Account.registrationType | Roth IRA | `fibo-sec-fund-pp:IndividualRetirementAccount` (provisional) |

## Mappings carried from the source model

The source operational model declared eight close-match links. Each was re-examined; the table records its disposition.

| WDM class | Original target declared? | 0.3 disposition | Current disposition |
|---|---|---|---|
| Account | True | candidate subClassOf FIBO Account | fibo-fbc-pas-caa:InvestmentAccount (rdfs:subClassOf) |
| AccountRole | True | deferred | cmns-pts:PartyRole (skos:broadMatch) |
| Organization | False | candidate subClassOf cmns Organization | cmns-org:Organization (rdfs:subClassOf) |
| Party | False | candidate close match only | cmns-pts:Party (rdfs:subClassOf) |
| Person | True | candidate subClassOf FIBO Person | fibo-fnd-aap-ppl:Person (rdfs:subClassOf) |
| ReportingEntity | False | candidate subClassOf cmns LegalEntity | cmns-org:LegalEntity (rdfs:subClassOf) |
| Security | True | deferred | fibo-fbc-fi-fi:FinancialInstrument (rdfs:subClassOf) |
| Trust | True | deferred | fibo-be-tr-tr:Trust (deferred) |

## Gaps FIBO does not cover

FIBO and Commons have no classes for budgeting, invoices, advisor compensation, CRM opportunities and interactions, family and dependency relationships, financial-statement presentation, or field-level data provenance. Those classes are WDM extensions. Where a better external anchor exists, the notes column names it (W3C PROV-O, the US GAAP XBRL taxonomy, UBL).

## Open questions

1. Approve or amend the proposed subclass axioms, then promote approved ones into the domain modules and test them with a reasoner over the full import closure.
2. Split Trust from Estate so Trust can bind to FIBO Trust.
3. Settle the record-versus-thing pattern behind CanonicalRecord before binding it to Commons Record.
4. Decide whether held-away accounts load into Account, which would require the broader FIBO Account binding.
5. Decide whether to adopt FIBO structured patterns (MonetaryAmount, Identifier, Date nodes) in an RDF export profile, which would let property mappings become subPropertyOf axioms.
