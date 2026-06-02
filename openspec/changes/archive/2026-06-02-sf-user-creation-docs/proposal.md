# Proposal: sf-user-creation-docs

## Intent

Create a comprehensive, single-file administrative guide for Salesforce user creation in an Enterprise Edition environment. This guide will standardize the onboarding process, prevent security misconfigurations, and establish clear conventions for usernames and OKTA-based SSO integration, reducing technical debt and support tickets.

## Scope

### In Scope
- Single Markdown guide (`docs/user-creation-guide.md`) with progressive disclosure.
- Pre-creation and post-creation checklists.
- Clear documentation of required fields, profile/permission models, and role hierarchy.
- Enforced username convention: `firstname.lastname@ulabsystems.com`.
- Security settings with a focus on OKTA SSO integration (native MFA omitted).

### Out of Scope
- Documentation of the User Approval Workflow (explicitly deferred).
- Multi-file documentation structures.
- User deactivation or modification processes.

## Capabilities

### New Capabilities
- `sf-user-creation`: Covers the full admin guide for creating Salesforce users on Enterprise org with OKTA SSO.

### Modified Capabilities
- None

## Approach

We will create a single comprehensive guide following the cognitive-doc-design pattern. The document will lead with actionable runbooks (pre/post-creation checklists) and follow with context/details. It will explicitly warn against common pitfalls (e.g., wrong profile assignment, role hierarchy ignored) and reference the required OKTA SSO setup instead of native Salesforce MFA.

## Affected Areas

| Area | Impact | Description |
|------|--------|-------------|
| `docs/user-creation-guide.md` | New | Core deliverable containing checklists and conceptual details |
| `openspec/specs/sf-user-creation/spec.md` | New | Technical spec defining the documentation requirements |

## Risks

| Risk | Likelihood | Mitigation |
|------|------------|------------|
| Wrong profile assigned | High | Document explicit profiles and warn against cloning |
| Username convention ignored | High | Prominently feature `firstname.lastname@ulabsystems.com` rule |
| Guide becomes outdated | Medium | Avoid hardcoding specific Salesforce UI click paths |

## Rollback Plan

If the documentation structure or content is rejected or found inaccurate, the change can be reverted by deleting `docs/user-creation-guide.md` and dropping the related spec. Since this is a greenfield documentation project with no existing dependencies, rollback has zero impact on production systems.

## Dependencies

- OKTA SSO integration must be the established login method (as per user confirmation).
- Target audience: Salesforce Administrators with basic platform understanding.
- Admin prerequisites: Must have "Manage Users" permission in Salesforce and OKTA admin access.

## Success Criteria

- [ ] `docs/user-creation-guide.md` is created and contains all relevant sections (excluding Governance).
- [ ] Username convention is explicitly stated as `firstname.lastname@ulabsystems.com`.
- [ ] Security section correctly defers to OKTA for SSO/MFA instead of native Salesforce MFA.
- [ ] Pre-creation and post-creation checklists are clearly formatted and actionable.
