# PB-03 Client Onboarding and Records: playbook data checklist

Union of M-10, M-11, M-17, M-18, M-19, M-20, M-21, M-22 (1.0.0). Each attribute or relationship appears once with its strongest obligation and every step that needs it.

373 attributes and relationships across 56 classes: 177 required, 6 key, 55 conditional, 23 contextual, 112 deployment.

Obligations: **required**, the motion cannot run without it; **key**, the identifier of a record the motion uses; **conditional**, required only when the stated condition applies; **contextual**, improves the result; **deployment**, identifiers and source tracking established during implementation.

| Class | Attribute or relationship | Kind | Obligation | Condition | Steps | Table.column | Systems of record (field lineage) | Sensitivity |
|---|---|---|---|---|---|---|---|---|
| CaseMilestone | milestoneCode | attribute | required |  | 17.3, 22.2 | case_milestone.milestone_code | CRM |  |
| CaseMilestone | milestoneDueDate | attribute | required |  | 17.3, 22.2 | case_milestone.milestone_due_date | CRM |  |
| CaseMilestone | milestoneOfCase → ServiceCase | relationship | required |  | 17.3 | case_milestone.milestone_of_case_id | CRM |  |
| CaseMilestone | milestoneStatus | attribute | required |  | 17.3, 22.2 | case_milestone.milestone_status | CRM |  |
| CaseMilestone | milestoneCompletedDate | attribute | conditional | milestoneStatus is complete | 17.3 | case_milestone.milestone_completed_date | CRM |  |
| CaseMilestone | milestoneAssignedTo → StaffMember | relationship | contextual |  | 17.3 | case_milestone.milestone_assigned_to_id | CRM |  |
| CaseMilestone | canonicalId | attribute | deployment |  |  | case_milestone.id | Client environment |  |
| CaseMilestone | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| DigitalAccessEnrollment | digitalPlatform | attribute | required |  | 22.1 | digital_access_enrollment.digital_platform | CRM |  |
| DigitalAccessEnrollment | enrollmentForParty → Party | relationship | required |  | 22.1 | digital_access_enrollment.enrollment_for_party_id | CRM |  |
| DigitalAccessEnrollment | enrollmentStatus | attribute | required |  | 22.1 | digital_access_enrollment.enrollment_status | CRM |  |
| DigitalAccessEnrollment | mfaEnabled | attribute | required |  | 22.1 | digital_access_enrollment.mfa_enabled | CRM |  |
| DigitalAccessEnrollment | enrollmentDate | attribute | conditional | enrollmentStatus is enrolled or active | 22.1 | digital_access_enrollment.enrollment_date | CRM |  |
| DigitalAccessEnrollment | canonicalId | attribute | deployment |  |  | digital_access_enrollment.id | Client environment |  |
| DigitalAccessEnrollment | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Interaction | interactionScheduledAt | attribute | required |  | 22.2 | interaction.interaction_scheduled_at | CRM |  |
| Interaction | interactionStatus | attribute | required |  | 17.3, 22.2 | interaction.interaction_status | CRM |  |
| Interaction | interactionType | attribute | required |  | 17.3, 22.2 | interaction.interaction_type | CRM |  |
| Interaction | interactionWith → Party | relationship | required |  | 17.3, 22.2 | interaction.interaction_with_id | CRM |  |
| Interaction | interactionAt | attribute | conditional | interactionStatus is completed | 17.3 | interaction.interaction_at | CRM, Meeting intelligence |  |
| Interaction | canonicalId | attribute | deployment |  |  | interaction.id | Client environment |  |
| Interaction | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| ServiceCase | caseFor → CanonicalRecord | relationship | required |  | 17.3, 11.2 | service_case.case_for_id | CRM |  |
| ServiceCase | caseOpenedDate | attribute | required |  | 17.3 | service_case.case_opened_date | CRM |  |
| ServiceCase | serviceCaseStatus | attribute | required |  | 17.3, 22.2, 11.2 | service_case.service_case_status | CRM |  |
| ServiceCase | serviceCaseType | attribute | required |  | 17.3, 11.2 | service_case.service_case_type | CRM |  |
| ServiceCase | caseClosedDate | attribute | conditional | serviceCaseStatus is closed | 22.2 | service_case.case_closed_date | CRM |  |
| ServiceCase | caseTargetDate | attribute | contextual |  | 17.3 | service_case.case_target_date | CRM |  |
| ServiceCase | canonicalId | attribute | deployment |  |  | service_case.id | Client environment |  |
| ServiceCase | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| ServicePlan | nextReviewDate | attribute | required |  | 22.2 | service_plan.next_review_date | CRM |  |
| ServicePlan | reportingFrequency | attribute | required |  | 22.2 | service_plan.reporting_frequency | CRM |  |
| ServicePlan | reviewFrequency | attribute | required |  | 22.2 | service_plan.review_frequency | CRM |  |
| ServicePlan | servicePlanForHousehold → Household | relationship | required |  | 22.2 | service_plan.service_plan_for_household_id | CRM |  |
| ServicePlan | canonicalId | attribute | deployment |  |  | service_plan.id | Client environment |  |
| ServicePlan | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| ClientDocument | documentDate | attribute | required |  | 18.2, 11.3 | client_document.document_date | Document management |  |
| ClientDocument | documentExecutedDate | attribute | required |  | 17.1, 19.2 | client_document.document_executed_date | Document management |  |
| ClientDocument | documentForHousehold → Household | relationship | required |  | 17.1, 18.2 | client_document.document_for_household_id | Document management |  |
| ClientDocument | documentStatus | attribute | required |  | 17.1, 18.2, 19.2 | client_document.document_status | Document management |  |
| ClientDocument | documentType | attribute | required |  | 17.1, 18.2, 19.2, 20.1, 20.2, 21.1, 11.3 | client_document.document_type | Document management |  |
| ClientDocument | retainUntil | attribute | required |  | 18.2, 11.3 | client_document.retain_until | Data layer (derived) |  |
| ClientDocument | documentReceivedDate | attribute | conditional | documentStatus is received or executed | 18.2 | client_document.document_received_date | Document management |  |
| ClientDocument | documentForParty → Party | relationship | contextual |  | 18.2 | client_document.document_for_party_id | Document management |  |
| ClientDocument | canonicalId | attribute | deployment |  |  | client_document.id | Client environment |  |
| ClientDocument | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| DocumentAssessment | assessedDocument → ClientDocument | relationship | required |  | 11.1 | document_assessment.assessed_document_id | Data layer (derived) |  |
| DocumentAssessment | assessedDocumentType | attribute | required |  | 18.2, 11.1 | document_assessment.assessed_document_type | Firm policy |  |
| DocumentAssessment | documentAssessmentDate | attribute | required |  | 18.2, 11.1 | document_assessment.document_assessment_date | Document management |  |
| DocumentAssessment | documentAvailability | attribute | required |  | 18.2, 11.1 | document_assessment.document_availability | Document management |  |
| DocumentAssessment | canonicalId | attribute | deployment |  |  | document_assessment.id | Client environment |  |
| DocumentAssessment | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Account | accountId | attribute | required |  | 18.2, 20.1 | account.account_id_value | Data layer (derived) | restricted-PII |
| Account | accountStatus | attribute | required |  | 20.1 | account.account_status | Custodian |  |
| Account | accountTitle | attribute | required |  | 20.1 | account.account_title | PMS / billing engine | PII |
| Account | advisedByEntity → ReportingEntity | relationship | required |  | 20.1 | account.advised_by_entity_id | Firm policy |  |
| Account | baseCurrency | attribute | required |  | 20.1 | account.base_currency | Custodian |  |
| Account | cashSweepOption | attribute | required |  | 21.3 | account.cash_sweep_option | PMS / billing engine |  |
| Account | followsStrategy → Strategy | relationship | required |  | 20.1, 21.3 | account.follows_strategy_id | PMS / billing engine |  |
| Account | heldAtCustodian → Custodian | relationship | required |  | 18.2, 20.1 | account.held_at_custodian_id | Custodian |  |
| Account | inBillingGroup → BillingGroup | relationship | required |  | 20.1, 10.2 | account.in_billing_group_id | PMS / billing engine |  |
| Account | isDiscretionary | attribute | required |  | 19.2, 20.1 | account.is_discretionary | PMS / billing engine |  |
| Account | managementStatus | attribute | required |  | 18.2, 20.1 | account.management_status | PMS / billing engine |  |
| Account | registrationType | attribute | required |  | 18.2, 20.1, 11.1 | account.registration_type | Custodian |  |
| Account | taxStatus | attribute | required |  | 20.1, 21.2 | account.tax_status | Custodian |  |
| Account | openDate | attribute | conditional | accountStatus is open | 20.1 | account.open_date | Custodian |  |
| Account | isRAUMEligible | attribute | contextual |  | 20.1 | account.is_r_a_u_m_eligible | PMS / billing engine |  |
| Account | canonicalId | attribute | deployment |  |  | account.id | Client environment |  |
| Account | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| AccountRole | roleOnAccount → Account | relationship | required |  | 20.1, 10.2 | account_role.role_on_account_id | Custodian |  |
| AccountRole | rolePlayedBy → Party | relationship | required |  | 20.1, 10.2 | account_role.role_played_by_id | Custodian |  |
| AccountRole | roleType | attribute | required |  | 20.1, 10.2 | account_role.role_type | Custodian |  |
| AccountRole | beneficiaryDesignationLevel | attribute | conditional | roleType is beneficiary | 20.1 | account_role.beneficiary_designation_level | Custodian |  |
| AccountRole | beneficiaryShare | attribute | conditional | roleType is beneficiary | 20.1 | account_role.beneficiary_share | Custodian |  |
| AccountRole | canonicalId | attribute | deployment |  |  | account_role.id | Client environment |  |
| AccountRole | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Address | addressCity | attribute | required |  | 18.1 | address.address_city | CRM |  |
| Address | addressCountry | attribute | required |  | 18.1 | address.address_country | CRM |  |
| Address | addressLine1 | attribute | required |  | 18.1, 19.1 | address.address_line1 | CRM | PII |
| Address | addressOf → CanonicalRecord | relationship | required |  | 18.1 | address.address_of_id | CRM |  |
| Address | addressPurpose | attribute | required |  | 18.1 | address.address_purpose | CRM |  |
| Address | addressRegion | attribute | required |  | 18.1 | address.address_region | CRM |  |
| Address | postalCode | attribute | required |  | 18.1, 10.1 | address.postal_code | CRM | PII |
| Address | addressLine2 | attribute | contextual |  | 18.1 | address.address_line2 | CRM | PII |
| Address | canonicalId | attribute | deployment |  |  | address.id | Client environment |  |
| Address | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Advisor | advisorId | attribute | key |  |  | advisor.advisor_id_value | CRM |  |
| Advisor | canonicalId | attribute | deployment |  |  | advisor.id | Client environment |  |
| Advisor | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Assertion | knowledgeStatus | attribute | required |  | 20.2, 10.3 | assertion.knowledge_status | Pipeline |  |
| Assertion | assertedProperty | attribute | contextual |  | 20.2 | assertion.asserted_property | Pipeline |  |
| Assertion | assertionSubject → CanonicalRecord | relationship | contextual |  | 20.2 | assertion.assertion_subject_id | Data layer (derived) |  |
| Assertion | canonicalId | attribute | deployment |  |  | assertion.id | Client environment |  |
| Assertion | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| ContactPoint | contactPointOf → Party | relationship | required |  | 17.3, 18.1 | contact_point.contact_point_of_id | CRM |  |
| ContactPoint | contactPointType | attribute | required |  | 17.3, 18.1 | contact_point.contact_point_type | CRM |  |
| ContactPoint | contactPointValue | attribute | required |  | 17.3, 18.1 | contact_point.contact_point_value | CRM | PII |
| ContactPoint | isPrimaryContactPoint | attribute | contextual |  | 17.3 | contact_point.is_primary_contact_point | CRM |  |
| ContactPoint | canonicalId | attribute | deployment |  |  | contact_point.id | Client environment |  |
| ContactPoint | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Custodian | partyId | attribute | key |  |  | party.party_id_value | Public reference |  |
| Custodian | canonicalId | attribute | deployment |  |  | custodian.id | Client environment |  |
| Custodian | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Household | householdId | attribute | required |  | 17.1, 10.2 | household.household_id_value | CRM |  |
| Household | householdStatus | attribute | required |  | 17.1 | household.household_status | CRM |  |
| Household | canonicalId | attribute | deployment |  |  | household.id | Client environment |  |
| Household | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| HouseholdMembership | isPrimaryMember | attribute | required |  | 10.2 | household_membership.is_primary_member | CRM |  |
| HouseholdMembership | memberRole | attribute | required |  | 10.2 | household_membership.member_role | CRM |  |
| HouseholdMembership | membershipHousehold → Household | relationship | required |  | 18.1, 10.2 | household_membership.membership_household_id | CRM |  |
| HouseholdMembership | membershipParty → Party | relationship | required |  | 18.1, 10.2 | household_membership.membership_party_id | CRM |  |
| HouseholdMembership | recordedAt | attribute | required |  | 10.3 | record.recorded_at | Pipeline |  |
| HouseholdMembership | validFrom | attribute | required |  | 10.2 | record.valid_from | CRM, Pipeline |  |
| HouseholdMembership | validTo | attribute | conditional | the membership has ended | 10.2 | record.valid_to | CRM, Pipeline |  |
| HouseholdMembership | canonicalId | attribute | deployment |  |  | household_membership.id | Client environment |  |
| HouseholdMembership | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Jurisdiction | canonicalId | attribute | deployment |  |  | jurisdiction.id | Client environment |  |
| Jurisdiction | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Organization | partyId | attribute | key |  |  | party.party_id_value | CRM |  |
| Organization | formationDate | attribute | conditional | registrationType is entity | 20.2 | organization.formation_date | CRM |  |
| Organization | formationJurisdiction → Jurisdiction | relationship | conditional | registrationType is entity | 20.2 | organization.formation_jurisdiction_id | CRM |  |
| Organization | organizationEntityType | attribute | conditional | registrationType is entity | 20.2 | organization.organization_entity_type | CRM |  |
| Organization | organizationLegalName | attribute | conditional | registrationType is entity | 20.2 | organization.organization_legal_name | CRM |  |
| Organization | canonicalId | attribute | deployment |  |  | organization.id | Client environment |  |
| Organization | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Party | advClientType | attribute | required |  | 18.1 | party.adv_client_type | CRM |  |
| Party | partyName | attribute | required |  | 17.3, 10.1 | party.party_name | CRM | PII |
| Party | recordedAt | attribute | required |  | 10.3 | record.recorded_at | Pipeline |  |
| Party | partyId | attribute | key |  |  | party.party_id_value | CRM |  |
| Party | canonicalId | attribute | deployment |  |  | party.id | Client environment |  |
| Party | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| PartyRelationship | partyRelationshipType | attribute | required |  | 18.1 | party_relationship.party_relationship_type | CRM |  |
| PartyRelationship | relationshipFromParty → Party | relationship | required |  | 18.1 | party_relationship.relationship_from_party_id | CRM |  |
| PartyRelationship | relationshipToParty → Party | relationship | conditional | trusted contact designated | 18.1 | party_relationship.relationship_to_party_id | CRM |  |
| PartyRelationship | canonicalId | attribute | deployment |  |  | party_relationship.id | Client environment |  |
| PartyRelationship | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Person | birthDate | attribute | required |  | 18.1, 19.1, 10.1 | person.birth_date | CRM | restricted-PII |
| Person | citizenshipCountry | attribute | required |  | 18.1 | person.citizenship_country | CRM | PII |
| Person | legalFamilyName | attribute | required |  | 18.1, 20.2, 10.1 | person.legal_family_name | CRM | PII |
| Person | legalGivenName | attribute | required |  | 18.1, 20.2 | person.legal_given_name | CRM | PII |
| Person | occupation | attribute | required |  | 18.1 | person.occupation | CRM | PII |
| Person | partyId | attribute | required |  | 18.1 | party.party_id_value | CRM |  |
| Person | employerName | attribute | conditional | reportedEmploymentStatus is employed | 18.1 | person.employer_name | CRM | PII |
| Person | birthYear | attribute | contextual |  | 10.1 | person.birth_year | CRM | PII |
| Person | legalMiddleName | attribute | contextual |  | 18.1 | person.legal_middle_name | CRM | PII |
| Person | nameSuffix | attribute | contextual |  | 18.1 | person.name_suffix | CRM | PII |
| Person | canonicalId | attribute | deployment |  |  | person.id | Client environment |  |
| Person | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| SourceIdentifier | identifiesRecord → CanonicalRecord | relationship | required |  | 10.1 | source_identifier.identifies_record_id | Data layer (derived) |  |
| SourceIdentifier | sourceObjectType | attribute | required |  | 10.1 | source_identifier.source_object_type | Pipeline, PMS / billing engine |  |
| SourceIdentifier | sourceSystemId | attribute | required |  | 10.1 | source_identifier.source_system_id_value | Pipeline |  |
| SourceIdentifier | sourceTenantId | attribute | required |  | 10.1 | source_identifier.source_tenant_id_value | Pipeline |  |
| SourceIdentifier | sourceValue | attribute | required |  | 10.1 | source_identifier.source_value | Bank, CRM, Custodian, ERP, PMS / billing engine |  |
| SourceIdentifier | canonicalId | attribute | deployment |  |  | source_identifier.id | Client environment |  |
| SourceIdentifier | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| SourceRecord | sourceLocator | attribute | required |  | 11.1, 10.3 | source_record.source_locator | Pipeline |  |
| SourceRecord | canonicalId | attribute | deployment |  |  | source_record.id | Client environment |  |
| SourceRecord | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| StaffMember | partyId | attribute | key |  |  | party.party_id_value | HR system |  |
| StaffMember | canonicalId | attribute | deployment |  |  | staff_member.id | Client environment |  |
| StaffMember | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| TaxIdentifier | taxIdentifierLast4 | attribute | required |  | 18.1 | tax_identifier.tax_identifier_last4 | CRM | PII |
| TaxIdentifier | taxIdentifierOf → Party | relationship | required |  | 18.1, 19.1 | tax_identifier.tax_identifier_of_id | CRM |  |
| TaxIdentifier | taxIdentifierType | attribute | required |  | 18.1, 20.2 | tax_identifier.tax_identifier_type | CRM |  |
| TaxIdentifier | taxIdentifierValue | attribute | required |  | 18.1, 19.1 | tax_identifier.tax_identifier_value | CRM | restricted-PII |
| TaxIdentifier | canonicalId | attribute | deployment |  |  | tax_identifier.id | Client environment |  |
| TaxIdentifier | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Trust | partyId | attribute | key |  |  | party.party_id_value | CRM |  |
| Trust | trustEstablishedDate | attribute | conditional | registrationType is trust | 20.2 | trust.trust_established_date | CRM |  |
| Trust | trustGoverningJurisdiction → Jurisdiction | relationship | conditional | registrationType is trust | 20.2 | trust.trust_governing_jurisdiction_id | CRM |  |
| Trust | trustName | attribute | conditional | registrationType is trust | 20.2 | trust.trust_name | CRM | PII |
| Trust | trustType | attribute | conditional | registrationType is trust | 20.2 | trust.trust_type | CRM |  |
| Trust | canonicalId | attribute | deployment |  |  | trust.id | Client environment |  |
| Trust | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| ProductLine | canonicalId | attribute | deployment |  |  | product_line.id | Client environment |  |
| ProductLine | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| ReportingEntity | canonicalId | attribute | deployment |  |  | reporting_entity.id | Client environment |  |
| ReportingEntity | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Assessment | assessmentDate | attribute | required |  | 18.3 | assessment.assessment_date | Planning tool |  |
| Assessment | assessmentInstrument | attribute | required |  | 18.3 | assessment.assessment_instrument | Planning tool |  |
| Assessment | assessmentInstrumentVersion | attribute | required |  | 18.3 | assessment.assessment_instrument_version | Planning tool |  |
| Assessment | assessmentMethod | attribute | required |  | 18.3 | assessment.assessment_method | Planning tool |  |
| Assessment | assessmentOf → CanonicalRecord | relationship | required |  | 18.3 | assessment.assessment_of_id | Planning tool |  |
| Assessment | assessmentResult | attribute | required |  | 18.3 | assessment.assessment_result | Planning tool |  |
| Assessment | assessmentType | attribute | required |  | 18.3 | assessment.assessment_type | Data layer (derived) |  |
| Assessment | canonicalId | attribute | deployment |  |  | assessment.id | Client environment |  |
| Assessment | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| DependentRelationship | dependentOfPerson → Person | relationship | conditional | client has dependents | 18.1 | dependent_relationship.dependent_of_person_id | Planning tool |  |
| DependentRelationship | dependentPerson → Person | relationship | conditional | client has dependents | 18.1 | dependent_relationship.dependent_person_id | Planning tool |  |
| DependentRelationship | canonicalId | attribute | deployment |  |  | dependent_relationship.id | Client environment |  |
| DependentRelationship | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| FinancialGoal | goalFor → CanonicalRecord | relationship | required |  | 18.3 | financial_goal.goal_for_id | Planning tool |  |
| FinancialGoal | goalType | attribute | required |  | 18.3 | financial_goal.goal_type | Planning tool |  |
| FinancialGoal | goalTargetAmount | attribute | conditional | goal is quantified | 18.3 | financial_goal.goal_target_amount | Planning tool |  |
| FinancialGoal | goalTargetDate | attribute | conditional | goal is time-bound | 18.3 | financial_goal.goal_target_date | Planning tool |  |
| FinancialGoal | goalDescription | attribute | contextual |  | 18.3 | financial_goal.goal_description | Planning tool | PII |
| FinancialGoal | goalPriority | attribute | contextual |  | 18.3 | financial_goal.goal_priority | Planning tool |  |
| FinancialGoal | canonicalId | attribute | deployment |  |  | financial_goal.id | Client environment |  |
| FinancialGoal | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| PersonProfile | profileOfPerson → Person | relationship | required |  | 18.1 | person_profile.profile_of_person_id | Planning tool |  |
| PersonProfile | reportedEmploymentStatus | attribute | required |  | 18.1 | person_profile.reported_employment_status | Planning tool |  |
| PersonProfile | reportedMaritalStatus | attribute | required |  | 18.1 | person_profile.reported_marital_status | Planning tool | PII |
| PersonProfile | reportedDependentCount | attribute | contextual |  | 18.1 | person_profile.reported_dependent_count | Planning tool |  |
| PersonProfile | canonicalId | attribute | deployment |  |  | person_profile.id | Client environment |  |
| PersonProfile | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| PlanReview | reviewOf → CanonicalRecord | relationship | required |  | 11.2 | plan_review.review_of_id | Planning tool |  |
| PlanReview | reviewType | attribute | required |  | 11.2 | plan_review.review_type | Planning tool |  |
| PlanReview | reviewDate | attribute | conditional | reviews are only logged as CRM events of a review type or the planning tool records reviews | 11.2 | plan_review.review_date | CRM, Planning tool |  |
| PlanReview | canonicalId | attribute | deployment |  |  | plan_review.id | Client environment |  |
| PlanReview | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| AssetClass | assetClassName | attribute | required |  | 21.3 | asset_class.asset_class_name | Firm policy |  |
| AssetClass | canonicalId | attribute | deployment |  |  | asset_class.id | Client environment |  |
| AssetClass | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Position | asOfDate | attribute | required |  | 21.2 | position.as_of_date | Custodian |  |
| Position | inKindTransferEligible | attribute | required |  | 21.2 | position.in_kind_transfer_eligible | PMS / billing engine |  |
| Position | marketValue | attribute | required |  | 21.2 | position.market_value | Custodian |  |
| Position | positionInAccount → Account | relationship | required |  | 21.2 | position.position_in_account_id | Custodian |  |
| Position | positionInSecurity → Security | relationship | required |  | 21.2 | position.position_in_security_id | Custodian |  |
| Position | quantity | attribute | required |  | 21.2 | position.quantity | Custodian |  |
| Position | canonicalId | attribute | deployment |  |  | position.id | Client environment |  |
| Position | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Security | inAssetClass → AssetClass | relationship | required |  | 21.3 | security.in_asset_class_id | Firm policy |  |
| Security | securityName | attribute | required |  | 21.2 | security.security_name | Custodian |  |
| Security | cusip | attribute | conditional | US-listed security | 21.2 | security.cusip | Custodian |  |
| Security | canonicalId | attribute | deployment |  |  | security.id | Client environment |  |
| Security | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Strategy | strategyCode | attribute | required |  | 19.2 | strategy.strategy_code | PMS / billing engine |  |
| Strategy | strategyName | attribute | required |  | 19.2 | strategy.strategy_name | PMS / billing engine |  |
| Strategy | canonicalId | attribute | deployment |  |  | strategy.id | Client environment |  |
| Strategy | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| TargetAllocation | allocationAssetClass → AssetClass | relationship | required |  | 19.2, 21.3 | target_allocation.allocation_asset_class_id | Planning tool |  |
| TargetAllocation | targetAllocationOf → CanonicalRecord | relationship | required |  | 19.2, 21.3 | target_allocation.target_allocation_of_id | Planning tool |  |
| TargetAllocation | targetWeight | attribute | required |  | 19.2, 21.3 | target_allocation.target_weight | Planning tool |  |
| TargetAllocation | maxWeight | attribute | contextual |  | 19.2 | target_allocation.max_weight | Planning tool |  |
| TargetAllocation | minWeight | attribute | contextual |  | 19.2 | target_allocation.min_weight | Planning tool |  |
| TargetAllocation | canonicalId | attribute | deployment |  |  | target_allocation.id | Client environment |  |
| TargetAllocation | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| TaxLot | lotAcquisitionDate | attribute | conditional | Account.taxStatus is taxable | 21.2 | tax_lot.lot_acquisition_date | Custodian |  |
| TaxLot | lotCostBasis | attribute | conditional | Account.taxStatus is taxable | 21.2 | tax_lot.lot_cost_basis | Custodian |  |
| TaxLot | lotOfPosition → Position | relationship | conditional | Account.taxStatus is taxable | 21.2 | tax_lot.lot_of_position_id | Custodian |  |
| TaxLot | lotQuantity | attribute | conditional | Account.taxStatus is taxable | 21.2 | tax_lot.lot_quantity | Custodian |  |
| TaxLot | lotHoldingPeriod | attribute | contextual |  | 21.2 | tax_lot.lot_holding_period | Custodian |  |
| TaxLot | lotUnrealizedGainLoss | attribute | contextual |  | 21.2 | tax_lot.lot_unrealized_gain_loss | Custodian |  |
| TaxLot | canonicalId | attribute | deployment |  |  | tax_lot.id | Client environment |  |
| TaxLot | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| Transaction | tradeDate | attribute | required |  | 21.3 | account_transaction.trade_date | Custodian, Planning tool |  |
| Transaction | transactionAmount | attribute | required |  | 21.3 | account_transaction.transaction_amount | Custodian, Planning tool |  |
| Transaction | transactionId | attribute | required |  | 21.3 | account_transaction.transaction_id_value | Custodian, Planning tool |  |
| Transaction | transactionInSecurity → Security | relationship | required |  | 21.3 | account_transaction.transaction_in_security_id | Custodian |  |
| Transaction | transactionOnAccount → Account | relationship | required |  | 21.3 | account_transaction.transaction_on_account_id | Custodian |  |
| Transaction | transactionType | attribute | required |  | 21.3 | account_transaction.transaction_type | Custodian, Planning tool |  |
| Transaction | canonicalId | attribute | deployment |  |  | account_transaction.id | Client environment |  |
| Transaction | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| DisclosureDelivery | disclosureDeliveredTo → Party | relationship | required |  | 17.2 | disclosure_delivery.disclosure_delivered_to_id | Document management |  |
| DisclosureDelivery | disclosureDeliveryDate | attribute | required |  | 17.2 | disclosure_delivery.disclosure_delivery_date | Document management |  |
| DisclosureDelivery | disclosureDeliveryMethod | attribute | required |  | 17.2 | disclosure_delivery.disclosure_delivery_method | Document management |  |
| DisclosureDelivery | disclosureDocument → ClientDocument | relationship | required |  | 17.2 | disclosure_delivery.disclosure_document_id | Document management |  |
| DisclosureDelivery | disclosureType | attribute | required |  | 17.2 | disclosure_delivery.disclosure_type | Document management |  |
| DisclosureDelivery | disclosureVersion | attribute | required |  | 17.2 | disclosure_delivery.disclosure_version | Document management |  |
| DisclosureDelivery | disclosureAcknowledgedDate | attribute | contextual |  | 17.2 | disclosure_delivery.disclosure_acknowledged_date | Document management |  |
| DisclosureDelivery | canonicalId | attribute | deployment |  |  | disclosure_delivery.id | Client environment |  |
| DisclosureDelivery | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| IdentityVerification | idDocumentNumber | attribute | required |  | 19.1 | identity_verification.id_document_number | Compliance | restricted-PII |
| IdentityVerification | idDocumentType | attribute | required |  | 19.1 | identity_verification.id_document_type | Compliance |  |
| IdentityVerification | idExpiryDate | attribute | required |  | 19.1 | identity_verification.id_expiry_date | Compliance | PII |
| IdentityVerification | idIssuingJurisdiction → Jurisdiction | relationship | required |  | 19.1 | identity_verification.id_issuing_jurisdiction_id | Compliance |  |
| IdentityVerification | verificationDate | attribute | required |  | 19.1 | identity_verification.verification_date | Compliance |  |
| IdentityVerification | verificationMethod | attribute | required |  | 19.1 | identity_verification.verification_method | Compliance |  |
| IdentityVerification | verificationOfParty → Party | relationship | required |  | 19.1 | identity_verification.verification_of_party_id | Compliance |  |
| IdentityVerification | verificationResult | attribute | required |  | 19.1, 20.2 | identity_verification.verification_result | Compliance |  |
| IdentityVerification | proofOfAddressDocument → ClientDocument | relationship | conditional | verificationMethod includes documentary proof of address | 19.1 | identity_verification.proof_of_address_document_id | Compliance |  |
| IdentityVerification | canonicalId | attribute | deployment |  |  | identity_verification.id | Client environment |  |
| IdentityVerification | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| ScreeningResult | screenedParty → Party | relationship | required |  | 19.1 | screening_result.screened_party_id | Compliance |  |
| ScreeningResult | screeningDate | attribute | required |  | 19.1 | screening_result.screening_date | Compliance |  |
| ScreeningResult | screeningProvider | attribute | required |  | 19.1 | screening_result.screening_provider | Compliance |  |
| ScreeningResult | screeningResult | attribute | required |  | 19.1 | screening_result.screening_result | Compliance |  |
| ScreeningResult | screeningType | attribute | required |  | 19.1 | screening_result.screening_type | Compliance |  |
| ScreeningResult | canonicalId | attribute | deployment |  |  | screening_result.id | Client environment |  |
| ScreeningResult | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| SuitabilityDetermination | suitabilityApprovedBy → StaffMember | relationship | required |  | 19.2 | suitability_determination.suitability_approved_by_id | Planning tool |  |
| SuitabilityDetermination | suitabilityApprovedStrategy → Strategy | relationship | required |  | 19.2 | suitability_determination.suitability_approved_strategy_id | Planning tool |  |
| SuitabilityDetermination | suitabilityBasedOn → Assessment | relationship | required |  | 19.2 | suitability_determination.suitability_based_on_id | Planning tool |  |
| SuitabilityDetermination | suitabilityDeterminationDate | attribute | required |  | 19.2 | suitability_determination.suitability_determination_date | Planning tool |  |
| SuitabilityDetermination | suitabilityForAccount → Account | relationship | required |  | 19.2 | suitability_determination.suitability_for_account_id | Planning tool |  |
| SuitabilityDetermination | suitabilityIps → ClientDocument | relationship | required |  | 19.2 | suitability_determination.suitability_ips_id | Planning tool |  |
| SuitabilityDetermination | suitabilityResult | attribute | required |  | 19.2 | suitability_determination.suitability_result | Planning tool |  |
| SuitabilityDetermination | canonicalId | attribute | deployment |  |  | suitability_determination.id | Client environment |  |
| SuitabilityDetermination | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| AdvisorAssignment | assignedAdvisor → Advisor | relationship | required |  | 22.2 | advisor_assignment.assigned_advisor_id | CRM |  |
| AdvisorAssignment | assignedHousehold → Household | relationship | required |  | 22.2 | advisor_assignment.assigned_household_id | CRM |  |
| AdvisorAssignment | assignmentRole | attribute | required |  | 22.2 | advisor_assignment.assignment_role | CRM |  |
| AdvisorAssignment | canonicalId | attribute | deployment |  |  | advisor_assignment.id | Client environment |  |
| AdvisorAssignment | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| BillingAuthorization | billingAuthorizationDate | attribute | conditional | paymentMethod is custodian debit | 17.2 | billing_authorization.billing_authorization_date | Custodian |  |
| BillingAuthorization | billingAuthorizationFor → Account | relationship | conditional | paymentMethod is custodian debit | 17.2 | billing_authorization.billing_authorization_for_id | Custodian |  |
| BillingAuthorization | billingAuthorizationSignedBy → Party | relationship | conditional | paymentMethod is custodian debit | 17.2 | billing_authorization.billing_authorization_signed_by_id | Custodian |  |
| BillingAuthorization | billingAuthorizationStatus | attribute | conditional | paymentMethod is custodian debit | 17.2 | billing_authorization.billing_authorization_status | Custodian |  |
| BillingAuthorization | billingAuthorizationType | attribute | conditional | paymentMethod is custodian debit | 17.2 | billing_authorization.billing_authorization_type | Custodian |  |
| BillingAuthorization | canonicalId | attribute | deployment |  |  | billing_authorization.id | Client environment |  |
| BillingAuthorization | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| BillingGroup | billingGroupId | attribute | required |  | 17.2 | billing_group.billing_group_id_value | PMS / billing engine |  |
| BillingGroup | groupOfHousehold → Household | relationship | required |  | 17.2, 10.2 | billing_group.group_of_household_id | PMS / billing engine |  |
| BillingGroup | paymentMethod | attribute | required |  | 17.2 | billing_group.payment_method | PMS / billing engine |  |
| BillingGroup | canonicalId | attribute | deployment |  |  | billing_group.id | Client environment |  |
| BillingGroup | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| FeeMechanic | canonicalId | attribute | deployment |  |  | fee_mechanic.id | Client environment |  |
| FeeMechanic | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| FeeSchedule | billingFrequency | attribute | required |  | 17.2 | fee_schedule.billing_frequency | PMS / billing engine |  |
| FeeSchedule | billingTiming | attribute | required |  | 17.2 | fee_schedule.billing_timing | PMS / billing engine |  |
| FeeSchedule | feeMechanic → FeeMechanic | relationship | required |  | 17.2 | fee_schedule.fee_mechanic_id | Firm policy |  |
| FeeSchedule | scheduleId | attribute | required |  | 17.2 | fee_schedule.schedule_id_value | PMS / billing engine |  |
| FeeSchedule | valuationBasis | attribute | conditional | feeMechanic is asset-based | 17.2 | fee_schedule.valuation_basis | PMS / billing engine |  |
| FeeSchedule | minimumFee | attribute | contextual |  | 17.2 | fee_schedule.minimum_fee | PMS / billing engine |  |
| FeeSchedule | canonicalId | attribute | deployment |  |  | fee_schedule.id | Client environment |  |
| FeeSchedule | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| FeeScheduleAssignment | assignedFeeSchedule → FeeSchedule | relationship | required |  | 17.2 | fee_schedule_assignment.assigned_fee_schedule_id | PMS / billing engine |  |
| FeeScheduleAssignment | assignmentEffectiveFrom | attribute | required |  | 17.2 | fee_schedule_assignment.assignment_effective_from | PMS / billing engine |  |
| FeeScheduleAssignment | scheduleAssignedTo → BillingGroup | relationship | required |  | 17.2 | fee_schedule_assignment.schedule_assigned_to_id | PMS / billing engine |  |
| FeeScheduleAssignment | canonicalId | attribute | deployment |  |  | fee_schedule_assignment.id | Client environment |  |
| FeeScheduleAssignment | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| FeeTier | lowerBound | attribute | conditional | feeMechanic is graduated_bands or whole_balance_at_tier | 17.2 | fee_tier.lower_bound | PMS / billing engine |  |
| FeeTier | rateBps | attribute | conditional | feeMechanic is asset-based | 17.2 | fee_tier.rate_bps | PMS / billing engine |  |
| FeeTier | upperBound | attribute | conditional | feeMechanic is graduated_bands or whole_balance_at_tier | 17.2 | fee_tier.upper_bound | PMS / billing engine |  |
| FeeTier | canonicalId | attribute | deployment |  |  | fee_tier.id | Client environment |  |
| FeeTier | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| ServiceAgreement | agreementDocument → ClientDocument | relationship | required |  | 17.1 | service_agreement.agreement_document_id | CRM |  |
| ServiceAgreement | agreementForHousehold → Household | relationship | required |  | 17.1, 11.1 | service_agreement.agreement_for_household_id | CRM |  |
| ServiceAgreement | agreementProductLine → ProductLine | relationship | required |  | 17.1 | service_agreement.agreement_product_line_id | CRM |  |
| ServiceAgreement | agreementStatus | attribute | required |  | 17.1 | service_agreement.agreement_status | CRM |  |
| ServiceAgreement | engagementType | attribute | required |  | 17.1, 11.1 | service_agreement.engagement_type | CRM |  |
| ServiceAgreement | serviceAgreementId | attribute | required |  | 17.1 | service_agreement.service_agreement_id_value | CRM |  |
| ServiceAgreement | agreementExecutedDate | attribute | conditional | agreementStatus is executed | 17.1 | service_agreement.agreement_executed_date | CRM |  |
| ServiceAgreement | agreementFeeMechanic → FeeMechanic | relationship | conditional | agreement includes non-AUM services | 17.2 | service_agreement.agreement_fee_mechanic_id | CRM |  |
| ServiceAgreement | terminationNoticeDays | attribute | contextual |  | 17.1 | service_agreement.termination_notice_days | CRM |  |
| ServiceAgreement | canonicalId | attribute | deployment |  |  | service_agreement.id | Client environment |  |
| ServiceAgreement | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| ServiceScopeItem | scopeInclusion | attribute | required |  | 17.1 | service_scope_item.scope_inclusion | CRM |  |
| ServiceScopeItem | scopeItemOf → ServiceAgreement | relationship | required |  | 17.1 | service_scope_item.scope_item_of_id | CRM |  |
| ServiceScopeItem | scopeServiceName | attribute | required |  | 17.1 | service_scope_item.scope_service_name | CRM |  |
| ServiceScopeItem | canonicalId | attribute | deployment |  |  | service_scope_item.id | Client environment |  |
| ServiceScopeItem | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| AccountApplication | applicationForAccount → Account | relationship | required |  | 20.1 | account_application.application_for_account_id | Custodian |  |
| AccountApplication | applicationStatus | attribute | required |  | 20.1 | account_application.application_status | Custodian |  |
| AccountApplication | applicationSubmittedTo → Custodian | relationship | required |  | 20.1 | account_application.application_submitted_to_id | Custodian |  |
| AccountApplication | applicationSubmittedDate | attribute | conditional | applicationStatus is submitted or later | 20.1 | account_application.application_submitted_date | Custodian |  |
| AccountApplication | custodianDecisionDate | attribute | conditional | applicationStatus is accepted or rejected | 20.1 | account_application.custodian_decision_date | Custodian |  |
| AccountApplication | nigoReason | attribute | conditional | applicationStatus is not in good order | 20.1 | account_application.nigo_reason | Custodian |  |
| AccountApplication | canonicalId | attribute | deployment |  |  | account_application.id | Client environment |  |
| AccountApplication | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| AssetTransfer | cedingInstitutionName | attribute | required |  | 21.1 | asset_transfer.ceding_institution_name | Custodian |  |
| AssetTransfer | contraAccountLast4 | attribute | required |  | 21.1 | asset_transfer.contra_account_last4 | Custodian | PII |
| AssetTransfer | transferForm → ClientDocument | relationship | required |  | 21.1 | asset_transfer.transfer_form_id | Custodian |  |
| AssetTransfer | transferIntoAccount → Account | relationship | required |  | 21.1 | asset_transfer.transfer_into_account_id | Custodian |  |
| AssetTransfer | transferMethod | attribute | required |  | 21.1 | asset_transfer.transfer_method | Custodian |  |
| AssetTransfer | transferStatus | attribute | required |  | 21.1 | asset_transfer.transfer_status | Custodian |  |
| AssetTransfer | transferCompletedDate | attribute | conditional | transferStatus is completed | 21.1 | asset_transfer.transfer_completed_date | Custodian |  |
| AssetTransfer | transferRejectReason | attribute | conditional | transferStatus is rejected | 21.1 | asset_transfer.transfer_reject_reason | Custodian |  |
| AssetTransfer | transferSubmittedDate | attribute | conditional | transferStatus is submitted or later | 21.1 | asset_transfer.transfer_submitted_date | Custodian |  |
| AssetTransfer | cedingCustodian → Custodian | relationship | contextual |  | 21.1 | asset_transfer.ceding_custodian_id | Custodian |  |
| AssetTransfer | canonicalId | attribute | deployment |  |  | asset_transfer.id | Client environment |  |
| AssetTransfer | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
| MoneyMovementInstruction | instructionDocument → ClientDocument | relationship | conditional | standing instruction requested | 20.1 | money_movement_instruction.instruction_document_id | Custodian |  |
| MoneyMovementInstruction | instructionForAccount → Account | relationship | conditional | standing instruction requested | 20.1 | money_movement_instruction.instruction_for_account_id | Custodian |  |
| MoneyMovementInstruction | instructionFrequency | attribute | conditional | standing instruction requested | 20.1 | money_movement_instruction.instruction_frequency | Custodian |  |
| MoneyMovementInstruction | instructionPayeeName | attribute | conditional | standing instruction requested | 20.1 | money_movement_instruction.instruction_payee_name | Custodian | PII |
| MoneyMovementInstruction | instructionSignedDate | attribute | conditional | standing instruction requested | 20.1 | money_movement_instruction.instruction_signed_date | Custodian |  |
| MoneyMovementInstruction | instructionStatus | attribute | conditional | standing instruction requested | 20.1 | money_movement_instruction.instruction_status | Custodian |  |
| MoneyMovementInstruction | instructionType | attribute | conditional | standing instruction requested | 20.1 | money_movement_instruction.instruction_type | Custodian |  |
| MoneyMovementInstruction | payeeBankAccountLast4 | attribute | conditional | standing instruction requested | 20.1 | money_movement_instruction.payee_bank_account_last4 | Custodian | PII |
| MoneyMovementInstruction | instructionAmountLimit | attribute | contextual |  | 20.1 | money_movement_instruction.instruction_amount_limit | Custodian |  |
| MoneyMovementInstruction | canonicalId | attribute | deployment |  |  | money_movement_instruction.id | Client environment |  |
| MoneyMovementInstruction | hasSourceEvidence → SourceRecord | relationship | deployment |  |  | record__has_source_evidence.source_record_id | Client environment |  |
