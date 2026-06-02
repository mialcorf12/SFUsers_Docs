# sf-user-creation Specification

## Purpose

Defines the requirements for the Salesforce Enterprise Edition user creation documentation, focusing on OKTA SSO integration, least-privilege profile assignment, and strict username conventions.

## Requirements

### Requirement: Pre-Creation Readiness

The guide MUST require administrators to verify licenses, roles, and permissions before initiating user creation.

#### Scenario: Verify prerequisites
- GIVEN an admin receives a user creation request
- WHEN they start the pre-creation checklist
- THEN they MUST confirm license availability
- AND they MUST identify the role hierarchy slot and base profile

### Requirement: User Record Fields

The guide MUST enforce specific formats and validations for required user record fields.

#### Scenario: Enforce username convention
- GIVEN the admin is filling out the user record
- WHEN entering the username
- THEN the username MUST match the `firstname.lastname@ulabsystems.com` format
- AND the Alias MUST follow the pattern: first letter of first name + full last name, max 8 chars (e.g. `ptumb` for Paulette Tumbaco)
- AND the Alias MUST be unique across the org

> **Note — Angela Aligner exception**: Users with `@angelaligner.com` usernames are part of a separate sub-org (Angela Aligner) and operate under a different domain convention. This exception is documented and known. These users are **out of scope** for this guide; do not apply the `@ulabsystems.com` convention to them.

#### Scenario: Organizational fields
- GIVEN the admin is filling out the user record
- WHEN entering organizational data
- THEN Company, Department, Division, Title, and Manager MUST be filled
- AND the Manager field MUST reference the user's direct manager in Salesforce

#### Scenario: Localized settings
- GIVEN the new user is based in a specific region
- WHEN setting regional fields
- THEN Time Zone, Locale, Language, and Email Encoding MUST match the user's physical location
- AND Nickname and Title SHOULD be filled

### Requirement: Profile and Permissions

The guide MUST enforce the least-privilege principle for profile selection and utilize Permission Sets for entitlements. Each profile has a defined default set of Permission Sets that MUST be assigned post-creation.

#### Scenario: Base profile assignment
- GIVEN the admin selects a profile
- WHEN the user does not have explicit approval
- THEN the admin MUST NOT assign the System Administrator profile
- AND MUST NOT clone the System Administrator profile

#### Scenario: Default Permission Sets for uLab uAssist Team profile
- GIVEN the user is assigned the `uLab uAssist Team` profile
- WHEN the admin assigns post-creation permissions
- THEN the admin MUST assign all 6 default Permission Sets:
  - Profile-linked companion Permission Set (auto-assigned by Salesforce)
  - `Dot_Basic_Permission`
  - `Dot_Compliance_Light`
  - `uAssistant_Assignment`
  - `Encrypted_Field_Access`
  - `Chat_Functionality_Access`
- AND the admin MUST assign the `PSG for Profile uLab uAssist Team` Permission Set Group

#### Scenario: uAssistant field activation
- GIVEN the user's assigned Role starts with "uAssist" (e.g., uAssist Technician, uAssist Treatment Planner, uAssist Team Lead, uAssist Manager)
- WHEN completing the user record
- THEN the admin MUST check the `uAssistant__c` field on the user record
- AND this rule applies regardless of which profile the user holds (confirmed across `uLab uAssist Team`, `uLab uAssist Lead & Sr. Trainer`, `MFG CRB Profile`, `uAssist CRB Team`, and others)
- AND users whose Role does NOT start with "uAssist" MUST NOT have this field checked, except as explicitly approved by a system administrator

#### Scenario: Additive permissions
- GIVEN the user needs specific system capabilities beyond the profile defaults
- WHEN assigning additional permissions
- THEN the admin MAY assign additional Permission Sets or Permission Set Groups post-creation

### Requirement: Role Hierarchy

The guide MUST require role assignment that accurately reflects organizational structure without compromising data visibility.

#### Scenario: Assign appropriate role
- GIVEN the admin is creating the user
- WHEN selecting the role
- THEN the admin MUST assign a role before saving
- AND the role MUST match the organizational position
- AND MUST NOT grant unintended record visibility

### Requirement: SSO and Authentication

The guide MUST mandate OKTA SSO configuration and prohibit native Salesforce password generation.

#### Scenario: OKTA integration setup
- GIVEN the organization uses OKTA for SSO
- WHEN configuring user authentication
- THEN the admin MUST enable the Single Sign-On setting
- AND the Federation ID MUST match the user's OKTA identifier
- AND the admin MUST NOT set a Salesforce password

### Requirement: Post-Creation Verification

The guide MUST include a checklist to validate the user's access, permissions, and visibility.

#### Scenario: Post-creation checks
- GIVEN the user record has been saved
- WHEN the admin executes the post-creation checklist
- THEN they MUST verify OKTA login capability
- AND they MUST confirm active email delivery
- AND they MUST validate profile access and record visibility with the user's manager
- AND they MUST assign the identified Permission Sets

### Requirement: Governance

The guide MUST require traceability for all user creation actions and subsequent username modifications.

#### Scenario: Documenting creation request
- GIVEN the admin creates a new user
- WHEN the process is complete
- THEN the admin MUST document the request reference (e.g., Jira ticket)

#### Scenario: Modifying a username
- GIVEN an existing user requires a username change
- WHEN the admin receives the request
- THEN the admin MUST route the request through formal change management

#### Scenario: Prevent placeholder and test user accounts
- GIVEN the admin is about to save a new user record
- WHEN reviewing the First Name, Last Name, and Username fields
- THEN the admin MUST verify that none of these fields contain placeholder patterns such as "Test", "TBD", "Do Not", "Temp", or similar
- AND the admin MUST NOT activate any user with a placeholder username pattern
- AND if a test account was created for setup purposes, it MUST be deactivated immediately after use and flagged for review
