# Logical canonical model

This view lists every class with the attributes and relationships declared directly on it. Properties are generated from the ontology; inherited CanonicalRecord fields provide identity, provenance, time and classification. Cardinalities are not globally assumed. Constraints are defined only where stated in the SHACL profiles.

The element kind states what each class represents: entity, relationship, record, reference, identifier, provenance, rule, governance or abstract. for definitions and record time anchors.

| Domain | Entity | Kind | Direct attributes and relationships |
|---|---|---|---|
| compensation | AdvisorCompensation | record (dated by compPeriod>AccountingPeriod.periodEnd) | compForAdvisor, compPeriod, compUnderPlan, creditedRevenue, payoutAmount |
| compensation | CompensationPlan | entity | payoutRate, planName |
| engagement | AdvisorAction | record (dated by actionRecordedAt) | actionAffects, actionByAdvisor, actionForEvent, actionRecordedAt, actionType |
| engagement | CaseMilestone | record (dated by milestoneDueDate) | milestoneAssignedTo, milestoneCode, milestoneCompletedDate, milestoneDueDate, milestoneOfCase, milestoneStatus |
| engagement | DigitalAccessEnrollment | record (dated by enrollmentDate) | digitalPlatform, enrollmentDate, enrollmentForParty, enrollmentStatus, mfaEnabled |
| engagement | Interaction | record (dated by interactionAt) | interactionAt, interactionScheduledAt, interactionStatus, interactionType, interactionWith |
| engagement | Opportunity | record (dated by recordedAt) | opportunityFor, opportunityType |
| engagement | ServiceCase | record (dated by recordedAt) | caseClosedDate, caseFor, caseOpenedDate, caseTargetDate, serviceCaseStatus, serviceCaseType |
| engagement | ServicePlan | entity | nextReviewDate, reportingFrequency, reviewFrequency, servicePlanForHousehold |
| evidence | ClientDocument | entity | documentDate, documentExecutedDate, documentForHousehold, documentForParty, documentId, documentReceivedDate, documentStatus, documentType, retainUntil |
| evidence | DocumentAssessment | record (dated by documentAssessmentDate) | assessedDocument, assessedDocumentType, documentAssessmentDate, documentAssessmentOf, documentAvailability |
| finance | AccountBalance | record (dated by balancePeriod>AccountingPeriod.periodEnd) | balanceAccount, balanceEntity, balancePeriod, endingBalance, periodCredits, periodDebits |
| finance | AccountMapping | relationship | mappingBasis, mappingStatus, mapsFromAccount, mapsToAccount, mapsToStatementLine |
| finance | AccountingPeriod | reference | periodEnd, periodName, periodStart, periodStatus |
| finance | BudgetLine | record (dated by budgetPeriod>AccountingPeriod.periodEnd) | budgetAccount, budgetAmount, budgetCostCenter, budgetEntity, budgetPeriod, budgetVersion |
| finance | ChartOfAccounts | reference | chartName, chartOfEntity |
| finance | FinancialStatementLine | reference | lineCategory, lineCode, sortOrder, statementType |
| finance | GLAccount | entity | accountCode, accountName, glAccountType, inChart, normalBalance, parentAccount, presentedOn |
| finance | JournalEntry | record (dated by postingDate) | appliesRule, entryId, entryPeriod, entrySource, entryState, generatedFrom, journalType, postingDate, reversalDate, reversesEntry |
| finance | JournalLine | record (dated by lineOf>JournalEntry.postingDate) | creditAmount, debitAmount, lineAccount, lineAdvisor, lineCostCenter, lineCurrency, lineEntity, lineMemo, lineOf, lineOffice, lineProductLine, lineProfitCenter, lineRegion |
| finance | LedgerDimensionMap | reference | dimensionMapForEntity, dimensionRole, erpDimensionName |
| finance | PostingRule | rule | carriesAttribution, creditAccount, debitAccount, ruleEventType, ruleVersion |
| foundation | Account | entity | accountDisplayName, accountId, accountJurisdiction, accountStatus, accountTitle, advisedByEntity, baseCurrency, cashSweepOption, closeDate, followsStrategy, heldAtCustodian, inBillingGroup, isDiscretionary, isRAUMEligible, managementStatus, openDate, registrationType, taxStatus |
| foundation | AccountRole | relationship | beneficiaryDesignationLevel, beneficiaryShare, roleOnAccount, rolePlayedBy, roleType |
| foundation | Address | record (dated by validFrom) | addressCity, addressCountry, addressLine1, addressLine2, addressOf, addressPurpose, addressRegion, postalCode |
| foundation | Advisor | entity | advisorId, advisorStatus, basedInOffice, crdNumber, employedBy, paidUnderPlan |
| foundation | Assertion | provenance | assertedDatatype, assertedProperty, assertedValue, assertionMethod, assertionSubject, knowledgeStatus |
| foundation | CanonicalRecord | abstract | amountCurrency, canonicalId, dataClassification, hasSourceEvidence, inScenario, observedInPeriod, recordStatus, recordedAt, validFrom, validTo |
| foundation | ContactPoint | record (dated by validFrom) | contactPointOf, contactPointType, contactPointValue, isPrimaryContactPoint |
| foundation | Custodian | entity | custodianCode |
| foundation | Household | entity | householdId, householdName, householdStatus |
| foundation | HouseholdMembership | relationship | isPrimaryMember, memberRole, membershipHousehold, membershipParty |
| foundation | Jurisdiction | reference | jurisdictionCode |
| foundation | ObservationPeriod | reference | observationEnd, observationPeriodLabel, observationStart |
| foundation | Organization | entity | formationDate, formationJurisdiction, organizationEntityType, organizationLegalName |
| foundation | Party | entity | advClientType, domiciledIn, memberOfHousehold, partyId, partyName |
| foundation | PartyRelationship | relationship | partyRelationshipType, relationshipFromParty, relationshipToParty |
| foundation | Person | entity | birthDate, birthDatePrecision, birthYear, citizenshipCountry, employerName, legalFamilyName, legalGivenName, legalMiddleName, nameSuffix, occupation |
| foundation | Scenario | provenance |  |
| foundation | SourceIdentifier | identifier | identifiesRecord, sourceObjectType, sourceSystemId, sourceTenantId, sourceValue |
| foundation | SourceRecord | provenance | sourceLocator |
| foundation | StaffMember | entity | staffRole |
| foundation | TaxIdentifier | record (dated by validFrom) | taxIdentifierIssuingCountry, taxIdentifierLast4, taxIdentifierOf, taxIdentifierType, taxIdentifierValue |
| foundation | Trust | entity | trustEstablishedDate, trustGoverningJurisdiction, trustName, trustType |
| governance | Report | governance |  |
| governance | TruthContract | governance |  |
| organization | CostCenter | entity | costCenterCode, costCenterOfEntity, costCenterOffice |
| organization | Office | entity | inRegion, officeCode |
| organization | ProductLine | entity | inProfitCenter, modelStatus, ownedByEntity, productLineName |
| organization | ProfitCenter | entity | profitCenterCode, profitCenterName, profitCenterOfEntity |
| organization | Region | entity | regionName |
| organization | ReportingEntity | entity | entityName, entityRole, parentEntity, registeredIn, secFileNumber |
| planning | Assessment | record (dated by assessmentDate) | assessmentDate, assessmentInstrument, assessmentInstrumentVersion, assessmentMethod, assessmentOf, assessmentResult, assessmentType |
| planning | DependentRelationship | relationship | dependentOfPerson, dependentPerson |
| planning | FinancialGoal | entity | goalDescription, goalFor, goalId, goalPriority, goalTargetAmount, goalTargetDate, goalType |
| planning | LifeEvent | record (dated by lifeEventDate) | lifeEventAffects, lifeEventDate, lifeEventType |
| planning | PersonProfile | record (dated by validFrom) | modeledAge, modeledAgeBand, profileOfPerson, reportedDependentCount, reportedEmploymentStatus, reportedMaritalStatus, reportedRetirementStatus |
| planning | PlanReview | record (dated by reviewDate) | reviewDate, reviewOf, reviewType |
| portfolio | AssetClass | reference | assetClassName |
| portfolio | HoldingClassification | record (dated by recordedAt) | classificationOf, classificationValue |
| portfolio | Position | record (dated by asOfDate) | asOfDate, inKindTransferEligible, marketValue, positionInAccount, positionInSecurity, quantity |
| portfolio | Security | entity | cusip, figi, inAssetClass, isin, securityName |
| portfolio | Strategy | entity | inProductLine, strategyCode, strategyName |
| portfolio | TargetAllocation | record (dated by validFrom) | allocationAssetClass, maxWeight, minWeight, targetAllocationOf, targetWeight |
| portfolio | TaxLot | record (dated by lotAcquisitionDate) | lotAcquisitionDate, lotCostBasis, lotHoldingPeriod, lotOfPosition, lotQuantity, lotUnrealizedGainLoss |
| portfolio | Transaction | record (dated by tradeDate) | tradeDate, transactionAmount, transactionId, transactionInSecurity, transactionOnAccount, transactionType |
| portfolio | Valuation | record (dated by valuationDate) | valuationAmount, valuationCurrency, valuationDate, valuationMethod, valuationOf, valuationType |
| regulatory | DisclosureDelivery | record (dated by disclosureDeliveryDate) | disclosureAcknowledgedDate, disclosureDeliveredTo, disclosureDeliveryDate, disclosureDeliveryMethod, disclosureDocument, disclosureType, disclosureVersion |
| regulatory | IdentityVerification | record (dated by verificationDate) | idDocumentNumber, idDocumentType, idExpiryDate, idIssuingJurisdiction, proofOfAddressDocument, verificationDate, verificationMethod, verificationOfParty, verificationResult |
| regulatory | ScreeningResult | record (dated by screeningDate) | screenedParty, screeningDate, screeningProvider, screeningResult, screeningType |
| regulatory | SuitabilityDetermination | record (dated by suitabilityDeterminationDate) | suitabilityApprovedBy, suitabilityApprovedStrategy, suitabilityBasedOn, suitabilityDeterminationDate, suitabilityForAccount, suitabilityIps, suitabilityResult |
| relationships | AdvisorAssignment | relationship | accessScope, accountException, assignedAdvisor, assignedHousehold, assignmentProductLine, assignmentRole, effectiveFrom, effectiveTo, splitShare |
| revenue | AccountingEvent | record (dated by eventDate) | eventAmount, eventDate, eventEntity, eventFromCash, eventFromCharge, eventFromComp, eventFromFee, eventPeriod, eventType, routingRuleVersion |
| revenue | BillingAuthorization | record (dated by billingAuthorizationDate) | billingAuthorizationDate, billingAuthorizationFor, billingAuthorizationSignedBy, billingAuthorizationStatus, billingAuthorizationType |
| revenue | BillingGroup | entity | billingGroupId, groupOfHousehold, paymentMethod, usesFeeSchedule |
| revenue | CashApplication | relationship | appliedAmount, appliedToFee, appliedToInvoice, appliesReceipt, matchStatus |
| revenue | CashReceipt | record (dated by receiptDate) | paymentSubmittedDate, receiptAmount, receiptDate, receiptMethod, receivedFromParty, settledByTransaction |
| revenue | FeeBundle | entity | convergedFeeStatus, feeBundleId |
| revenue | FeeCalculation | record (dated by billingPeriodEnd) | adjustmentAmount, adjustmentApprovalDate, adjustmentApprovedBy, billableValue, billingPeriodEnd, billingPeriodStart, calcStatus, calculatedForAccount, calculatedForGroup, calculatedUsingSchedule, feeAmount |
| revenue | FeeMechanic | reference | feeMechanicCode, isAssetBased |
| revenue | FeeSchedule | entity | billingFrequency, billingTiming, feeMechanic, feeMethod, fixedFeeAmount, forProductLine, minimumFee, scheduleId, valuationBasis |
| revenue | FeeScheduleAssignment | relationship | assignedFeeSchedule, assignmentEffectiveFrom, assignmentEffectiveTo, assignmentReason, scheduleAssignedTo |
| revenue | FeeTier | entity | lowerBound, rateBps, tierLabel, tierOf, upperBound |
| revenue | Invoice | record (dated by invoiceDate) | billToParty, collectionStatus, invoiceAmount, invoiceDate, invoiceDueDate, invoiceForGroup, invoiceIncludes, invoiceNumber, invoiceServiceCharge, openAmount |
| revenue | ServiceAgreement | entity | agreedFeeSchedule, agreementDocument, agreementExecutedDate, agreementFeeMechanic, agreementForHousehold, agreementProductLine, agreementStatus, engagementType, serviceAgreementId, serviceFeeMechanism, terminationNoticeDays |
| revenue | ServiceCharge | record (dated by observedInPeriod>ObservationPeriod.observationEnd) | chargeCurrency, chargeInBundle, chargeUnderAgreement, serviceChargeAmount, serviceChargePeriodEnd, serviceChargePeriodStart |
| revenue | ServiceScopeItem | entity | bundleAllocationShare, scopeInclusion, scopeItemOf, scopeServiceName, standalonePrice |
| servicing | AccountApplication | record (dated by applicationSubmittedDate) | applicationForAccount, applicationStatus, applicationSubmittedDate, applicationSubmittedTo, custodianDecisionDate, nigoReason |
| servicing | AssetTransfer | record (dated by transferSubmittedDate) | cedingCustodian, cedingInstitutionName, contraAccountLast4, transferCompletedDate, transferForm, transferIntoAccount, transferMethod, transferRejectReason, transferStatus, transferSubmittedDate |
| servicing | MoneyMovementInstruction | record (dated by instructionSignedDate) | instructionAmountLimit, instructionDocument, instructionForAccount, instructionFrequency, instructionPayeeName, instructionSignedDate, instructionStatus, instructionType, payeeBankAccountLast4 |
