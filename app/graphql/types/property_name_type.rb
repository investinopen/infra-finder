# frozen_string_literal: true

module Types
  class PropertyNameType < Types::BaseEnum
    description <<~TEXT
    An enumeration of all potential property names that can be used
    in GraphQL queries and mutations.
    TEXT

    value "name", value: "name" do
      description <<~TEXT
      Name of the service. A service is a product or infrastructure component.
      In some cases, the service may be the same as the provider.
      TEXT
    end

    value "createdAt", value: "created_at" do
      description <<~TEXT
      The date on which the entry was first created.
      TEXT
    end

    value "contact", value: "contact" do
      description <<~TEXT
      Contact form or email address potential adopters can use to get additional
      information.
      TEXT
    end

    value "firstName", value: "first_name" do
      description <<~TEXT
      First name of the individual completing the form (and key contact for IOI).
      TEXT
    end

    value "lastName", value: "last_name" do
      description <<~TEXT
      Last name of the individual completing the form (and key contact for IOI).
      TEXT
    end

    value "email", value: "email" do
      description <<~TEXT
      Email address of the individual completing the form (and key contact for IOI).
      TEXT
    end

    value "provider", value: "provider_name" do
      description <<~TEXT
      Name of the service provider. A provider is a formal or informal organization
      responsible for running a service. In some cases, the provider may be the same
      as the service.
      TEXT
    end

    value "serviceSummary", value: "service_summary" do
      description <<~TEXT
      Narrative description of the service.
      TEXT
    end

    value "website", value: "website" do
      description <<~TEXT
      Primary web presence of the service.
      TEXT
    end

    value "researchOrganizationRegistryURL", value: "research_organization_registry_url" do
      description <<~TEXT
      Identifier from Research Organization Registry ID (https://ror.org/).
      TEXT
    end

    value "logo", value: "logo" do
      description <<~TEXT
      Logo or other image representing the service.
      TEXT
    end

    value "countryCode", value: "country_code" do
      description <<~TEXT
      Location of incorporation of the service provider or of primary activity.
      TEXT
    end

    value "solutionCategories", value: "solution_categories" do
      description <<~TEXT
      The function(s) the service is primarily designed to serve or how adopters
      primarily use the service.
      TEXT
    end

    value "mission", value: "mission" do
      description <<~TEXT
      Mission statement or description of problems the service aims to solve.
      TEXT
    end

    value "keyAchievements", value: "key_achievements" do
      description <<~TEXT
      Narrative description of up to three recent milestones or achievements that demonstrate growth or progress, such as usage or adoption milestones, deployment of major features or new versions, staff additions or changes in leadership.
      TEXT
    end

    value "fundingNeeds", value: "funding_needs" do
      description <<~TEXT
      Description of ways in which investment can help the service achieve its goals.
      TEXT
    end

    value "codeRepositoryImplementation", value: "code_repository_implementation" do
      description <<~TEXT
      A public repository where the source code of the service is stored and shared
      shared openly, allowing anyone to access, inspect, modify, or contribute to it.
      TEXT
    end

    value "openDataImplementation", value: "open_data_implementation" do
      description <<~TEXT
      Public statement describing the service's commitment to the use and
      availability of their data, allowing the data to be accessed to the extent possible
      TEXT
    end

    value "userDocumentationImplementation", value: "user_documentation_implementation" do
      description <<~TEXT
      Public documentation that meaningfully describes the process users
      to install, configure, maintain, and troubleshoot the code for running the service.
      OR, in the case of those services not reliant on client installs, documentation
      that meaningfully describes how users perform tasks on the platform to utilise
      the service.
      TEXT
    end

    value "governanceStructureImplementation", value: "governance_structure_implementation" do
      description <<~TEXT
      Availability of a public description of how the service is organized
      and managed, such as the roles, responsibilities, decision-making, and communication
      mechanisms of the stakeholders.
      TEXT
    end

    value "governanceRecordsImplementation", value: "governance_records_implementation" do
      description <<~TEXT
      Indication of whether the service maintains public governance records,
      including board meeting minutes, records of major decisions, elections, or other
      indications of an active governance process.
      TEXT
    end

    value "governanceSummary", value: "governance_summary" do
      description <<~TEXT
      Description of the governance structure of the service, including major partners or sponsors and existence of governing boards and committees.
      TEXT
    end

    value "webAccessibilityImplementation", value: "web_accessibility_implementation" do
      description <<~TEXT
      Public statement describing the organization’s commitment and actions
      to making their sites accessible to all users regardless of their abilities.
      TEXT
    end

    value "pricingImplementation", value: "pricing_implementation" do
      description <<~TEXT
      For services that charge a fee for service or use, public documentation
      of prices and fees in a way that allows users to meaningfully evaluate the costs
      associated with using their service.
      TEXT
    end

    value "equityAndInclusionImplementation", value: "equity_and_inclusion_implementation" do
      description <<~TEXT
      Public statement on diversity, equity, and inclusion and documentation
      of clear initiatives, programs, or other activities aimed at measuring and increasing
      the diversity of their users, community members, and other key stakeholders.
      TEXT
    end

    value "communityEngagementImplementation", value: "community_engagement_implementation" do
      description <<~TEXT
      Public stated interest in and evidence of available resources for engaging
      with the service's stakeholder community in a meaningful way. This may include
      staff explicitly tasked with community engagement, evidence of regular community
      involvement in major decisions, and community-driven governance.
      TEXT
    end

    value "communityEngagementActivities", value: "community_engagement_activities" do
      description <<~TEXT
      Inventory of community engagement activities the service or provider
      currently employs.
      TEXT
    end

    value "communityEngagementActivityOther", value: "community_engagement_activity_other" do
      description <<~TEXT
      Records additional community engagement activities if "other" is selected in field 038
      TEXT
    end

    value "contributionPathwaysImplementation", value: "contribution_pathways_implementation" do
      description <<~TEXT
      Implementation status of publicly advertised ways for users meaningfully
      contribute to the development or delivery of the service.
      TEXT
    end

    value "userContributions", value: "user_contributions" do
      description <<~TEXT
      Inventory of ways in which users can meaningfully contribute to the
      development or delivery of the service.
      TEXT
    end

    value "userContributionOther", value: "user_contribution_other" do
      description <<~TEXT
      Records additional contribution opportunities if "other" is selected in field 040
      TEXT
    end

    value "codeOfConductImplementation", value: "code_of_conduct_implementation" do
      description <<~TEXT
      A public document describing the expectations, norms, rules, and responsibilities
      for individuals participating in physical and digital communities. It should also
      provide explicit pathways for reporting violations and indicate how reports will
      be addressed and resolved.
      TEXT
    end

    value "privacyPolicyImplementation", value: "privacy_policy_implementation" do
      description <<~TEXT
      The service maintains a public policy or policies regarding the collection
      and use of user data or personal information. Privacy policies should indicate
      whether personal information is ever sold, how users can opt out of data collection,
      and how the service complies with applicable laws (e.g., GDPR).
      TEXT
    end

    value "valuesFrameworks", value: "values_frameworks" do
      description <<~TEXT
      Publicly available documentation of engagement or self-evaluation using
      community-developed values assessments. These might include Principles of Open
      Scholarly Infrastructure (POSI), FOREST Framework, TRUST Principles for Digital
      Repositories.
      TEXT
    end

    value "communityGovernances", value: "community_governances" do
      description <<~TEXT
      Public documentation of a community-driven governance structure, including
      evidence of community representation in governing bodies.
      TEXT
    end

    value "boardStructures", value: "board_structures" do
      description <<~TEXT
      Structure of the service's governing board.
      TEXT
    end

    value "boardStructureOther", value: "board_structure_other" do
      description <<~TEXT
      Records the board structure if "other" is selected in field 050
      TEXT
    end

    value "businessForms", value: "business_forms" do
      description <<~TEXT
      The service's legal business structure or formal aims.
      TEXT
    end

    value "businessFormOther", value: "business_form_other" do
      description <<~TEXT
      Records the business form if "other" is selected in field 051
      TEXT
    end

    value "nonprofitStatus", value: "nonprofit_status" do
      description <<~TEXT
      Specific non-profit designation or status in the country of incorporation
      TEXT
    end

    value "shareholders", value: "shareholders" do
      description <<~TEXT
      Indication of whether any person, company, or institution owns at least
      one share of a service provider's stock.
      TEXT
    end

    value "staffingFullTime", value: "staffing_full_time" do
      description <<~TEXT
      The current number of full-time equivalent (FTE) compensated employees.
      TEXT
    end

    value "staffingVolunteer", value: "staffing_volunteer" do
      description <<~TEXT
      The current number of full-time equivalent (FTE) uncompensated volunteers
      whose work serves an essential business function.
      TEXT
    end

    value "foundedOn", value: "founded_on" do
      description <<~TEXT
      Year that the service was first made available to users.
      TEXT
    end

    value "organizationalHistory", value: "organizational_history" do
      description <<~TEXT
      Brief brief narrative overview of the history of the service and/or provider or a link to a public document.
      TEXT
    end

    value "currentAffiliations", value: "current_affiliations" do
      description <<~TEXT
      List of any external partners or organizations directly involved in
      running or governing the service.
      TEXT
    end

    value "currentAffiliationFreeInput", value: "current_affiliation_free_input" do
      description <<~TEXT
      Free input value that is imported and exported via EOI
      TEXT
    end

    value "foundingInstitutions", value: "founding_institutions" do
      description <<~TEXT
      Organizations and/or individuals that had a direct role in founding
      or launching the service.
      TEXT
    end

    value "foundingInstitutionFreeInput", value: "founding_institution_free_input" do
      description <<~TEXT
      Free input value that is imported and exported via EOI
      TEXT
    end

    value "primaryFundingSources", value: "primary_funding_sources" do
      description <<~TEXT
      Indication of whether the service is primarily funded through program
      service revenue or contributions.
      TEXT
    end

    value "primaryFundingSourceOther", value: "primary_funding_source_other" do
      description <<~TEXT
      Records the primary funding source if "other" is selected in field 061
      TEXT
    end

    value "currency", value: "currency" do
      description <<~TEXT
      Indication of the currency used to report financial information.
      TEXT
    end

    value "financialDateRange", value: "financial_date_range" do
      description <<~TEXT
      The specific period for which financial information is being reported,
      formatted as "MM-YYYY to MM-YYYY"
      TEXT
    end

    value "totalContributions", value: "total_contributions" do
      description <<~TEXT
      The amount of money that the organization received from donors and
      grantmakers during the year. For US-based non-profits, Part VIII, line 1h from
      an IRS Form 990.
      TEXT
    end

    value "programRevenue", value: "program_revenue" do
      description <<~TEXT
      The amount of money that the organization received from charging fees
      or selling goods or services related to its mission or programs during the year.
      For US-based non-profits, Part VIII, line 2g from an IRS Form 990.
      TEXT
    end

    value "investmentIncome", value: "investment_income" do
      description <<~TEXT
      The amount of money that the organization received from interest, dividends,
      rents, royalties, and gains or losses from the sale of investments during the
      year. For US-based non-profits, Part VIII, lines 3, 4, and 7d from an IRS Form
      990.
      TEXT
    end

    value "otherRevenue", value: "other_revenue" do
      description <<~TEXT
      The amount of money that the organization received from other sources
      not included in the above categories during the year. For US-based non-profits,
      Part VIII, lines 5, 6d, 8c, 9c, 10c, and 11e from an IRS Form 990.
      TEXT
    end

    value "annualRevenue", value: "annual_revenue" do
      description <<~TEXT
      The amount of money that the organization received from all sources during the most
      recent complete fiscal year, such as contributions, grants, program 12 from an IRS Form 990.
      TEXT
    end

    value "annualExpenses", value: "annual_expenses" do
      description <<~TEXT
      The amount of money that the organization spent on its programs, administration,
      fundraising, and other activities during the year. For US-based organizations,
      Part IX, line 25 from an IRS Form 990.
      TEXT
    end

    value "totalAssets", value: "total_assets" do
      description <<~TEXT
      The value of everything that the organization owns at the end of the
      year, such as cash, investments, property, equipment, etc. For US-based non-profits,
      Part X, line 16 from an IRS Form 990.
      TEXT
    end

    value "totalLiabilities", value: "total_liabilities" do
      description <<~TEXT
      The amount of money that the organization owes to others at the end
      of the year, such as loans, mortgages, accounts payable, deferred revenue, etc.
      For US-based non-profits, Part X, line 26 from an IRS Form 990.
      TEXT
    end

    value "financialReportingLevel", value: "financial_reporting_level" do
      description <<~TEXT
      Indication of whether financial information provides to the service
      or tool itself or to its fiscal sponsor or host organization.
      TEXT
    end

    value "financialReportingLevelOther", value: "financial_reporting_level_other" do
      description <<~TEXT
      Records the primary funding source if "other" is selected in field 072
      TEXT
    end

    value "financialNumbersDocumentedURL", value: "financial_numbers_documented_url" do
      description <<~TEXT
      Link to publicly or privately available documentation that validates
      the financial numbers reported. Examples include annual reports or IRS Form 990
      for US-based non-profits.
      TEXT
    end

    value "topGrantingInstitutions", value: "top_granting_institutions" do
      description <<~TEXT
      List of organizations that have provided the greatest amount of grant
      funds to the service or provider in the past year.
      TEXT
    end

    value "topGrantingInstitutionFreeInput", value: "top_granting_institution_free_input" do
      description <<~TEXT
      Free input value that is imported and exported via EOI
      TEXT
    end

    value "recentGrants", value: "recent_grants" do
      description <<~TEXT
      List of grants received in the past year, including award title; date
      (start, end dates); funder; amount; grant activities (research and development,
      operations, strategy/governance/business planning, other); link to award or award
      announcement, if available.
      TEXT
    end

    value "recentGrantFreeInput", value: "recent_grant_free_input" do
      description <<~TEXT
      Free input value that is imported and exported via EOI
      TEXT
    end

    value "hostingStrategy", value: "hosting_strategy" do
      description <<~TEXT
      Indication of whether the software can be hosted, deployed, configured,
      maintained, or otherwise serviced by a vendor, whether the service provider or
      a third party.
      TEXT
    end

    value "serviceProviders", value: "service_providers" do
      description <<~TEXT
      Link to a public registry of approved third party service providers
      or to a description of services available.
      TEXT
    end

    value "serviceProviderFreeInput", value: "service_provider_free_input" do
      description <<~TEXT
      Free input value that is imported and exported via EOI
      TEXT
    end

    value "memberCount", value: "member_count" do
      description <<~TEXT
      Number of organizations and/or individuals actively participating in the membership or sponsorship program
      TEXT
    end

    value "readinessLevel", value: "readiness_level" do
      description <<~TEXT
      The service’s readiness for broad adoption, adapted from the framework
      developed by the Horizon 2020 project.
      TEXT
    end

    value "maintenanceStatus", value: "maintenance_status" do
      description <<~TEXT
      The service's maintenance status. Evidence of active maintenance may
      include regular commits and issue resolutions in a GitHub repository, activity
      in community and support forums.
      TEXT
    end

    value "programmingLanguages", value: "programming_languages" do
      description <<~TEXT
      Primary programming languages or languages used in the service's source
      code.
      TEXT
    end

    value "programmingLanguageOther", value: "programming_language_other" do
      description <<~TEXT
      Records the primary programming language if "other" is selected in field 081
      TEXT
    end

    value "integrations", value: "integrations" do
      description <<~TEXT
      List of tools and services with which the tool can readily exchange
      information unidirectionally or bidirectionally.
      TEXT
    end

    value "integrationOther", value: "integration_other" do
      description <<~TEXT
      Records the supported integrations and compatibility if "other" is selected in field 083
      TEXT
    end

    value "licenses", value: "licenses" do
      description <<~TEXT
      Type of code license attached to the tool's primary source code repository.
      TEXT
    end

    value "licenseOther", value: "license_other" do
      description <<~TEXT
      Records the code license if "other" is selected in field 084
      TEXT
    end

    value "contentLicenses", value: "content_licenses" do
      description <<~TEXT
      For services that publish content, a list of licenses used, required,
      or supported by the platform.
      TEXT
    end

    value "contentLicenseOther", value: "content_license_other" do
      description <<~TEXT
      Records the supported content licenses if "other" is selected in field 086
      TEXT
    end

    value "openAPIImplementation", value: "open_api_implementation" do
      description <<~TEXT
      Public availability of application programming interfaces (APIs) that
      provides developers with programmatic access to content and/or metadata.
      TEXT
    end

    value "productRoadmapImplementation", value: "product_roadmap_implementation" do
      description <<~TEXT
      Publicly available documentation outlining the priorities and progress
      for product development.
      TEXT
    end

    value "updatedAt", value: "updated_at" do
      description <<~TEXT
      Automatically generated date when information in the entry was last changed.
      TEXT
    end

    value "metadataStandards", value: "metadata_standards" do
      description <<~TEXT
      List of standards and protocols for metadata description and exchange
      that the tool or service supports.
      TEXT
    end

    value "metadataStandardOther", value: "metadata_standard_other" do
      description <<~TEXT
      Records the supported metadata standards if "other" is selected in field 094
      TEXT
    end

    value "persistentIdentifierStandards", value: "persistent_identifier_standards" do
      description <<~TEXT
      List of persistent identifiers supported by the tool or service.
      TEXT
    end

    value "persistentIdentifierStandardOther", value: "persistent_identifier_standard_other" do
      description <<~TEXT
      Records the supported persistent identifiers if "other" is selected in field 095
      TEXT
    end

    value "authenticationStandards", value: "authentication_standards" do
      description <<~TEXT
      Authentication protocols supported by the tool or service.
      TEXT
    end

    value "authenticationStandardOther", value: "authentication_standard_other" do
      description <<~TEXT
      Records the supported authentication standards if "other" is selected in field 096
      TEXT
    end

    value "boardMembersURL", value: "board_members_url" do
      description <<~TEXT
      Link to a list of the organization's current board members.
      TEXT
    end

    value "securityStandards", value: "security_standards" do
      description <<~TEXT
      Information technology security standards in active use by the service.
      TEXT
    end

    value "securityStandardOther", value: "security_standard_other" do
      description <<~TEXT
      Records the supported security standards if "other" is selected in field 098
      TEXT
    end

    value "scoss", value: "scoss" do
      description <<~TEXT
      Participation in the Global Sustainability Coalition for Open Science
      Services (SCOSS).
      TEXT
    end

    value "boardLevel", value: "board_level" do
      description <<~TEXT
      Indication of whether the governing body is affiliated with the provider
      or the service.
      TEXT
    end

    value "boardLevelOther", value: "board_level_other" do
      description <<~TEXT
      Records the board level if "other" is selected in field 100
      TEXT
    end

    value "codeLicenseImplementation", value: "code_license_implementation" do
      description <<~TEXT
      Indication of whether the service applies a standard open software
      license to its primary source code.
      TEXT
    end

    value "membershipProgramURL", value: "membership_program_url" do
      description <<~TEXT
      Public link to a list of current members and/or information about membership.
      TEXT
    end

    value "bylawsImplementation", value: "bylaws_implementation" do
      description <<~TEXT
      Implementation status of the organization's bylaws.
      TEXT
    end

    value "publication", value: "publication" do
      description <<~TEXT
      The publication status (visibility) of the entry.
      TEXT
    end

    value "publishedAt", value: "published_at" do
      description <<~TEXT
      The date on which the entry was first made public.
      TEXT
    end

    value "preservationStandards", value: "preservation_standards" do
      description <<~TEXT
      Preservation standards supported or used by the service.
      TEXT
    end

    value "preservationStandardOther", value: "preservation_standard_other" do
      description <<~TEXT
      Records the supported preservation standards if "other" is selected in field 112
      TEXT
    end

    value "metricsStandards", value: "metrics_standards" do
      description <<~TEXT
      Standards supported or used by the service that pertain to the collection
      of usage or other metrics.
      TEXT
    end

    value "metricsStandardOther", value: "metrics_standard_other" do
      description <<~TEXT
      Records the supported metrics standards if "other" is selected in field 113
      TEXT
    end

    value "financialNumbersPublishability", value: "financial_numbers_publishability" do
      description <<~TEXT
      Indication of whether the respondent gives permission for financial
      numbers to be published.
      TEXT
    end

    value "fiscalHost", value: "fiscal_host" do
      description <<~TEXT
      The legally registered organisation that holds money on behalf of the solution.
      TEXT
    end

    value "domainRelevances", value: "domain_relevances" do
      description <<~TEXT
      The research domain or domains that most closely reflect the focus of the infrastructure.
      TEXT
    end

    value "accessConditions", value: "access_conditions" do
      description <<~TEXT
      Conditions under which users may access, acquire, or use a data resource.
      TEXT
    end

    value "accessConditionOther", value: "access_condition_other" do
      description <<~TEXT
      Records the access condition if "other" is selected in field 120
      TEXT
    end

    value "registries", value: "registries" do
      description <<~TEXT
      Identifiers from other registries, such as re3data, FAIRSharing
      TEXT
    end

    value "registryFreeInput", value: "registry_free_input" do
      description <<~TEXT
      Free input value that is imported and exported via EOI
      TEXT
    end

    value "revenueSources", value: "revenue_sources" do
      description <<~TEXT
      Sources of financial and other support that contribute to the infrastructure's operations, research and development, and other activities.
      TEXT
    end

    value "revenueSourceOther", value: "revenue_source_other" do
      description <<~TEXT
      Records the revenue source if "other" is selected in field 122
      TEXT
    end

    value "statusCertifications", value: "status_certifications" do
      description <<~TEXT
      Certifications, seals, or other formal recognition of the infrastructure's adherence to community standards or best practices.
      TEXT
    end

    value "bylaws", value: "bylaws" do
      description <<~TEXT
      Actual implementation property for Bylaws or Other Governance Documentation
      TEXT
    end

    value "codeLicense", value: "code_license" do
      description <<~TEXT
      Actual implementation property for Code License Details
      TEXT
    end

    value "codeOfConduct", value: "code_of_conduct" do
      description <<~TEXT
      Actual implementation property for Code of conduct
      TEXT
    end

    value "codeRepository", value: "code_repository" do
      description <<~TEXT
      Actual implementation property for Open Code Repository
      TEXT
    end

    value "communityEngagement", value: "community_engagement" do
      description <<~TEXT
      Actual implementation property for Organizational Commitment to Community Engagement
      TEXT
    end

    value "contributionPathways", value: "contribution_pathways" do
      description <<~TEXT
      Actual implementation property for Contribution pathways
      TEXT
    end

    value "equityAndInclusion", value: "equity_and_inclusion" do
      description <<~TEXT
      Actual implementation property for Commitment to Equity and Inclusion
      TEXT
    end

    value "governanceRecords", value: "governance_records" do
      description <<~TEXT
      Actual implementation property for Governance records
      TEXT
    end

    value "governanceStructure", value: "governance_structure" do
      description <<~TEXT
      Actual implementation property for Governance Structure and Processes
      TEXT
    end

    value "openAPI", value: "open_api" do
      description <<~TEXT
      Actual implementation property for Open API
      TEXT
    end

    value "openData", value: "open_data" do
      description <<~TEXT
      Actual implementation property for Open data
      TEXT
    end

    value "pricing", value: "pricing" do
      description <<~TEXT
      Actual implementation property for Transparent Pricing and Cost Expectations
      TEXT
    end

    value "privacyPolicy", value: "privacy_policy" do
      description <<~TEXT
      Actual implementation property for Privacy policy
      TEXT
    end

    value "productRoadmap", value: "product_roadmap" do
      description <<~TEXT
      Actual implementation property for Open Product Roadmap
      TEXT
    end

    value "userDocumentation", value: "user_documentation" do
      description <<~TEXT
      Actual implementation property for User documentation
      TEXT
    end

    value "webAccessibility", value: "web_accessibility" do
      description <<~TEXT
      Actual implementation property for Web accessibility
      TEXT
    end

    value "webAccessibilityApplicabilities", value: "web_accessibility_applicabilities" do
      description <<~TEXT
      Indication of whether the web accessibility statement applies solely
      to a service or provider's website or to the tool itself.
      TEXT
    end
  end
end
