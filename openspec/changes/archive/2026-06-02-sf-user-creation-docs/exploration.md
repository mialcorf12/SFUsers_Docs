# Exploration: Salesforce User Creation Documentation

**Change**: sf-user-creation-docs
**Project**: sfusers_docs
**Date**: 2026-06-02
**Executor**: Admin-only (Enterprise Edition)

---

## Current State

This is a **greenfield documentation project**. No existing documentation, no templates, no prior guides. The workspace contains only:

- `openspec/config.yaml` — project configuration (pure docs project, no test runner)
- `openspec/specs/` — empty (no baseline specs yet)
- `openspec/changes/archive/` — empty (no completed changes)

There is no documentation to supersede or migrate. Every artifact produced by this change is net-new.

### Domain Baseline

Salesforce Enterprise Edition user creation is an **admin-only, manual process** executed through Setup → Manage Users → New User. It involves:

1. **License allocation** — User licenses are finite, org-wide. Creating a user consumes one.
2. **Profile assignment** — Mandatory; controls object-level CRUD and page layouts. Enterprise Edition uses standard + custom profiles.
3. **Role hierarchy** — Optional but significant for record sharing (OWD-dependent). Misassignment is a common security gap.
4. **Permission Sets / Permission Set Groups** — Best-practice additive model. Profiles as baseline, PSets for entitlements.
5. **Username standards** — Must be globally unique across ALL Salesforce orgs worldwide (email format enforced). Organizations need a naming convention or they create technical debt immediately.
6. **Locale / timezone / language** — Affects data display (dates, numbers, currency). Misconfiguration causes support tickets.
7. **Email verification and activation** — New users receive a "Set Password" email. If this bounces or is filtered, the account is inaccessible.
8. **Login hours and IP restrictions** — Profile-level settings; often overlooked at user creation but are a security risk if not planned.
9. **Sharing model awareness** — OWD settings determine what new users can see immediately after creation; role placement changes this radically.
10. **Governance** — Who approves new user requests? Is there a request/approval workflow? Especially important in regulated industries.

---

## Affected Areas

This is a docs-only project. "Affected areas" maps to document files that need to exist:

| Document | Reason |
|----------|--------|
| `docs/user-creation-guide.md` (or split files) | Core deliverable |
| `docs/pre-creation-checklist.md` | Operational runbook |
| `docs/post-creation-checklist.md` | Operational runbook |
| `openspec/specs/` | Delta specs for this change |

---

## Approaches

### Option A — Single Comprehensive Guide

One Markdown file covering all topics end-to-end, organized with progressive disclosure (overview → steps → details → checklists).

**Pros:**
- Single source of truth — no navigation between files
- Easier to maintain (one file to update)
- Printable / shareable as a single artifact
- Low cognitive overhead for new admins

**Cons:**
- Can become long (cognitive load risk if not structured well)
- Harder to link a reviewer to a specific section
- All topics at the same depth — no tiered "quick start vs deep dive"

**Effort:** Low

---

### Option B — Multi-Document Structure

A directory with an `overview.md` entry point and separate per-topic files:
- `overview.md`
- `01-prerequisites.md`
- `02-required-fields.md`
- `03-profile-permission-model.md`
- `04-role-hierarchy.md`
- `05-security-settings.md`
- `06-naming-conventions.md`
- `07-locale-settings.md`
- `08-post-creation.md`
- `09-governance.md`

**Pros:**
- Each document is focused and scannable
- Easy to link to a specific topic
- Scalable — future topics (e.g., user deactivation) slot in cleanly
- Supports different audiences (security team reads section 5, HR reads section 9)

**Cons:**
- Requires navigation overhead (admins must know which file to open)
- Risk of duplication if cross-references are not maintained
- Higher initial authoring effort

**Effort:** Medium

---

### Option C — Runbook / Checklist Format

A step-by-step operational doc designed for execution, not learning:
- Each step is actionable
- Checkboxes for completion tracking
- Minimal explanation — just what to do and where to click
- Separate from any conceptual explanation

**Pros:**
- Fastest for day-to-day admin execution
- Reduces errors through forced step sequencing
- Works well as a printed SOP (Standard Operating Procedure)

**Cons:**
- No context for WHY — admins can follow steps without understanding consequences
- Does NOT teach new admins; just guides current ones
- Brittle when Salesforce changes UI labels or navigation

**Effort:** Low

---

## Recommendation

**Option B (Multi-Document Structure), with Option C embedded as checklists inside Option A as a transitional step.**

More specifically: **start with Option A** (a single well-structured guide) and **embed runbook checklists within it** using the cognitive-doc-design pattern (lead with action, then context, then references). This gives:

- A single navigable document for day-to-day admin use
- Progressive disclosure: quick-path checklist at the top, details below
- Embedded pre/post checklists as scannable tables
- A clear upgrade path to Option B if the documentation grows beyond one doc

**Rationale aligned to cognitive-doc-design principles:**
- **Recognition over recall**: checklists and tables beat prose
- **Progressive disclosure**: happy path first, edge cases last
- **Lead with the answer**: pre-creation checklist before conceptual background
- **Review empathy**: one file is easier to review and approve than nine

**Document structure (Option A with embedded checklists):**

```
docs/
  user-creation-guide.md        ← main deliverable
```

**Sections inside `user-creation-guide.md`:**

```
1. Overview (one paragraph: purpose, audience, when to use this guide)
2. Pre-Creation Checklist (table: license availability, profile readiness, role slot confirmed, approvals)
3. Required Fields Reference (table: field, type, valid values, notes)
4. Profile and Permission Model
   4.1 Profiles vs Permission Sets in Enterprise Edition
   4.2 Permission Set Groups
   4.3 Assignment best practices
5. Role Hierarchy Assignment
   5.1 Why it matters (OWD interaction)
   5.2 How to assign correctly
6. Username and Naming Conventions
   6.1 Global uniqueness constraint
   6.2 Recommended naming pattern (org-specific)
   6.3 Email ≠ Username distinction
7. Locale, Language, and Timezone Settings
   7.1 Standard settings by region
   7.2 Common misconfiguration pitfalls
8. Security Settings
   8.1 Login hours (profile-level)
   8.2 Trusted IP ranges
   8.3 MFA requirements (Enterprise Edition)
9. Post-Creation Checklist (table: email verification, test login, record visibility check, FLS verification)
10. Governance and Approval Workflow
    10.1 Who can request a new user
    10.2 Recommended approval process
    10.3 Audit trail considerations
11. Troubleshooting (common errors: duplicate username, license exhausted, email not received)
```

---

## Risks

### Documentation Gaps → Operational Risk

| Risk | Impact | Likelihood |
|------|--------|-----------|
| Username not following org convention | Technical debt, future migration pain | High |
| Wrong profile assigned | Over-permissioned user, security audit failure | High |
| Role hierarchy ignored | User cannot see records, or sees too many | High |
| Email address not unique / verified | Account inaccessible from day one | Medium |
| Locale/timezone misconfigured | Support tickets, data display errors | Medium |
| No governance documented | Ad-hoc user creation, compliance risk | Medium |
| Login hours / IP restrictions not documented | Security gap in regulated environments | Medium |
| MFA not documented | Non-compliance with Salesforce's MFA enforcement policy | High |

### Documentation Accuracy Risk

- Salesforce UI navigation paths change between releases (3x/year). The guide must avoid hard-coded "click here" navigation strings or use version-neutral language.
- Enterprise Edition features differ from Developer/Unlimited. The guide must explicitly scope to Enterprise.
- Profile cloning is a common shortcut with security implications — the guide must explicitly warn against it.

### Incompleteness Risk

- A guide that covers Steps 1-8 but omits post-creation verification (Step 9) leads to silent failures (accounts created but not usable).
- A guide without the governance section will be bypassed immediately — admins need authority context, not just technical steps.

---

## Ready for Proposal

**Yes.**

The domain is well-understood, the scope is bounded, the format decision is clear, and the greenfield nature eliminates migration concerns. The proposal phase should:

1. Confirm the single-file vs multi-file decision with the stakeholder
2. Define the specific username naming convention for the org (this is org-specific — cannot be authored without that input)
3. Confirm whether MFA enforcement is already active in this org (affects Section 8 depth)
4. Confirm whether an approval workflow exists or needs to be designed from scratch

These four items are the only blockers before authoring begins.
