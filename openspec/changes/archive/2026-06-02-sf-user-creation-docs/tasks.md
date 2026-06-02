# Tasks: Salesforce User Creation Documentation

## Review Workload Forecast

| Field | Value |
|-------|-------|
| Estimated changed lines | ~250 |
| 400-line budget risk | Low |
| Chained PRs recommended | No |
| Suggested split | Single PR |
| Delivery strategy | ask-on-risk |
| Chain strategy | pending |

Decision needed before apply: No
Chained PRs recommended: No
Chain strategy: pending
400-line budget risk: Low

### Suggested Work Units

| Unit | Goal | Likely PR | Notes |
|------|------|-----------|-------|
| A – Scaffolding + Overview | Create file, front-matter, Overview section | PR 1 (sole PR) | Sets section anchors for the whole doc |
| B – Checklists + Fields | Pre-creation checklist, User Record Fields tables | PR 1 (sole PR) | High spec-coverage area; two structured tables |
| C – Profile/Permission + Role + SSO | Sections 4–6 | PR 1 (sole PR) | Mapping table, conditional callout, OWD warning |
| D – Post-creation + Governance + Troubleshooting | Sections 7–9 | PR 1 (sole PR) | Completes all spec requirements |

---

## Phase 1: Scaffolding

- [x] 1.1 Create `docs/user-creation-guide.md` with top-level title `# Salesforce User Creation Guide`, a front-matter comment block (audience, version, last-updated placeholder), and a Markdown table of contents linking to all 9 section anchors (Sections 1–9 from design.md).
- [x] 1.2 Add **Section 1 — Overview**: state the target audience (Salesforce Administrators), org context (Enterprise Edition, OKTA SSO), explicit scope (`@ulabsystems.com` users only; `@angelaligner.com` users explicitly out of scope), and three prerequisite bullets (Manage Users permission, OKTA admin access, Jira request in hand).

---

## Phase 2: Core Content

- [x] 2.1 Add **Section 2 — Quick-Start Checklist (Pre-Creation)**: minimum 5 `- [ ]` checkboxes verifying: (a) license availability, (b) profile identified using least-privilege rules, (c) role hierarchy slot confirmed, (d) OKTA account ready and Federation ID known, (e) manager record confirmed in Salesforce — satisfies REQ: Pre-Creation Readiness.
- [x] 2.2 Add **Section 3.1 — User Record Fields (Left Column — Identity & Org Fields)**: Markdown table with columns `Field | Required | Format / Default | Example` covering all identity/org fields from design.md: Name, Alias (rule: first letter of first name + full last name, max 8 chars, unique), Email, Username (`firstname.lastname@ulabsystems.com`), Nickname, Title, Company, Department, Division, Address, Time Zone, Locale, Language, Currency, Delegated Approver, Manager — satisfies REQ: User Record Fields (username, alias, org fields, locale).
- [x] 2.3 Add **Section 3.2 — User Record Fields (Right Column — System & Feature Flags)**: Markdown table covering: Role, User License, Profile, Active flag, Marketing User, Offline User, Flow User, Service Cloud User, Mobile Push, Load Lightning Pages While Scrolling, and the `uAssistant__c` field (include a `*` note: "See Section 4.3 for assignment rule") — satisfies REQ: User Record Fields (system/feature flags).
- [x] 2.4 Add **Section 4.1 — Profile Selection Rules**: prose + bullet list enforcing least-privilege principle; explicit MUST NOT: assign or clone the System Administrator profile without explicit approval; reference the 6 documented profiles; instruct admins to match the user's job function to the closest-fitting standard profile.
- [x] 2.5 Add **Section 4.2 — Profile → Permission Set Mapping Table**: table with columns `Profile | Active Users | Default Permission Sets | Permission Set Groups` covering all 6 profiles from design.md: `uLab uAssist Team`, `uLab Sales Manager`, `MFG DC Basic Profile`, `MFG CRB Profile`, `System Administrator / uLab SysAdmin`, `Dot Compliance Basic Profile` — satisfies REQ: Profile and Permissions (default PS, uAssistant).
- [x] 2.6 Add **Section 4.3 — uAssistant Conditional Rule**: render as a `> **Conditional**:` blockquote callout with exact trigger: Role starts with "uAssist" → check `uAssistant__c`; list example roles (uAssist Technician, uAssist Treatment Planner, uAssist Team Lead, uAssist Manager); state rule applies across ALL profiles, not a single one; add explicit MUST NOT: check `uAssistant__c` for any other role — satisfies REQ: uAssistant field activation.
- [x] 2.7 Add **Section 5 — Role Hierarchy**: assignment rules (MUST assign role before saving; role MUST match org position; role MUST NOT grant unintended record visibility); add an `> **Warning**:` blockquote explaining OWD (Org-Wide Defaults) interaction — higher roles inherit record visibility from lower roles — satisfies REQ: Role Hierarchy.
- [x] 2.8 Add **Section 6 — SSO & Authentication (OKTA)**: subsection 6.1 Federation ID setup (field name, where to enter it, that it MUST match the user's OKTA identifier exactly); subsection 6.2 No-Password Mandate (`> **MUST NOT**:` callout — admin MUST NOT set a Salesforce password; OKTA is the sole auth provider) — satisfies REQ: SSO and Authentication (OKTA, Federation ID, no password).

---

## Phase 3: Checklists & Operational Content

- [x] 3.1 Add **Section 7 — Post-Creation Checklist**: minimum 5 `- [ ]` checkboxes: (a) Permission Sets assigned per Section 4.2 mapping (note: 6 PS + 1 PSG for uAssist Team), (b) OKTA login verified — user can authenticate via SSO, (c) Email delivery confirmed — welcome email received, (d) Record visibility validated with user's manager, (e) `uAssistant__c` confirmed if role starts with "uAssist" — satisfies REQ: Post-Creation Verification.
- [x] 3.2 Add **Section 8 — Governance & Traceability**: subsection 8.1 Request documentation — admin MUST record the Jira ticket number in the user record or associated case; subsection 8.2 Username change management — changes MUST go through formal change management process; subsection 8.3 Test/Placeholder Name Guard — `> **MUST NOT**:` callout listing forbidden patterns (Test, TBD, Do Not, Temp) in First Name, Last Name, and Username; note that test accounts created for setup purposes MUST be deactivated immediately after use and flagged for review — satisfies REQ: Governance.
- [x] 3.3 Add **Section 9 — Troubleshooting**: Markdown table with columns `Error / Symptom | Likely Cause | Resolution` covering at minimum: duplicate username error, duplicate alias error, SSO/OKTA login failure (Federation ID mismatch), missing record visibility after creation (role not assigned), uAssistant feature not visible (field not checked or PS not assigned), permission set not appearing (license mismatch).

---

## Phase 4: Spec Compliance Review

- [x] 4.1 Verify **REQ: Pre-Creation Readiness** — Section 2 checklist includes license check and role/profile identification as required steps.
- [x] 4.2 Verify **REQ: User Record Fields** — Section 3.1 table enforces `firstname.lastname@ulabsystems.com` username format and alias rule (first letter + last name, max 8 chars, unique); organizational fields (Company, Department, Division, Title, Manager) are marked MUST; locale fields (Time Zone, Locale, Language) are present.
- [x] 4.3 Verify **REQ: Profile and Permissions** — Section 4.1 states MUST NOT clone SysAdmin; Section 4.2 table lists all 6 profiles with their default Permission Sets; Section 4.3 callout correctly triggers on Role prefix "uAssist" across all profiles.
- [x] 4.4 Verify **REQ: Role Hierarchy** — Section 5 includes MUST assign role before saving and OWD interaction warning.
- [x] 4.5 Verify **REQ: SSO and Authentication** — Section 6 mandates OKTA Federation ID and explicitly prohibits native Salesforce password setup.
- [x] 4.6 Verify **REQ: Post-Creation Verification** — Section 7 checklist covers OKTA login, email delivery, record visibility, and Permission Set assignment.
- [x] 4.7 Verify **REQ: Governance** — Section 8 covers Jira reference, username change management, and test/placeholder name guard with forbidden patterns listed.
- [x] 4.8 Final scan: confirm no UI click paths (Setup menu navigation text is acceptable; step-by-step click sequences are not); confirm `@angelaligner.com` exception is documented in Section 1 or Section 3.1; confirm Section 9 troubleshooting table has at minimum 5 rows.
