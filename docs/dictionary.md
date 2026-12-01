# Data dictionary

Wealth Data Model, release 1.0.0.

Definitions of every business concept and field in the model, with value type, governed value list and data sensitivity. Each concept has its own section and can be linked directly, for example `docs/dictionary.md#Household`.

Value lists are published in the ontology as SKOS concept schemes.

## Classes

[Account](#account) · [AccountApplication](#accountapplication) · [AccountBalance](#accountbalance) · [AccountMapping](#accountmapping) · [AccountRole](#accountrole) · [AccountingEvent](#accountingevent) · [AccountingPeriod](#accountingperiod) · [Address](#address) · [Advisor](#advisor) · [AdvisorAction](#advisoraction) · [AdvisorAssignment](#advisorassignment) · [AdvisorCompensation](#advisorcompensation) · [Assertion](#assertion) · [Assessment](#assessment) · [AssetClass](#assetclass) · [AssetTransfer](#assettransfer) · [BillingAuthorization](#billingauthorization) · [BillingGroup](#billinggroup) · [BudgetLine](#budgetline) · [CanonicalRecord](#canonicalrecord) · [CaseMilestone](#casemilestone) · [CashApplication](#cashapplication) · [CashReceipt](#cashreceipt) · [ChartOfAccounts](#chartofaccounts) · [ClientDocument](#clientdocument) · [CompensationPlan](#compensationplan) · [ContactPoint](#contactpoint) · [CostCenter](#costcenter) · [Custodian](#custodian) · [DependentRelationship](#dependentrelationship) · [DigitalAccessEnrollment](#digitalaccessenrollment) · [DisclosureDelivery](#disclosuredelivery) · [DocumentAssessment](#documentassessment) · [FeeBundle](#feebundle) · [FeeCalculation](#feecalculation) · [FeeMechanic](#feemechanic) · [FeeSchedule](#feeschedule) · [FeeScheduleAssignment](#feescheduleassignment) · [FeeTier](#feetier) · [FinancialGoal](#financialgoal) · [FinancialStatementLine](#financialstatementline) · [GLAccount](#glaccount) · [HoldingClassification](#holdingclassification) · [Household](#household) · [HouseholdMembership](#householdmembership) · [IdentityVerification](#identityverification) · [Interaction](#interaction) · [Invoice](#invoice) · [JournalEntry](#journalentry) · [JournalLine](#journalline) · [Jurisdiction](#jurisdiction) · [LedgerDimensionMap](#ledgerdimensionmap) · [LifeEvent](#lifeevent) · [MoneyMovementInstruction](#moneymovementinstruction) · [ObservationPeriod](#observationperiod) · [Office](#office) · [Opportunity](#opportunity) · [Organization](#organization) · [Party](#party) · [PartyRelationship](#partyrelationship) · [Person](#person) · [PersonProfile](#personprofile) · [PlanReview](#planreview) · [Position](#position) · [PostingRule](#postingrule) · [ProductLine](#productline) · [ProfitCenter](#profitcenter) · [Region](#region) · [Report](#report) · [ReportingEntity](#reportingentity) · [Scenario](#scenario) · [ScreeningResult](#screeningresult) · [Security](#security) · [ServiceAgreement](#serviceagreement) · [ServiceCase](#servicecase) · [ServiceCharge](#servicecharge) · [ServicePlan](#serviceplan) · [ServiceScopeItem](#servicescopeitem) · [SourceIdentifier](#sourceidentifier) · [SourceRecord](#sourcerecord) · [StaffMember](#staffmember) · [Strategy](#strategy) · [SuitabilityDetermination](#suitabilitydetermination) · [TargetAllocation](#targetallocation) · [TaxIdentifier](#taxidentifier) · [TaxLot](#taxlot) · [Transaction](#transaction) · [Trust](#trust) · [TruthContract](#truthcontract) · [Valuation](#valuation)

## Account

An advisory account held at a custodian. Advised by one SEC registrant for regulatory AUM. The lowest grain for billing and positions.

Module: foundation · Kind: entity · Classification: restricted · IRI: `https://finopspartners.io/ontology/wdm#Account`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `accountDisplayName` | string | Display label for a financial account; not an identifier. |  | PII |
| `accountId` | string | The account number as the custodian or PMS identifies it. Held masked outside restricted views; the canonical key is canonicalId. |  | restricted-PII |
| `accountJurisdiction` | Jurisdiction | Jurisdiction whose law governs the account, such as the state for a UTMA or a non-US jurisdiction for an offshore account. |  |  |
| `accountStatus` | string | Lifecycle status of the account at the custodian. Allowed values: code set account_status. The firm's management relationship is in managementStatus. | account_status |  |
| `accountTitle` | string | Legal account title as registered with the custodian. |  | PII |
| `advisedByEntity` | ReportingEntity | The SEC registrant that advises the account and reports it in regulatory AUM. |  |  |
| `baseCurrency` | string | Currency the account is valued and reported in, as an ISO 4217 code. | currency |  |
| `cashSweepOption` | string | Cash sweep vehicle or program the account uses. Allowed values: code set cash_sweep_option. | cash_sweep_option |  |
| `closeDate` | date | Date the custodian closed the account. Empty while the account is open. |  |  |
| `followsStrategy` | Strategy | Investment strategy or model the account is managed to. |  |  |
| `heldAtCustodian` | Custodian | Qualified custodian that holds the account's assets. |  |  |
| `inBillingGroup` | BillingGroup | Billing group whose fee schedule and breakpoints apply to the account. |  |  |
| `isDiscretionary` | boolean | True when the firm has discretionary authority to trade the account. Drives the discretionary / non-discretionary split of regulatory AUM. |  |  |
| `isRAUMEligible` | boolean | True when the account receives continuous and regular supervisory or management services, so it counts toward regulatory AUM (Form ADV Item 5.F). |  |  |
| `managementStatus` | string | Whether and how the firm manages the account. Allowed values: code set management_status. Distinct from the custodian's accountStatus. | management_status |  |
| `openDate` | date | Date the custodian opened the account. |  |  |
| `registrationType` | string | How the account is registered with the custodian. Allowed values: code set registration_type. | registration_type |  |
| `taxStatus` | string | Tax treatment of the account. Allowed values: code set tax_status. | tax_status |  |

## AccountApplication

An account application submitted to a custodian, with status, dates and not-in-good-order reasons.

Module: servicing · Kind: record · Classification: restricted · IRI: `https://finopspartners.io/ontology/wdm#AccountApplication`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `applicationForAccount` | Account | Account being opened. |  |  |
| `applicationStatus` | string | Status of the account application. Allowed values: code set application_status. | application_status |  |
| `applicationSubmittedDate` | date | Date submitted to the custodian. |  |  |
| `applicationSubmittedTo` | Custodian | Custodian receiving the application. |  |  |
| `custodianDecisionDate` | date | Date the custodian accepted or rejected. |  |  |
| `nigoReason` | string | Reason the custodian returned the application not in good order. Allowed values: code set nigo_reason. | nigo_reason |  |

## AccountBalance

Balance of one GL account for one accounting period and reporting entity, as reported by the ERP. Read from the ledger for tie-out; never calculated by the canonical model.

Module: finance · Kind: record · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#AccountBalance`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `balanceAccount` | GLAccount | Account the balance belongs to. |  |  |
| `balanceEntity` | ReportingEntity | Reporting entity the balance is reported for. |  |  |
| `balancePeriod` | AccountingPeriod | Accounting period the balance is reported for. |  |  |
| `endingBalance` | decimal | Ending balance for the period as reported by the ERP, in the entity's base currency. |  |  |
| `periodCredits` | decimal | Total credits posted to the account in the period, as reported by the ERP. |  |  |
| `periodDebits` | decimal | Total debits posted to the account in the period, as reported by the ERP. |  |  |

## AccountMapping

Time-bounded mapping from an account in a client's chart to a common account or financial statement line, with its approval status. Records the mapping; it does not post or reclassify anything.

Module: finance · Kind: relationship · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#AccountMapping`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `mappingBasis` | string | Why the source account maps to this target, in the finance owner's words. Free text. |  |  |
| `mappingStatus` | string | Approval status of an account mapping. Allowed values: code set mapping_status. A mapping is evidence of a decision by the client's finance owner. | mapping_status |  |
| `mapsFromAccount` | GLAccount | Account in the client's chart that is being mapped. |  |  |
| `mapsToAccount` | GLAccount | Common account the client's account maps to, where one is used. |  |  |
| `mapsToStatementLine` | FinancialStatementLine | Financial statement line the client's account maps to. |  |  |

## AccountRole

Links a party to an account in a stated role: owner, joint owner, trustee, beneficiary, grantor or authorized agent.

Module: foundation · Kind: relationship · Classification: restricted · IRI: `https://finopspartners.io/ontology/wdm#AccountRole`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `beneficiaryDesignationLevel` | string | Priority of a beneficiary designation. Allowed values: code set beneficiary_level. | beneficiary_level |  |
| `beneficiaryShare` | decimal | Beneficiary's share of the account, as a fraction from 0 to 1. |  |  |
| `roleOnAccount` | Account | Account on which the party holds the role. |  |  |
| `rolePlayedBy` | Party | Party that holds the role on the account. |  |  |
| `roleType` | string | Role a party holds on an account. Allowed values: code set account_role_type. | account_role_type |  |

## AccountingEvent

A business event that must be booked: fee billed, fee earned, fee collected, fee adjusted, refund, advisor compensation accrued or paid. Its entity is the owner of the fee schedule's product line. The hand-off from the client grain to the ledger; client keys stop here.

Module: revenue · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#AccountingEvent`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `eventAmount` | decimal | Amount of the business event to be booked, in the event's currency, before it is split into debit and credit lines. |  |  |
| `eventDate` | date | Date the business event occurred, such as the billing date, the earning date or the cash receipt date. |  |  |
| `eventEntity` | ReportingEntity | Reporting entity that books the event: the entity that owns the fee schedule's product line. |  |  |
| `eventFromCash` | CashApplication | Cash application that gave rise to this event, for fee-collected events. |  |  |
| `eventFromCharge` | ServiceCharge | Non-AUM service charge (for example tax, trust, estate or insurance) the accounting event books. |  |  |
| `eventFromComp` | AdvisorCompensation | Advisor compensation record that gave rise to this event, for compensation accrued or paid events. |  |  |
| `eventFromFee` | FeeCalculation | Fee calculation that gave rise to this event, for fee billed, earned or adjusted events. |  |  |
| `eventPeriod` | AccountingPeriod | Accounting period in which the event is booked. |  |  |
| `eventType` | string | Type of business event to be booked. Allowed values: code set accounting_event_type. Must match a posting rule event type. | accounting_event_type |  |
| `routingRuleVersion` | string | Version of the approved legal entity routing rule; unmapped routes must be exceptions. |  |  |

## AccountingPeriod

A fiscal period with open or closed status.

Module: finance · Kind: reference · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#AccountingPeriod`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `periodEnd` | date | Last day of the fiscal period, inclusive. |  |  |
| `periodName` | string | Name of the fiscal period as the ERP labels it, such as 2026-10 or Q3 FY26. |  |  |
| `periodStart` | date | First day of the fiscal period, inclusive. |  |  |
| `periodStatus` | string | Whether the period is open or closed for posting in the ERP. | period_status |  |

## Address

An address of a specified record, with purpose and valid time. An address does not establish legal domicile or tax jurisdiction.

Module: foundation · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Address`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `addressCity` | string | Source-provided city name. |  |  |
| `addressCountry` | string | Source-provided country code, with governed coding scheme. | country |  |
| `addressLine1` | string | Street address line 1. |  | PII |
| `addressLine2` | string | Street address line 2. |  | PII |
| `addressOf` | CanonicalRecord | Party or account the address belongs to. |  |  |
| `addressPurpose` | string | Purpose such as mailing or residence; not a tax conclusion. | address_purpose |  |
| `addressRegion` | string | Source-provided state or region code; country must be separately qualified. | country_subdivision |  |
| `postalCode` | string | Postal or ZIP code. |  | PII |

## Advisor

A firm employee or affiliated adviser credited with account revenue and paid under a compensation plan.

Module: foundation · Kind: entity · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#Advisor`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `advisorId` | string | The firm's identifier for the advisor, unique within the firm. |  |  |
| `advisorStatus` | string | Employment or affiliation status of the advisor. Allowed values: code set staff_status. | staff_status |  |
| `basedInOffice` | Office | Office the advisor belongs to. |  |  |
| `crdNumber` | string | FINRA Central Registration Depository number of the advisor's investment adviser representative registration. |  |  |
| `employedBy` | ReportingEntity | Reporting entity that employs or contracts the advisor. |  |  |
| `paidUnderPlan` | CompensationPlan | Compensation plan the advisor is currently paid under. |  |  |

## AdvisorAction

Recorded advisor action linked to its triggering event and affected record; not an execution instruction.

Module: engagement · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#AdvisorAction`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `actionAffects` | CanonicalRecord | Subject affected by the advisor action. |  |  |
| `actionByAdvisor` | Advisor | Advisor to whom the recorded action is attributed. |  |  |
| `actionForEvent` | LifeEvent | Unique triggering event associated with the action, not only its type. |  |  |
| `actionRecordedAt` | dateTime | Time the advisor action was recorded; execution completion requires separate evidence. |  |  |
| `actionType` | string | Type of recorded action. Allowed values: code set advisor_action_type. | advisor_action_type |  |

## AdvisorAssignment

Assigns a person to a household in a role. Target model: exactly one lead advisor per household with access to all its parties, accounts, holdings and products; co-advisors and specialists (tax, trust officer, CFO services) have a limited access scope. Carries the revenue credit split. Account-level credit is an exception flagged in the gap analysis.

Module: relationships · Kind: relationship · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#AdvisorAssignment`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `accessScope` | string | What the assignee can see for the household. Allowed values: code set access_scope. | access_scope |  |
| `accountException` | Account | Account the credit split applies to, where current practice credits at account level instead of household level. Each use is a gap against the target model. |  |  |
| `assignedAdvisor` | Advisor | Advisor or staff member assigned to the household. |  |  |
| `assignedHousehold` | Household | Target grain for advisor assignment. |  |  |
| `assignmentProductLine` | ProductLine | Product line the credit split or specialist role is limited to, such as trust fees credited to a trust officer. |  |  |
| `assignmentRole` | string | Role of the assignee on the household. Allowed values: code set assignment_role. | assignment_role |  |
| `effectiveFrom` | date | First date the assignment applies, inclusive. |  |  |
| `effectiveTo` | date | Last date the assignment applies, inclusive. Empty while the assignment is current. |  |  |
| `splitShare` | decimal | Share of the household's revenue credited to this assignment for the product line, as a fraction from 0 to 1. Shares for a household and product line total 1; specialists with no credit carry 0. |  |  |

## AdvisorCompensation

Compensation for one advisor for one period: credited revenue, payout rate and payout amount.

Module: compensation · Kind: record · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#AdvisorCompensation`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `compForAdvisor` | Advisor | Advisor the compensation is for. |  |  |
| `compPeriod` | AccountingPeriod | Accounting period the compensation covers. |  |  |
| `compUnderPlan` | CompensationPlan | Compensation plan used to calculate the payout. |  |  |
| `creditedRevenue` | decimal | Sum of fees earned on the households the advisor is assigned to, times the advisor's split for that product line, for the period. |  |  |
| `payoutAmount` | decimal | Credited revenue times payout rate. |  |  |

## Assertion

A field-level assertion about a record, with source, knowledge status, method and time. Multiple conflicting assertions may coexist.

Module: foundation · Kind: provenance · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Assertion`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `assertedDatatype` | anyURI | Datatype of the asserted lexical value. |  |  |
| `assertedProperty` | anyURI | IRI of the property whose value is asserted. |  |  |
| `assertedValue` | string | Lossless lexical assertion value; datatype and unit must accompany numeric or temporal assertions. |  |  |
| `assertionMethod` | string | Method and version that produced the assertion, including rule or model version when applicable. Free text. |  |  |
| `assertionSubject` | CanonicalRecord | Record about which the assertion is made. |  |  |
| `knowledgeStatus` | string | How an asserted value is known. Allowed values: code set knowledge_status. | knowledge_status |  |

## Assessment

Dated assessment of a record, with type, result, methodology and evidence. A risk or coverage label is not a recommendation.

Module: planning · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Assessment`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `assessmentDate` | date | As-of date of the assessment. |  |  |
| `assessmentInstrument` | string | Questionnaire or tool used, such as a named risk questionnaire. |  |  |
| `assessmentInstrumentVersion` | string | Version of the instrument. |  |  |
| `assessmentMethod` | string | Methodology used to reach the result, such as a scoring model and its version. Free text. The questionnaire or tool used is in assessmentInstrument. |  |  |
| `assessmentOf` | CanonicalRecord | Subject of the assessment. |  |  |
| `assessmentResult` | string | Outcome of the assessment, such as a risk tolerance score or band, as the instrument reports it. Free text or a score; not a code set. |  |  |
| `assessmentType` | string | Governed type of client assessment. Allowed values: code set assessment_type. | assessment_type |  |

## AssetClass

Firm-defined asset class for security roll-up.

Module: portfolio · Kind: reference · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#AssetClass`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `assetClassName` | string | Firm name of the asset class, such as US large cap equity or core fixed income. |  |  |

## AssetTransfer

A request to transfer assets into an account from another institution (ACAT or non-ACAT), with method, status and dates.

Module: servicing · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#AssetTransfer`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `cedingCustodian` | Custodian | Delivering custodian, when it is a known custodian. |  |  |
| `cedingInstitutionName` | string | Name of the delivering institution. |  |  |
| `contraAccountLast4` | string | Last four digits of the delivering account. |  | PII |
| `transferCompletedDate` | date | Date completed. |  |  |
| `transferForm` | ClientDocument | Transfer initiation form. |  |  |
| `transferIntoAccount` | Account | Receiving account. |  |  |
| `transferMethod` | string | How the assets move. Allowed values: code set transfer_method. | transfer_method |  |
| `transferRejectReason` | string | Reason the transfer was rejected, if any. Allowed values: code set transfer_reject_reason. | transfer_reject_reason |  |
| `transferStatus` | string | Status of the transfer. Allowed values: code set transfer_status. | transfer_status |  |
| `transferSubmittedDate` | date | Date submitted. |  |  |

## BillingAuthorization

Client authorization for how fees are collected, such as custodian fee deduction from an account.

Module: revenue · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#BillingAuthorization`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `billingAuthorizationDate` | date | Date the authorization was signed. |  |  |
| `billingAuthorizationFor` | Account | Account the authorization applies to. |  |  |
| `billingAuthorizationSignedBy` | Party | Party who signed. |  |  |
| `billingAuthorizationStatus` | string | Status of a standing authorization or instruction. Allowed values: code set authorization_status. | authorization_status |  |
| `billingAuthorizationType` | string | How the client authorized fees to be collected. Allowed values: code set payment_method. | payment_method |  |

## BillingGroup

Accounts billed together for breakpoint aggregation, under one fee schedule and one payment method.

Module: revenue · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#BillingGroup`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `billingGroupId` | string | The billing system's identifier for the billing group. |  |  |
| `groupOfHousehold` | Household | Household the billing group belongs to. |  |  |
| `paymentMethod` | string | How the group's fees are paid. Allowed values: code set payment_method. | payment_method |  |
| `usesFeeSchedule` | FeeSchedule | Fee schedule in force for the billing group today. A derived view of the current FeeScheduleAssignment; calculations use the assignment in force for the billing period. |  |  |

## BudgetLine

A budgeted amount by entity, cost center, GL account and period, for a named budget version.

Module: finance · Kind: record · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#BudgetLine`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `budgetAccount` | GLAccount | GL account the budget amount is set for. |  |  |
| `budgetAmount` | decimal | Budgeted amount for the account, entity, cost center and period, in the entity's base currency. |  |  |
| `budgetCostCenter` | CostCenter | Cost center the budget amount is set for. |  |  |
| `budgetEntity` | ReportingEntity | Reporting entity the budget amount is set for. |  |  |
| `budgetPeriod` | AccountingPeriod | Accounting period the budget amount is set for. |  |  |
| `budgetVersion` | string | Name of the budget or forecast version, such as FY27 budget or Q2 reforecast. |  |  |

## CanonicalRecord

Identifiable record with provenance and time metadata. Logical record identity does not imply real-world identity equivalence.

Module: foundation · Kind: abstract · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#CanonicalRecord`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `amountCurrency` | string | Default currency of the monetary attributes on this record, as an ISO 4217 code. Precedence: an attribute's own currency field wins, then this, then the account's baseCurrency. | currency |  |
| `canonicalId` | string | Opaque identifier for the canonical record, assigned in the client's environment and unique across the deployment. Source identifiers are kept separately in SourceIdentifier. |  |  |
| `dataClassification` | string | Highest confidentiality class of the record, computed from the control categories of the record's own elements; never set by hand. | data_classification |  |
| `hasSourceEvidence` | SourceRecord | Source evidence supporting the record or field-level assertion. |  |  |
| `inScenario` | Scenario | Scenario context; absence does not establish that data is observed. |  |  |
| `observedInPeriod` | ObservationPeriod | Observation interval of this record version. |  |  |
| `recordStatus` | string | Technical lifecycle status of this record version in the canonical store. Allowed values: code set record_status. Business status is held in each class's own status attribute. | record_status |  |
| `recordedAt` | dateTime | Time this record version was recorded; historical versions must not be silently overwritten. |  |  |
| `validFrom` | dateTime | Inclusive start of real-world validity; distinct from when recorded. |  |  |
| `validTo` | dateTime | Exclusive end of validity, if known; must follow validFrom. |  |  |

## CaseMilestone

A tracked step within a service case, such as an onboarding phase step, with status and dates.

Module: engagement · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#CaseMilestone`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `milestoneAssignedTo` | StaffMember | Staff member responsible for completing the step. |  |  |
| `milestoneCode` | string | Governed step code, such as an onboarding motion step. |  |  |
| `milestoneCompletedDate` | date | Date the step was completed. |  |  |
| `milestoneDueDate` | date | Date the step is due. |  |  |
| `milestoneOfCase` | ServiceCase | Case this milestone belongs to. |  |  |
| `milestoneStatus` | string | Status of the step. Allowed values: code set work_status. | work_status |  |

## CashApplication

Matches a cash receipt to fee calculations or invoices. Unapplied cash and open receivables come from here.

Module: revenue · Kind: relationship · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#CashApplication`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `appliedAmount` | decimal | Portion of the cash receipt applied to the fee calculation or invoice. |  |  |
| `appliedToFee` | FeeCalculation | Fee calculation the cash is applied to, for custodian-debited fees. |  |  |
| `appliedToInvoice` | Invoice | Invoice the cash is applied to, for invoiced fees. |  |  |
| `appliesReceipt` | CashReceipt | Cash receipt being applied. |  |  |
| `matchStatus` | string | How the receipt was matched. Allowed values: code set match_status. | match_status |  |

## CashReceipt

Cash received: a custodian fee remittance or a client payment by ACH, wire or check.

Module: revenue · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#CashReceipt`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `paymentSubmittedDate` | date | Date the payer submitted payment, distinct from settlement (receiptDate). |  |  |
| `receiptAmount` | decimal | Amount of cash received, before it is applied to fees or invoices. |  |  |
| `receiptDate` | date | Date the cash settled in the firm's account. |  |  |
| `receiptMethod` | string | How the cash arrived. Allowed values: code set receipt_method. | receipt_method |  |
| `receivedFromParty` | Party | Party that paid: a client, a related entity or a non-client payer. For custodian fee remittances, the owners of the debited accounts; for bank receipts, the remitter resolved to a party. Unresolved payers remain exceptions, never defaulted. |  |  |
| `settledByTransaction` | Transaction | Links a custodian fee remittance to the fee-debit transactions in client accounts. |  |  |

## ChartOfAccounts

A named chart of accounts kept by one reporting entity or shared by several. Describes the client's own chart as the ERP holds it; the canonical model does not prescribe one.

Module: finance · Kind: reference · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#ChartOfAccounts`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `chartName` | string | Name of the chart of accounts as the reporting entity knows it. |  |  |
| `chartOfEntity` | ReportingEntity | Reporting entity that keeps this chart of accounts. |  |  |

## ClientDocument

A client record such as an advisory agreement, investment policy statement, trust agreement or tax return. Access follows the assignment scope; retention follows Rule 204-2.

Module: evidence · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#ClientDocument`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `documentDate` | date | Date shown on the document itself, such as a statement date or the date a tax return covers. Distinct from the executed and received dates. |  |  |
| `documentExecutedDate` | date | Date the document was signed or executed, if applicable. |  |  |
| `documentForHousehold` | Household | Household the document belongs to. |  |  |
| `documentForParty` | Party | Party the document is about or was signed by, where it relates to one party rather than the whole household. |  |  |
| `documentId` | string | The document system's identifier for the document; the business key. |  |  |
| `documentReceivedDate` | date | Date the firm received the document. |  |  |
| `documentStatus` | string | Status of the document. Allowed values: code set document_status. | document_status |  |
| `documentType` | string | Governed document type. Allowed values: code set document_type. | document_type |  |
| `retainUntil` | date | Rule 204-2 retention end date. |  |  |

## CompensationPlan

The payout terms for an advisor. Currently a single payout rate on credited revenue; grids and team pools are extensions.

Module: compensation · Kind: entity · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#CompensationPlan`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `payoutRate` | decimal | Fraction of credited revenue paid to the advisor, from 0 to 1. |  |  |
| `planName` | string | Name of the compensation plan as the firm knows it. |  |  |

## ContactPoint

A way to reach a party, such as an email address or phone number, with type and primary flag. Contact values are personal data.

Module: foundation · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#ContactPoint`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `contactPointOf` | Party | Party reached through this contact point. |  |  |
| `contactPointType` | string | Kind of contact point. Allowed values: code set contact_point_type. | contact_point_type |  |
| `contactPointValue` | string | The address or number. Personal data. |  | PII |
| `isPrimaryContactPoint` | boolean | Preferred contact point of this type. |  |  |

## CostCenter

Ledger dimension for expense ownership and budgeting.

Module: organization · Kind: entity · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#CostCenter`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `costCenterCode` | string | The ERP's code for the cost center. |  |  |
| `costCenterOfEntity` | ReportingEntity | Reporting entity the cost center belongs to. |  |  |
| `costCenterOffice` | Office | Office the cost center belongs to, where cost centers are set up by office. |  |  |

## Custodian

The qualified custodian holding the account assets and, for debited fees, remitting the fee.

Module: foundation · Kind: entity · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#Custodian`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `custodianCode` | string | Short code identifying the custodian, such as SCHW or FIDO, governed by a code list. |  |  |

## DependentRelationship

Relationship between a person and dependent person. Legal dependency, identity, birth precision and valid time require qualification.

Module: planning · Kind: relationship · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#DependentRelationship`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `dependentOfPerson` | Person | Person with whom dependency is asserted. |  |  |
| `dependentPerson` | Person | Person identified as the dependent; ambiguous identities remain unresolved. |  |  |

## DigitalAccessEnrollment

Status of a party enrollment in a client portal or digital vault. Credentials are never stored.

Module: engagement · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#DigitalAccessEnrollment`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `digitalPlatform` | string | Digital platform the party is enrolled in. Allowed values: code set digital_platform. | digital_platform |  |
| `enrollmentDate` | date | Date enrolled. |  |  |
| `enrollmentForParty` | Party | Party enrolled. |  |  |
| `enrollmentStatus` | string | Status of the enrollment. Allowed values: code set enrollment_status. | enrollment_status |  |
| `mfaEnabled` | boolean | Whether multi-factor authentication is set up. |  |  |

## DisclosureDelivery

Dated delivery of a regulatory disclosure (Form ADV Part 2A/2B, Form CRS, Privacy Notice) to a party, with method, version and acknowledgment.

Module: regulatory · Kind: record · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#DisclosureDelivery`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `disclosureAcknowledgedDate` | date | Date the recipient acknowledged receipt, if captured. |  |  |
| `disclosureDeliveredTo` | Party | Recipient. |  |  |
| `disclosureDeliveryDate` | date | Date delivered. |  |  |
| `disclosureDeliveryMethod` | string | How the disclosure was delivered. Allowed values: code set delivery_method. | delivery_method |  |
| `disclosureDocument` | ClientDocument | Document delivered. |  |  |
| `disclosureType` | string | Regulatory disclosure delivered to a client. Allowed values: code set disclosure_type. | disclosure_type |  |
| `disclosureVersion` | string | Version or filing date of the disclosure delivered. |  |  |

## DocumentAssessment

Dated assertion about availability of a document of a specified type; found, not found and unknown differ from legal validity.

Module: evidence · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#DocumentAssessment`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `assessedDocument` | ClientDocument | Available document, when identified; missing document observations need no fabricated document. |  |  |
| `assessedDocumentType` | string | Document category being assessed. Allowed values: code set document_type. | document_type |  |
| `documentAssessmentDate` | date | Date evidence about document availability was assessed. |  |  |
| `documentAssessmentOf` | CanonicalRecord | Party or household whose document availability is assessed. |  |  |
| `documentAvailability` | string | Whether evidence of a document was found. Allowed values: code set document_availability. | document_availability |  |

## FeeBundle

Grouping of service charges for a combined fee arrangement; allocation rules and legal entities remain explicit.

Module: revenue · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#FeeBundle`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `convergedFeeStatus` | string | Source-reported combined-fee arrangement status; does not prove reconciliation. | converged_fee_status |  |
| `feeBundleId` | string | Identifier of the fee bundle arrangement. |  |  |

## FeeCalculation

The calculated fee for one account for one billing period: billable value, fee, adjustments and approval status.

Module: revenue · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#FeeCalculation`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `adjustmentAmount` | decimal | Net adjustment to the calculated fee for the period, such as credits, waivers or prorations for flows and terminations. Negative reduces the fee. |  |  |
| `adjustmentApprovalDate` | date | Date the fee adjustment was approved. Required when adjustmentAmount is present and not zero; an adjustment counts toward the expected fee only when approved on or before the calculation. |  |  |
| `adjustmentApprovedBy` | StaffMember | Staff member who approved the fee adjustment. Required when adjustmentAmount is present and not zero. Sourced from the billing system or PMS. |  |  |
| `billableValue` | decimal | Asset value the fee was calculated on for this account and period, as the billing system reports it, after exclusions and on the schedule's valuation basis. |  |  |
| `billingPeriodEnd` | date | Last day of the billing period the fee covers, inclusive. The calculation's time anchor. |  |  |
| `billingPeriodStart` | date | First day of the billing period the fee covers, inclusive. |  |  |
| `calcStatus` | string | Approval status of the calculation. Allowed values: code set calc_status. Whether the fee was invoiced is tracked on the invoice. | calc_status |  |
| `calculatedForAccount` | Account | Account the fee is calculated for. |  |  |
| `calculatedForGroup` | BillingGroup | Billing group whose aggregated value set the breakpoints for this calculation. |  |  |
| `calculatedUsingSchedule` | FeeSchedule | Fee schedule applied in this calculation: the one assigned to the billing group for the billing period. |  |  |
| `feeAmount` | decimal | Fee charged for the account and period, as the billing system calculated it, after the minimum and adjustments. |  |  |

## FeeMechanic

Governed calculation mechanic for a fee, independent of source labels: graduated bands, whole balance at tier reached, flat rate, fixed amount, retainer, flat project, percent of corpus, commission or hourly.

Module: revenue · Kind: reference · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#FeeMechanic`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `feeMechanicCode` | string | Stable code of the governed mechanic. | fee_mechanic |  |
| `isAssetBased` | boolean | True when the fee is computed from an asset value. |  |  |

## FeeSchedule

Agreed fee terms: method (tiered, blended, flat), frequency, advance or arrears, valuation basis and minimum.

Module: revenue · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#FeeSchedule`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `billingFrequency` | string | How often fees are billed. Allowed values: code set frequency. | frequency |  |
| `billingTiming` | string | When a fee is billed relative to the service period. Allowed values: code set billing_timing. | billing_timing |  |
| `feeMechanic` | FeeMechanic | Governed calculation mechanic of this schedule. This, not the source label in feeMethod, drives the expected fee. |  |  |
| `feeMethod` | string | Fee method label as the source system reports it, kept as evidence only. Calculations use feeMechanic; source labels map to mechanics in the crosswalk (for example, "AUM_Tiered" can mean whole balance at tier reached). |  |  |
| `fixedFeeAmount` | decimal | Annual fee amount for a fixed_amount schedule, converted to each billing period by the billing frequency, the same way rateBps is. |  |  |
| `forProductLine` | ProductLine | The service the fee is charged for. Determines the booking entity. |  |  |
| `minimumFee` | decimal | Minimum fee charged per billing period, applied when the calculated fee is lower. |  |  |
| `scheduleId` | string | The billing system's identifier for the fee schedule. |  |  |
| `valuationBasis` | string | Which asset value the fee is calculated on. Allowed values: code set valuation_basis. | valuation_basis |  |

## FeeScheduleAssignment

Effective-dated assignment of a fee schedule to a billing group, supporting grandfathering and schedule changes.

Module: revenue · Kind: relationship · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#FeeScheduleAssignment`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `assignedFeeSchedule` | FeeSchedule | Schedule assigned. |  |  |
| `assignmentEffectiveFrom` | date | First date the schedule applies to the billing group, inclusive. |  |  |
| `assignmentEffectiveTo` | date | Last date the schedule applies to the billing group, inclusive. Empty while the assignment is current. |  |  |
| `assignmentReason` | string | Why a schedule was assigned. Allowed values: code set assignment_reason. | assignment_reason |  |
| `scheduleAssignedTo` | BillingGroup | Billing group the schedule is assigned to. |  |  |

## FeeTier

One breakpoint band of a fee schedule with its rate in basis points.

Module: revenue · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#FeeTier`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `lowerBound` | decimal | Lowest asset value in the band, inclusive. |  |  |
| `rateBps` | decimal | Annual rate in basis points. |  |  |
| `tierLabel` | string | Source fee tier label; retain thresholds and marginal versus blended method separately. |  |  |
| `tierOf` | FeeSchedule | Fee schedule the band belongs to. |  |  |
| `upperBound` | decimal | Highest asset value in the band, exclusive. Empty for the top band. |  |  |

## FinancialGoal

A client goal with type, target amount, target date and priority, as captured in discovery. Not a projection or advice.

Module: planning · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#FinancialGoal`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `goalDescription` | string | Client description of the goal. |  | PII |
| `goalFor` | CanonicalRecord | Household or party the goal belongs to. |  |  |
| `goalId` | string | The planning tool's identifier for the goal; the business key. |  |  |
| `goalPriority` | integer | Relative priority, 1 highest. |  |  |
| `goalTargetAmount` | decimal | Target amount in the goal currency. |  |  |
| `goalTargetDate` | date | Target date. |  |  |
| `goalType` | string | Category of the goal. Allowed values: code set goal_type. | goal_type |  |

## FinancialStatementLine

A presentation line on the balance sheet or income statement. Income statement lines carry the category: revenue, compensation or non-compensation.

Module: finance · Kind: reference · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#FinancialStatementLine`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `lineCategory` | string | Category of the statement line. Allowed values: code set statement_line_category. | statement_line_category |  |
| `lineCode` | string | The firm's code for the statement line, such as BS-100 or IS-100; the business key. |  |  |
| `sortOrder` | integer | Position of the line when the statement is presented, lowest first. |  |  |
| `statementType` | string | Statement the line appears on. Allowed values: code set statement_type. | statement_type |  |

## GLAccount

An account in the chart of accounts with its type and normal balance.

Module: finance · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#GLAccount`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `accountCode` | string | The account number in the client's chart of accounts, such as 4000. |  |  |
| `accountName` | string | The account name in the client's chart of accounts, such as Advisory fee revenue. |  |  |
| `glAccountType` | string | Type of account. Allowed values: code set gl_account_type. | gl_account_type |  |
| `inChart` | ChartOfAccounts | Chart of accounts this account belongs to. |  |  |
| `normalBalance` | string | Side on which the account normally carries its balance. Allowed values: code set normal_balance. | normal_balance |  |
| `parentAccount` | GLAccount | Roll-up parent of this account within its chart, as the ERP holds it. |  |  |
| `presentedOn` | FinancialStatementLine | Financial statement line the account rolls up to. |  |  |

## HoldingClassification

Source-reported product or registration classification, retained without inventing securities, positions or balances.

Module: portfolio · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#HoldingClassification`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `classificationOf` | CanonicalRecord | Record to which a reported classification applies. |  |  |
| `classificationValue` | string | Source product or registration label; not a security master identity. |  |  |

## Household

The relationship unit: parties served together. Top of the client roll-up and the usual basis for fee breakpoint aggregation.

Module: foundation · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Household`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `householdId` | string | The firm's identifier for the household, unique within the firm. |  |  |
| `householdName` | string | Display name of the household, such as the Smith Family. Not an identifier. |  | PII |
| `householdStatus` | string | Status of the relationship. Allowed values: code set household_status. | household_status |  |

## HouseholdMembership

Time-bounded membership of a party in a household. Membership confers neither legal ownership nor authority.

Module: foundation · Kind: relationship · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#HouseholdMembership`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `isPrimaryMember` | boolean | Whether this member is the household's primary contact for the membership period. At most one current primary per household is a starter rule, not a global constraint. |  |  |
| `memberRole` | string | Role of the party in this household for this membership period, from a governed list. Allowed values: code set member_role. A role in the household is not a role on any account and confers no authority. | member_role |  |
| `membershipHousehold` | Household | Household in which membership applies. |  |  |
| `membershipParty` | Party | Party participating in a household membership. |  |  |

## IdentityVerification

Customer identification (CIP) evidence: identity document checked, method, result and date. Does not store document images.

Module: regulatory · Kind: record · Classification: restricted · IRI: `https://finopspartners.io/ontology/wdm#IdentityVerification`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `idDocumentNumber` | string | Document number. Restricted personal data. |  | restricted-PII |
| `idDocumentType` | string | Type of ID document checked. Allowed values: code set id_document_type. | id_document_type |  |
| `idExpiryDate` | date | Document expiry date. |  | PII |
| `idIssuingJurisdiction` | Jurisdiction | Issuing jurisdiction of the ID document. |  |  |
| `proofOfAddressDocument` | ClientDocument | Proof-of-address document reviewed. |  |  |
| `verificationDate` | date | Date verification completed. |  |  |
| `verificationMethod` | string | How identity was verified. Allowed values: code set verification_method. | verification_method |  |
| `verificationOfParty` | Party | Party verified. |  |  |
| `verificationResult` | string | Outcome of verification. Allowed values: code set verification_result. | verification_result |  |

## Interaction

Recorded client or prospect interaction, including meeting context and evidence references.

Module: engagement · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Interaction`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `interactionAt` | dateTime | Date and time of the interaction. |  |  |
| `interactionScheduledAt` | dateTime | Scheduled start, for future or planned interactions. |  |  |
| `interactionStatus` | string | Status of the interaction. Allowed values: code set interaction_status. | interaction_status |  |
| `interactionType` | string | Interaction category. Allowed values: code set interaction_type. | interaction_type |  |
| `interactionWith` | Party | Party participating in an interaction; roles require additional qualification. |  |  |

## Invoice

A bill sent to a client for a billing group whose fees are not debited at the custodian.

Module: revenue · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Invoice`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `billToParty` | Party | Party billed, when not the household client (for example a trust or business). |  |  |
| `collectionStatus` | string | Collection status of the invoice as the billing system or ERP reports it. The model checks it against cash applied; it does not set it. | collection_status |  |
| `invoiceAmount` | decimal | Total amount billed on the invoice. |  |  |
| `invoiceDate` | date | Date the invoice was issued. |  |  |
| `invoiceDueDate` | date | Date payment is due; basis for aging. |  |  |
| `invoiceForGroup` | BillingGroup | Billing group the invoice is issued for. |  |  |
| `invoiceIncludes` | FeeCalculation | Fee calculations billed on the invoice. |  |  |
| `invoiceNumber` | string | Invoice number as the billing system or ERP issued it. |  |  |
| `invoiceServiceCharge` | ServiceCharge | Service charge included in an invoice. |  |  |
| `openAmount` | decimal | Amount still unpaid as reported by the billing system or ERP; not calculated by the canonical model. |  |  |

## JournalEntry

A balanced entry posted to the ledger for a period, generated from an accounting event or entered natively in the ERP.

Module: finance · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#JournalEntry`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `appliesRule` | PostingRule | Posting rule used to generate the entry. Empty for entries made natively in the ERP. |  |  |
| `entryId` | string | The ERP's identifier for the journal entry. |  |  |
| `entryPeriod` | AccountingPeriod | Accounting period the entry is posted to. |  |  |
| `entrySource` | string | Where the entry came from. Allowed values: code set journal_entry_source. | journal_entry_source |  |
| `entryState` | string | State of the entry in the ERP. Allowed values: code set journal_entry_state. Read from the ERP. | journal_entry_state |  |
| `generatedFrom` | AccountingEvent | Accounting event the entry was generated from. Empty for entries made natively in the ERP. |  |  |
| `journalType` | string | The ERP journal or book the entry belongs to, as the ERP names it. |  |  |
| `postingDate` | date | Date the entry is posted to the ledger. |  |  |
| `reversalDate` | date | Date on which the ERP reverses this entry, where the ERP holds one. Read from the ERP. |  |  |
| `reversesEntry` | JournalEntry | Earlier entry that this entry reverses, as linked in the ERP. |  |  |

## JournalLine

One debit or credit line. Carries entity, cost center and, where the rule allows, advisor, office and product line. Carries no client keys.

Module: finance · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#JournalLine`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `creditAmount` | decimal | Credit amount on the line, as a positive number. Zero or empty on debit lines. |  |  |
| `debitAmount` | decimal | Debit amount on the line, as a positive number. Zero or empty on credit lines. |  |  |
| `lineAccount` | GLAccount | GL account the line posts to. |  |  |
| `lineAdvisor` | Advisor | Advisor the line's revenue or expense is attributed to, where the posting rule carries attribution. |  |  |
| `lineCostCenter` | CostCenter | Cost center the line posts to. |  |  |
| `lineCurrency` | string | ISO 4217 transaction currency of the line as the ERP holds it. | currency |  |
| `lineEntity` | ReportingEntity | Reporting entity whose books the line posts to. |  |  |
| `lineMemo` | string | Free-text description on the line as the ERP holds it. |  |  |
| `lineOf` | JournalEntry | Journal entry the line belongs to. |  |  |
| `lineOffice` | Office | Office the line's revenue or expense is attributed to, where the posting rule carries attribution. |  |  |
| `lineProductLine` | ProductLine | Product line the line's revenue or expense is attributed to, where the posting rule carries attribution. |  |  |
| `lineProfitCenter` | ProfitCenter | Profit center the line is reported under. Filled by rule from the line's product line (ProductLine.inProfitCenter) unless the firm's posting overlay routes by office and product line. |  |  |
| `lineRegion` | Region | Region the line is reported under. Filled by rule from the line's office (Office.inRegion); never entered on its own. |  |  |

## Jurisdiction

Country or US state. Used for client domicile, account jurisdiction and entity registration.

Module: foundation · Kind: reference · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#Jurisdiction`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `jurisdictionCode` | string | ISO 3166 country or US state code. | jurisdiction |  |

## LedgerDimensionMap

Records which dimension or field of a reporting entity's ERP carries each attribution tag (entity, office, advisor, product line, cost center, client). Describes where the ERP keeps a tag; it assigns none.

Module: finance · Kind: reference · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#LedgerDimensionMap`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `dimensionMapForEntity` | ReportingEntity | Reporting entity whose ERP this dimension map describes. |  |  |
| `dimensionRole` | string | The attribution tag being located. Allowed values: code set dimension_role. | dimension_role |  |
| `erpDimensionName` | string | Name of the ERP dimension or field that carries the tag, as the ERP names it. |  |  |

## LifeEvent

Identified event affecting a party or household, including occurrence date, type and evidence; event type is not an event identifier.

Module: planning · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#LifeEvent`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `lifeEventAffects` | CanonicalRecord | Record affected by the event. |  |  |
| `lifeEventDate` | date | Date the event occurred, if known. |  |  |
| `lifeEventType` | string | Category of life event. Allowed values: code set life_event_type. | life_event_type |  |

## MoneyMovementInstruction

A standing instruction for moving money from an account (SLOA, ACH, wire or journal), with payee, limits and status.

Module: servicing · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#MoneyMovementInstruction`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `instructionAmountLimit` | decimal | Maximum amount per movement, if any. |  |  |
| `instructionDocument` | ClientDocument | Signed instruction form. |  |  |
| `instructionForAccount` | Account | Account the instruction moves money from. |  |  |
| `instructionFrequency` | string | How often money moves under the instruction. Allowed values: code set frequency. | frequency |  |
| `instructionPayeeName` | string | Name of the payee. |  | PII |
| `instructionSignedDate` | date | Date signed. |  |  |
| `instructionStatus` | string | Status of a standing authorization or instruction. Allowed values: code set authorization_status. | authorization_status |  |
| `instructionType` | string | Kind of instruction. Allowed values: code set instruction_type. | instruction_type |  |
| `payeeBankAccountLast4` | string | Last four digits of the payee account. |  | PII |

## ObservationPeriod

Interval for an observation or billing source extract; separate from a general-ledger accounting period.

Module: foundation · Kind: reference · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#ObservationPeriod`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `observationEnd` | date | Last date of the observation interval, inclusive. |  |  |
| `observationPeriodLabel` | string | Source observation period label such as 2025-Q3. |  |  |
| `observationStart` | date | Inclusive first date of the observation interval. |  |  |

## Office

A physical or virtual branch. Advisors belong to one office.

Module: organization · Kind: entity · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#Office`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `inRegion` | Region | Management region the office belongs to. |  |  |
| `officeCode` | string | The firm's code for the office. |  |  |

## Opportunity

Candidate growth or service opportunity with evidence and review status; does not imply suitability or authority to act.

Module: engagement · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Opportunity`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `opportunityFor` | CanonicalRecord | Subject of a candidate opportunity. |  |  |
| `opportunityType` | string | Candidate opportunity category; not authorization or suitability confirmation. | opportunity_type |  |

## Organization

A non-natural party other than a trust: corporation, partnership, foundation, charity or retirement plan.

Module: foundation · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Organization`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `formationDate` | date | Date of formation. |  |  |
| `formationJurisdiction` | Jurisdiction | Jurisdiction of formation. |  |  |
| `organizationEntityType` | string | Legal form of the organization. Allowed values: code set organization_entity_type. | organization_entity_type |  |
| `organizationLegalName` | string | Registered legal name. |  |  |

## Party

Any person, trust or organization the firm serves or deals with. Carries the Form ADV client type.

Module: foundation · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Party`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `advClientType` | string | Form ADV Item 5.D category. Allowed values: code set adv_client_type. | adv_client_type |  |
| `domiciledIn` | Jurisdiction | Client domicile. |  |  |
| `memberOfHousehold` | Household | Household the party currently belongs to. A derived view of the current HouseholdMembership, not a separate source of truth. |  |  |
| `partyId` | string | The firm's identifier for the party, unique within the firm. |  |  |
| `partyName` | string | Display name of the party. For a person, the full name; for a trust or organization, its legal name. Not an identifier. |  | PII |

## PartyRelationship

A typed, time-bounded relationship between two parties, such as spouse, trusted contact, attorney or accountant. It confers no account authority.

Module: foundation · Kind: relationship · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#PartyRelationship`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `partyRelationshipType` | string | Type of relationship. Allowed values: code set party_relationship_type. | party_relationship_type |  |
| `relationshipFromParty` | Party | Party who designates or holds the relationship. |  |  |
| `relationshipToParty` | Party | Related party, such as the trusted contact. |  |  |

## Person

A natural person.

Module: foundation · Kind: entity · Classification: restricted · IRI: `https://finopspartners.io/ontology/wdm#Person`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `birthDate` | date | Full verified date of birth. Restricted personal data; birthYear remains for partial sources. |  | restricted-PII |
| `birthDatePrecision` | string | Precision of birth information such as year or full-date. | birth_date_precision |  |
| `birthYear` | gYear | Known birth year only; do not manufacture month/day. |  | PII |
| `citizenshipCountry` | string | ISO 3166 country of citizenship. | country | PII |
| `employerName` | string | Current employer as reported. |  | PII |
| `legalFamilyName` | string | Legal family name as on government ID. |  | PII |
| `legalGivenName` | string | Legal given name as on government ID. |  | PII |
| `legalMiddleName` | string | Legal middle name(s). |  | PII |
| `nameSuffix` | string | Suffix such as Jr. or III. |  | PII |
| `occupation` | string | Occupation as reported. |  | PII |

## PersonProfile

Time-bounded client profile observation, including reported or modeled personal circumstances with field-level assertions.

Module: planning · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#PersonProfile`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `modeledAge` | integer | Modeled age; requires a modeled assertion and scenario. Not an observed date of birth. |  | PII |
| `modeledAgeBand` | string | Band derived from modeled age using an explicit boundary policy. |  |  |
| `profileOfPerson` | Person | Person described by the profile; household principal must be explicitly identified. |  |  |
| `reportedDependentCount` | integer | Source-reported dependent count; compare with qualified relationships without silently reconciling differences. |  |  |
| `reportedEmploymentStatus` | string | Source-reported employment status. | employment_status |  |
| `reportedMaritalStatus` | string | Source-reported marital status with effective time and provenance. | marital_status | PII |
| `reportedRetirementStatus` | string | Source-reported retirement status; not sufficient to infer exact age. | retirement_status |  |

## PlanReview

Recorded review occurrence for a specified planning subject and review type; absence of a record does not prove no review occurred.

Module: planning · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#PlanReview`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `reviewDate` | date | Date of the recorded review. |  |  |
| `reviewOf` | CanonicalRecord | Subject of the planning review. |  |  |
| `reviewType` | string | Planning review category such as estate or insurance. | review_type |  |

## Position

Holding of a security in an account as of a date. Source of billable value and RAUM.

Module: portfolio · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Position`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `asOfDate` | date | Date the holding is reported as of. |  |  |
| `inKindTransferEligible` | boolean | Whether the holding can transfer in kind. |  |  |
| `marketValue` | decimal | Market value of the holding as of the position date, in the account's base currency, as the custodian or PMS reports it. |  |  |
| `positionInAccount` | Account | Account that holds the position. |  |  |
| `positionInSecurity` | Security | Security held. |  |  |
| `quantity` | decimal | Number of shares or units held as of the date. |  |  |

## PostingRule

Turns an accounting event type into a balanced journal entry: debit account, credit account and which attribution dimensions carry through.

Module: finance · Kind: rule · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#PostingRule`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `carriesAttribution` | boolean | Whether lines carry advisor, office and product line. |  |  |
| `creditAccount` | GLAccount | GL account credited when the rule is applied. |  |  |
| `debitAccount` | GLAccount | GL account debited when the rule is applied. |  |  |
| `ruleEventType` | string | Accounting event type the rule applies to. Allowed values: code set accounting_event_type. | accounting_event_type |  |
| `ruleVersion` | string | Version of the posting rule, so entries can be traced to the rule in force when they were generated. |  |  |

## ProductLine

Top of the product roll-up and the driver of the booking entity. Core: wealth advisory, trust services, tax and CFO services. Each product line is owned by one reporting entity.

Module: organization · Kind: entity · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#ProductLine`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `inProfitCenter` | ProfitCenter | Default profit center for the product line's revenue. A firm that routes by office and product line records that routing in its posting overlay instead. |  |  |
| `modelStatus` | string | Whether the product line is core, an extension or a candidate in the model. | model_status |  |
| `ownedByEntity` | ReportingEntity | The legal entity that books revenue for the product line. |  |  |
| `productLineName` | string | Name of the product line, such as wealth advisory or trust services. |  |  |

## ProfitCenter

A management unit whose revenue and margin the firm reports, owned by one reporting entity. The firm sets its profit centers; codes come from the firm's ERP or management reporting.

Module: organization · Kind: entity · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#ProfitCenter`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `profitCenterCode` | string | Code of the profit center as the firm's ERP or management reporting holds it. |  |  |
| `profitCenterName` | string | Display name of the profit center. |  |  |
| `profitCenterOfEntity` | ReportingEntity | Reporting entity whose books the profit center belongs to. |  |  |

## Region

Management geography grouping offices. Independent of legal entity: one region can serve several entities and one entity can span many regions.

Module: organization · Kind: entity · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#Region`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `regionName` | string | Name of the management region. |  |  |

## Report

A management or regulatory output the model must support.

Module: governance · Kind: governance · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#Report`

## ReportingEntity

A firm legal entity that keeps books: the SEC-registered adviser for wealth fees, a trust company, a tax and CFO services entity, alternatives or insurance entities, and the holding company they roll up to. Corporate hierarchy only, never a client hierarchy.

Module: organization · Kind: entity · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#ReportingEntity`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `entityName` | string | Legal name of the reporting entity. |  |  |
| `entityRole` | string | Business role of the entity in the firm. Allowed values: code set entity_role. | entity_role |  |
| `parentEntity` | ReportingEntity | Parent entity in the corporate hierarchy. Empty for the holding company. |  |  |
| `registeredIn` | Jurisdiction | Jurisdiction where the entity is registered or organized. |  |  |
| `secFileNumber` | string | SEC file number of the entity's adviser registration (801-xxxxx). Empty for entities that are not SEC registrants. |  |  |

## Scenario

Explicit context for hypothetical or modeled facts; excluded from actuals unless specifically requested.

Module: foundation · Kind: provenance · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#Scenario`

## ScreeningResult

Result of a sanctions, PEP or adverse-media screening of a party, with provider and date.

Module: regulatory · Kind: record · Classification: restricted · IRI: `https://finopspartners.io/ontology/wdm#ScreeningResult`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `screenedParty` | Party | Party screened. |  |  |
| `screeningDate` | date | Date screened. |  |  |
| `screeningProvider` | string | Screening service or system used. |  |  |
| `screeningResult` | string | Outcome of the screening. Allowed values: code set screening_result. | screening_result |  |
| `screeningType` | string | Kind of screening. Allowed values: code set screening_type. | screening_type |  |

## Security

A financial instrument held in an account, identified by CUSIP, ISIN or FIGI.

Module: portfolio · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Security`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `cusip` | string | 9-character CUSIP identifier of the security. |  |  |
| `figi` | string | 12-character Financial Instrument Global Identifier of the security. |  |  |
| `inAssetClass` | AssetClass | Asset class the security rolls up to for reporting. |  |  |
| `isin` | string | 12-character ISIN of the security. |  |  |
| `securityName` | string | Name or description of the security as the PMS reports it. |  |  |

## ServiceAgreement

Agreement for a household service, including product line and fee mechanism; service fees need not attach to a custodial account.

Module: revenue · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#ServiceAgreement`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `agreedFeeSchedule` | FeeSchedule | Fee terms the client agreed to (mechanic, tiers, minimum), captured as structured fields on the CRM agreement at signing and held as a fee schedule record. The signed document is evidence. |  |  |
| `agreementDocument` | ClientDocument | Executed agreement document. |  |  |
| `agreementExecutedDate` | date | Date the agreement was fully executed. |  |  |
| `agreementFeeMechanic` | FeeMechanic | Governed mechanic for non-AUM service fees. |  |  |
| `agreementForHousehold` | Household | Household receiving the agreed service. |  |  |
| `agreementProductLine` | ProductLine | Product line of the service agreement. |  |  |
| `agreementStatus` | string | Status of the agreement. Allowed values: code set agreement_status. | agreement_status |  |
| `engagementType` | string | Kind of engagement. Allowed values: code set engagement_type. | engagement_type |  |
| `serviceAgreementId` | string | Identifier of a service agreement; source qualification still required. |  |  |
| `serviceFeeMechanism` | string | Fee mechanism label as the source reports it, kept as evidence only. Checks use the governed agreementFeeMechanic. |  |  |
| `terminationNoticeDays` | integer | Notice period for termination, in days. |  |  |

## ServiceCase

Client service request with status and subject; operational execution remains in partner platforms.

Module: engagement · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#ServiceCase`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `caseClosedDate` | date | Date the case was closed. |  |  |
| `caseFor` | CanonicalRecord | Subject of a service case. |  |  |
| `caseOpenedDate` | date | Date the case was opened. |  |  |
| `caseTargetDate` | date | Target completion date. |  |  |
| `serviceCaseStatus` | string | Status of the case. Allowed values: code set work_status. | work_status |  |
| `serviceCaseType` | string | Category of client service request. Allowed values: code set service_case_type. | service_case_type |  |

## ServiceCharge

A charge for an agreed service and observation period; distinct from a custodial account and from payment or revenue recognition.

Module: revenue · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#ServiceCharge`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `chargeCurrency` | string | Currency of the service charge. | currency |  |
| `chargeInBundle` | FeeBundle | Fee bundle containing this charge. |  |  |
| `chargeUnderAgreement` | ServiceAgreement | Agreement under which the service charge arises. |  |  |
| `serviceChargeAmount` | decimal | Amount charged for the service and period, in chargeCurrency. Separate from collected or recognized amounts. |  |  |
| `serviceChargePeriodEnd` | date | Inclusive end of the service period the charge covers. |  |  |
| `serviceChargePeriodStart` | date | Inclusive start of the service period the charge covers. |  |  |

## ServicePlan

Agreed service cadence for a household: review and reporting frequency and next review date.

Module: engagement · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#ServicePlan`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `nextReviewDate` | date | Next scheduled review. |  |  |
| `reportingFrequency` | string | How often the household receives performance reports. Allowed values: code set frequency. | frequency |  |
| `reviewFrequency` | string | How often the household's plan is reviewed. Allowed values: code set frequency. | frequency |  |
| `servicePlanForHousehold` | Household | Household served. A household has one service plan at a time, so household plus validFrom identifies the plan. |  |  |

## ServiceScopeItem

A service explicitly included in or excluded from a service agreement.

Module: revenue · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#ServiceScopeItem`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `bundleAllocationShare` | decimal | Share of a bundled fee allocated to this service as stated in the agreement, as a fraction from 0 to 1. |  |  |
| `scopeInclusion` | string | Whether the service is included in or excluded from the agreement. | scope_inclusion |  |
| `scopeItemOf` | ServiceAgreement | Agreement this scope item belongs to. |  |  |
| `scopeServiceName` | string | Name of the service, such as financial planning or tax preparation. |  |  |
| `standalonePrice` | decimal | Annual price of this service when sold on its own; used to split a bundled fee when the agreement states no allocation. |  |  |

## SourceIdentifier

Identifier qualified by source system, tenant and source object type, linked to one canonical record. Ambiguous matches require review.

Module: foundation · Kind: identifier · Classification: restricted · IRI: `https://finopspartners.io/ontology/wdm#SourceIdentifier`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `identifiesRecord` | CanonicalRecord | Canonical record associated with this qualified source identifier. |  |  |
| `sourceObjectType` | string | Source object type or export table qualifying the source identifier. |  |  |
| `sourceSystemId` | string | Identifier of the application or feed the identifier came from. |  |  |
| `sourceTenantId` | string | Source tenant or firm boundary qualifying the source identifier. |  |  |
| `sourceValue` | string | Original identifier represented as a string without losing leading zeros. |  |  |

## SourceRecord

Evidence of a source observation or extraction, including source locator and recorded time; content access is governed externally.

Module: foundation · Kind: provenance · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#SourceRecord`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `sourceLocator` | string | Source record locator or evidence reference; do not embed credentials. |  |  |

## StaffMember

A person employed or contracted by the firm, whether or not they advise clients: advisors, operations, compliance and service staff.

Module: foundation · Kind: entity · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#StaffMember`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `staffRole` | string | Role of the staff member at the firm. Allowed values: code set staff_role. | staff_role |  |

## Strategy

The investment strategy or model an account follows. Links accounts to a product line.

Module: portfolio · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Strategy`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `inProductLine` | ProductLine | Product line the strategy belongs to. |  |  |
| `strategyCode` | string | The PMS code for the strategy or model. |  |  |
| `strategyName` | string | Name of the strategy or model. |  |  |

## SuitabilityDetermination

Documented determination that an account strategy fits the client profile, with basis, result, approver and date.

Module: regulatory · Kind: record · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#SuitabilityDetermination`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `suitabilityApprovedBy` | StaffMember | Advisor or supervisor who approved the determination. |  |  |
| `suitabilityApprovedStrategy` | Strategy | Strategy determined suitable. |  |  |
| `suitabilityBasedOn` | Assessment | Risk or profile assessment relied on. |  |  |
| `suitabilityDeterminationDate` | date | Date of determination. |  |  |
| `suitabilityForAccount` | Account | Account assessed. |  |  |
| `suitabilityIps` | ClientDocument | Executed investment policy statement. |  |  |
| `suitabilityResult` | string | Outcome of the determination. Allowed values: code set suitability_result. | suitability_result |  |

## TargetAllocation

Target weight for an asset class within a strategy, model portfolio or account, with optional tolerance bands.

Module: portfolio · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#TargetAllocation`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `allocationAssetClass` | AssetClass | Asset class targeted. |  |  |
| `maxWeight` | decimal | Highest allowed weight of the asset class before rebalancing, as a fraction from 0 to 1. |  |  |
| `minWeight` | decimal | Lowest allowed weight of the asset class before rebalancing, as a fraction from 0 to 1. |  |  |
| `targetAllocationOf` | CanonicalRecord | Strategy (model portfolio) or account the target applies to. |  |  |
| `targetWeight` | decimal | Target weight of the asset class, as a fraction from 0 to 1. |  |  |

## TaxIdentifier

A government tax identifier of a party (SSN, ITIN, EIN or foreign TIN). The full value is restricted personal data; the last four digits support matching.

Module: foundation · Kind: record · Classification: restricted · IRI: `https://finopspartners.io/ontology/wdm#TaxIdentifier`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `taxIdentifierIssuingCountry` | string | ISO 3166 issuing country. | country |  |
| `taxIdentifierLast4` | string | Last four digits of the identifier, for matching and display. |  | PII |
| `taxIdentifierOf` | Party | Party identified. |  |  |
| `taxIdentifierType` | string | Kind of tax identifier. Allowed values: code set tax_identifier_type. | tax_identifier_type |  |
| `taxIdentifierValue` | string | Full identifier. Restricted personal data. |  | restricted-PII |

## TaxLot

A tax lot of a position with acquisition date, quantity and cost basis, used for tax-aware transition and gain analysis.

Module: portfolio · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#TaxLot`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `lotAcquisitionDate` | date | Acquisition date of the lot. |  |  |
| `lotCostBasis` | decimal | Cost basis of the lot. |  |  |
| `lotHoldingPeriod` | string | Holding period of the lot for tax purposes. Allowed values: code set holding_period. | holding_period |  |
| `lotOfPosition` | Position | Position the lot belongs to. |  |  |
| `lotQuantity` | decimal | Quantity in the lot. |  |  |
| `lotUnrealizedGainLoss` | decimal | Unrealized gain or loss on the lot as of the position date, as the custodian or PMS reports it. The model may recompute it (lot market value minus cost basis) as a check. |  |  |

## Transaction

A movement in an account: contribution, withdrawal, trade, income or fee debit. Source of flows and of custodian fee debits.

Module: portfolio · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Transaction`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `tradeDate` | date | Date the transaction was executed or, for non-trade movements, the date it was effective in the account. |  |  |
| `transactionAmount` | decimal | Net amount of the transaction in the account's base currency. Sign convention: positive for money into the account, negative for money out. |  |  |
| `transactionId` | string | The custodian's or PMS's identifier for the transaction. |  |  |
| `transactionInSecurity` | Security | Security traded or paying income. Empty for cash-only movements. |  |  |
| `transactionOnAccount` | Account | Account the transaction occurred in. |  |  |
| `transactionType` | string | Kind of movement. Allowed values: code set transaction_type. | transaction_type |  |

## Trust

A trust or estate acting as a client or account owner.

Module: foundation · Kind: entity · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Trust`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `trustEstablishedDate` | date | Date the trust was established. |  |  |
| `trustGoverningJurisdiction` | Jurisdiction | Governing law of the trust. |  |  |
| `trustName` | string | Legal name of the trust. |  | PII |
| `trustType` | string | Kind of trust. Allowed values: code set trust_type. | trust_type |  |

## TruthContract

A testable check that data agrees across layers.

Module: governance · Kind: governance · Classification: internal · IRI: `https://finopspartners.io/ontology/wdm#TruthContract`

## Valuation

Dated monetary measure of a record with currency, methodology, scope and measure type. AUM, RAUM, net worth and market value are not interchangeable.

Module: portfolio · Kind: record · Classification: confidential · IRI: `https://finopspartners.io/ontology/wdm#Valuation`

| Attribute | Type | Definition | Code set | Sensitivity |
|---|---|---|---|---|
| `valuationAmount` | decimal | Monetary value measured, in whole currency units of valuationCurrency. |  |  |
| `valuationCurrency` | string | ISO 4217 currency supplied or confirmed by source; never infer from a dollar symbol alone. | currency |  |
| `valuationDate` | date | As-of date of the valuation. |  |  |
| `valuationMethod` | string | Inclusion policy and aggregation rule behind the value, with its version, such as the firm AUM policy v3. Free text. The measure itself is in valuationType. |  |  |
| `valuationOf` | CanonicalRecord | Record whose value is measured; scope must match valuation type. |  |  |
| `valuationType` | string | Governed measure type such as account_aum, household_aum, net_worth or taxable_estate_estimate. | valuation_type |  |

