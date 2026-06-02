# Design: Salesforce User Creation Documentation

## Technical Approach

Single-file Markdown guide (`docs/user-creation-guide.md`) using cognitive-doc-design progressive disclosure. The document leads with a quick-start checklist, then expands into field reference tables, profile-permission mappings, and SSO integration — matching every spec requirement. Structure maps 1:1 to the admin execution flow: gather info → create record → configure auth → assign permissions → verify.

> **Org context**: The org has **427 total users, 128 active (33%)**. This guide covers creation of new active users only; inactive and system/integration users are out of scope.

> **Data source**: All profile, permission set, role, and user data referenced in this design was derived from `docs/sf-users-analysis.md`. That file is the source of truth for any profile→PS mapping or uAssistant rule in this guide.

## Architecture Decisions

| # | Decision | Alternatives Considered | Rationale |
|---|----------|------------------------|-----------|
| 1 | **Single file** over multi-file | Multi-doc (9 files), pure runbook | One file = one review target, printable SOP, lower nav overhead. Upgrade path to multi-file preserved via clear section anchors. |
| 2 | **Quick-start checklist at top** | Narrative intro first | Cognitive-doc-design: lead with action, context after. Admins executing daily need the checklist, not the explanation. |
| 3 | **Tables for field references** | Prose descriptions, YAML blocks | Recognition > recall. Tables are scannable, sortable, and diff-friendly in Markdown. |
| 4 | **Conditional callout blocks** for uAssistant | Inline prose, footnotes | `> **Conditional**` blockquote pattern visually separates the role-based checkbox rule (trigger: Role starts with "uAssist", applies across multiple profiles). Prevents admins from blindly checking fields. |
| 5 | **Profile→Permission Set mapping table** | Nested lists, separate doc | Table with profile column + 6 permission set rows. Extensible when new profiles are added. |
| 6 | **OKTA section replaces password section** | Both OKTA + password sections | Spec mandates OKTA-only. Including password steps would contradict the SSO requirement and create confusion. |
| 7 | **No Salesforce UI click paths** | Step-by-step screenshots | UI changes 3x/year. Field names are stable; navigation paths are not. Guide references field names and Setup menu labels only. |

## Document Flow

```
┌─────────────────────────────────────────────┐
│  1. Overview (audience, scope, prereqs)      │
├─────────────────────────────────────────────┤
│  2. Quick-Start Checklist (pre-creation)     │  ← Lead with action
│     □ License available?                     │
│     □ Profile identified?                    │
│     □ Role hierarchy slot confirmed?         │
│     □ OKTA account ready?                    │
│     □ Manager confirmed in Salesforce?       │
├─────────────────────────────────────────────┤
│  3. User Record Fields Reference             │  ← Two tables:
│     3.1 Left Column (identity/org fields)    │     required vs optional
│     3.2 Right Column (system/feature flags)  │
├─────────────────────────────────────────────┤
│  4. Profile & Permission Model               │
│     4.1 Profile selection rules              │
│     4.2 Profile → Permission Set mapping     │
│     4.3 uAssistant conditional rule          │  ← Callout block
├─────────────────────────────────────────────┤
│  5. Role Hierarchy                           │
│     5.1 Assignment rules                     │
│     5.2 OWD interaction warning              │
├─────────────────────────────────────────────┤
│  6. SSO & Authentication (OKTA)              │
│     6.1 Federation ID setup                  │
│     6.2 No-password mandate                  │
├─────────────────────────────────────────────┤
│  7. Post-Creation Checklist                  │  ← Second actionable block
│     □ Permission Sets assigned (6 for uAssist)│
│     □ OKTA login verified                    │
│     □ Email delivery confirmed               │
│     □ Record visibility validated             │
│     □ uAssistant checkbox confirmed (if applicable) │
├─────────────────────────────────────────────┤
│  8. Governance & Traceability                │
│     8.1 Request documentation (Jira ref)     │
│     8.2 Username change management           │
├─────────────────────────────────────────────┤
│  9. Troubleshooting                          │
│     Common errors table                      │
└─────────────────────────────────────────────┘
```

## File Changes

| File | Action | Description |
|------|--------|-------------|
| `docs/user-creation-guide.md` | Create | Single-file admin guide — the only deliverable |

## Content Design: Key Structures

### Field Reference Table (Section 3)

Two tables mirroring the Salesforce record layout (left/right columns). Each table row:

| Field | Required | Format / Default | Example |
|-------|----------|-------------------|---------|
| Name | MUST | First + Last | Paulette Tumbaco |
| Alias | MUST | 1st letter + lastname, max 8 | `ptumb` |
| Username | MUST | `firstname.lastname@ulabsystems.com` | `paulette.tumbaco@ulabsystems.com` |
| ... | ... | ... | ... |

Right-column table includes boolean flags with default values and the **conditional rule** for uAssistant.

### Profile-Permission Set Mapping (Section 4.2)

| Profile | Active Users | Default Permission Sets | Permission Set Groups |
|---------|-------------|------------------------|----------------------|
| `uLab uAssist Team` | 25 | Profile-linked PS, `Dot_Basic_Permission`, `Dot_Compliance_Light`, `uAssistant_Assignment`, `Encrypted_Field_Access`, `Chat_Functionality_Access` | `PSG for Profile uLab uAssist Team` |
| `uLab Sales Manager` | 13 | Profile-linked PS, `DocuSign_User`, `Pardot`, `Update_Agreement_Fields`, `View_Marketing_Rewards_Associations`, `SFMaps`, `Patient_Name_Mask`, `Read_access_on_New_Feature_Associations` | — |
| `MFG DC Basic Profile` | 13 | Profile-linked PS, `SFMapsPlatformIntegrationUser` | — |
| `MFG CRB Profile` | 11 | Profile-linked PS, `Dot_Basic_Permission`, `Dot_Compliance_Light`, `CRB_Permission` | — |
| `System Administrator` / `uLab SysAdmin` | 11 / 6 | Profile-linked PS only (all additional PS are per-user) | — |
| `Dot Compliance Basic Profile` | 28 | Profile-linked PS, `Dot_Basic_Permission`, `Dot_Compliance_Light` | `Dot C Basic-Light` (subset) |

Extensible: new rows per profile as documentation grows. Source of truth: `docs/sf-users-analysis.md`.

### uAssistant Conditional Rule (Section 4.3)

Rendered as a blockquote callout:

> **Conditional**: Check `uAssistant__c` ONLY when the user's Role starts with "uAssist" (e.g., uAssist Technician, uAssist Treatment Planner, uAssist Team Lead, uAssist Manager). This rule applies across multiple profiles — not limited to a single profile. All other roles: leave unchecked.

### Checklists (Sections 2, 7)

Markdown checkboxes (`- [ ]`) for both pre- and post-creation. These are execution-time checklists, not informational lists.

## Testing Strategy

| Layer | What to Test | Approach |
|-------|-------------|----------|
| Content review | Field accuracy against real org | Admin dry-run in sandbox |
| Structure review | Progressive disclosure, scannability | Peer review with cognitive-doc-design checklist |
| Spec compliance | Every MUST/SHALL from spec.md covered | Section-to-requirement traceability check |

No automated testing — pure documentation project.

## Migration / Rollout

No migration required. Greenfield documentation. Rollback = delete `docs/user-creation-guide.md`.

## Open Questions

- [x] Are there additional profiles beyond `uLab uAssist Team` that need profile→permission set mappings documented now? **Resolved**: Yes — top 5 profiles by active users are now included in the Section 4.2 mapping table, sourced from `docs/sf-users-analysis.md`.
- [x] Should the Troubleshooting section (Section 9) include OKTA-side errors, or only Salesforce-side? **Resolved**: Salesforce-side only, per spec scope. OKTA errors are outside the guide's scope (no OKTA admin steps documented here).
