[//]: # (audience: Salesforce Administrators)
[//]: # (version: 1.0)
[//]: # (last-updated: 2026-06-02)

# Salesforce User Creation Guide

## Table of Contents

1. [Overview](#1-overview)
2. [Quick-Start Checklist (Pre-Creation)](#2-quick-start-checklist-pre-creation)
3. [User Record Fields Reference](#3-user-record-fields-reference)
   - [3.1 Left Column — Identity & Org Fields](#31-left-column--identity--org-fields)
   - [3.2 Right Column — System & Feature Flags](#32-right-column--system--feature-flags)
4. [Profile & Permission Model](#4-profile--permission-model)
   - [4.1 Profile Selection Rules](#41-profile-selection-rules)
   - [4.2 Profile → Permission Set Mapping](#42-profile--permission-set-mapping)
   - [4.3 uAssistant Conditional Rule](#43-uassistant-conditional-rule)
5. [Role Hierarchy](#5-role-hierarchy)
6. [SSO & Authentication (OKTA)](#6-sso--authentication-okta)
7. [Post-Creation Checklist](#7-post-creation-checklist)
8. [Governance & Traceability](#8-governance--traceability)
9. [Troubleshooting](#9-troubleshooting)

---

## 1. Overview

**Target audience**: Salesforce Administrators with the **Manage Users** permission in a Salesforce Enterprise Edition org.

**Org context**: uLab Systems Salesforce Enterprise Edition — OKTA SSO as the sole authentication provider. 427 total users, 128 active (33%) as of the last analysis.

**Scope — what this guide covers**:
- Creating new active users under the `@ulabsystems.com` domain.

**Scope — what this guide does NOT cover**:
- `@angelaligner.com` users — these belong to the Angela Aligner sub-org and operate under a separate domain convention. Do not apply the `@ulabsystems.com` username format to them.
- User deactivation or modification of existing users.
- The User Approval Workflow (tracked separately).

**Prerequisites** — before starting any user creation:
- You hold the **Manage Users** permission in Salesforce.
- You have **OKTA Admin access** to look up or verify Federation IDs.
- A **Jira ticket or equivalent request** is in hand and traceable to the creation action.

---

## 2. Quick-Start Checklist (Pre-Creation)

Complete every item before opening the New User form in Salesforce.

- [ ] **License available** — the required User License type (e.g., Salesforce, Salesforce Platform) has an available seat in the org.
- [ ] **Profile identified** — the correct profile is selected following the least-privilege principle (see Section 4.1). The System Administrator profile requires explicit written approval.
- [ ] **Role hierarchy slot confirmed** — the user's role in the org chart is mapped to an existing Salesforce Role that accurately reflects their organizational position.
- [ ] **OKTA account ready** — the user's OKTA account exists and you have their exact Federation ID (typically their corporate email address).
- [ ] **Manager confirmed in Salesforce** — the user's direct manager has an active Salesforce user record that can be referenced in the Manager field.
- [ ] **Identity fields confirmed with requester** — Department, Division, Title, and full legal name are confirmed with the requesting manager or HR.

---

## 3. User Record Fields Reference

### 3.1 Left Column — Identity & Org Fields

| Field | Required | Format / Default | Example |
|-------|----------|------------------|---------|
| First Name | MUST | Text — legal first name | `Paulette` |
| Last Name | MUST | Text — legal last name | `Tumbaco` |
| Alias | MUST | First letter of first name + full last name, max 8 chars, unique across org | `ptumb` |
| Email | MUST | Corporate email address | `paulette.tumbaco@ulabsystems.com` |
| Username | MUST | `firstname.lastname@ulabsystems.com` — **no exceptions within the ulabsystems.com domain** | `paulette.tumbaco@ulabsystems.com` |
| Nickname | SHOULD | Defaults to alias — update if preferred name differs | `ptumb` |
| Title | SHOULD | Job title as confirmed with requester | `uAssist Technician` |
| Company | MUST | Always **uLab Systems** — do not vary this value | `uLab Systems` |
| Department | MUST | Business unit (confirm with requester) | `Manufacturing` |
| Division | MUST | Division within the org (confirm with requester) | `Operations` |
| Address | Optional | Street, City, State, Zip, Country per user location | — |
| Time Zone | MUST | Default: **(GMT-05:00) Ecuador Time (America/Guayaquil)** — adjust for users in a different region | `(GMT-05:00) Ecuador Time (America/Guayaquil)` |
| Locale | MUST | `English (United States)` | `English (United States)` |
| Language | MUST | `English` | `English` |
| Email Encoding | MUST | `UTF-8` — matches user's locale; do not change unless explicitly required | `UTF-8` |
| Currency | MUST | `USD - U.S. Dollar` | `USD - U.S. Dollar` |
| Delegated Approver | Optional | Another user who can approve requests on behalf of this user | — |
| Manager | MUST | The user's direct manager — must be an active Salesforce user | `Elsie Tafur` |
| Receive Approval Request Emails | Optional | Default: `Only if I am an approver` | — |

> **⚠️ Angela Aligner Exception**: Users with `@angelaligner.com` usernames are part of a separate sub-org. Do NOT apply the `firstname.lastname@ulabsystems.com` username convention to them. This guide does not cover Angela Aligner users.

### 3.2 Right Column — System & Feature Flags

| Field | Required | Default | Rule |
|-------|----------|---------|------|
| Role | MUST | — | Assign before saving. Must reflect the user's organizational position. See Section 5. |
| User License | MUST | — | Match the license to the user's profile and function (e.g., Salesforce, Salesforce Platform). |
| Profile | MUST | — | Select using least-privilege principle. See Section 4.1. |
| Active | MUST | ✅ Checked | Always check on creation. A new user must be active. |
| Marketing User | Conditional | ☐ Unchecked | Enable only for users who create or manage marketing campaigns. |
| Offline User | Conditional | ☐ Unchecked | Enable only if the user requires Salesforce Offline access. |
| Sales Anywhere User | Conditional | ☐ Unchecked | Enable only if licensed and required by the user's role. |
| Flow User | Conditional | ☐ Unchecked | Enable only if the user needs to run or trigger Flows directly. |
| Service Cloud User | Conditional | ☐ Unchecked | Enable only for users who require Service Cloud access. |
| Mobile Push Registrations | Read-only | — | Populated automatically by the mobile app. Do not set manually. |
| Accessibility Mode | Optional | ☐ Unchecked | Enable on user request for screen-reader compatibility. |
| Debug Mode | Optional | ☐ Unchecked | For developer debugging only. Leave unchecked for all standard users. |
| High-Contrast Palette on Charts | Optional | ☐ Unchecked | Enable on user request for visual accessibility. |
| Load Lightning Pages While Scrolling | Optional | ✅ Checked | Check by default for all new users — improves page load performance. |
| Allow Forecasting | Conditional | ☐ Unchecked | Enable only for users assigned a forecasting role. |
| Checkout Enabled | Conditional | ☐ Unchecked | Enable only if the user needs Commerce access. |
| No MRU Updates | Optional | ☐ Unchecked | Enable only for integration or service users that should not pollute MRU lists. |
| uAssistant * | Conditional | ☐ Unchecked | See Section 4.3 for the assignment rule. |

_* uAssistant field is the `uAssistant__c` custom field on the User object._

---

## 4. Profile & Permission Model

### 4.1 Profile Selection Rules

Profiles define the baseline permissions for a user. Follow these rules when selecting a profile:

- **MUST** apply the **least-privilege principle** — select the profile that grants only the permissions the user's job function requires.
- **MUST NOT** assign the **System Administrator** profile without **explicit written approval** from a senior administrator or manager on record.
- **MUST NOT** clone the **System Administrator** profile to create a new profile.
- Reference the six documented standard profiles (see Section 4.2) and match the user's team and function to the closest-fitting profile.
- If no standard profile fits, escalate to a senior admin before creating or modifying profiles.

### 4.2 Profile → Permission Set Mapping

After creating the user record, assign all default Permission Sets listed below for the user's profile. The **Profile-linked PS** is the auto-generated companion Permission Set that Salesforce creates for each profile — it appears as a profile-ID-prefixed entry in the user's Permission Set list and is assigned automatically.

| Profile | Active Users | Default Permission Sets | Permission Set Groups |
|---------|:-----------:|------------------------|----------------------|
| `uLab uAssist Team` | 25 | Profile-linked PS, `Dot_Basic_Permission`, `Dot_Compliance_Light`, `uAssistant_Assignment`, `Encrypted_Field_Access`, `Chat_Functionality_Access` | `PSG for Profile uLab uAssist Team` |
| `uLab Sales Manager` | 13 | Profile-linked PS, `DocuSign_User`, `Pardot`, `Update_Agreement_Fields`, `View_Marketing_Rewards_Associations`, `SFMaps`, `Patient_Name_Mask`, `Read_access_on_New_Feature_Associations` | — |
| `MFG DC Basic Profile` | 13 | Profile-linked PS, `SFMapsPlatformIntegrationUser` | — |
| `MFG CRB Profile` | 11 | Profile-linked PS, `Dot_Basic_Permission`, `Dot_Compliance_Light`, `CRB_Permission` | — |
| `System Administrator` / `uLab SysAdmin` | 11 / 6 | Profile-linked PS only — all additional Permission Sets are per-user and require **explicit approval** | — |
| `Dot Compliance Basic Profile` | 28 | Profile-linked PS, `Dot_Basic_Permission`, `Dot_Compliance_Light` | `Dot C Basic-Light` (subset of users — confirm with senior admin) |

> **Note**: "Profile-linked PS" is automatically assigned by Salesforce when you assign the profile. You do not assign it manually. All other Permission Sets in the table MUST be assigned manually in the post-creation step.

_Source of truth: `docs/sf-users-analysis.md`_

### 4.3 uAssistant Conditional Rule

> **⚠️ Conditional Field — uAssistant**: Check the `uAssistant__c` field ONLY when the user's assigned Role starts with **"uAssist"** (e.g., uAssist Technician, uAssist Treatment Planner, uAssist Team Lead, uAssist Manager).
>
> This rule applies **across multiple profiles** — it is not limited to the `uLab uAssist Team` profile. Confirmed profiles where this rule applies include `uLab uAssist Team`, `uLab uAssist Lead & Sr. Trainer`, `MFG CRB Profile`, and `uAssist CRB Team`.
>
> **MUST NOT** check `uAssistant__c` for any role that does not start with "uAssist", except as explicitly approved by a system administrator.

---

## 5. Role Hierarchy

### 5.1 Assignment Rules

- **MUST** assign a Role before saving the user record. A user without a role will only see records they own.
- The Role **MUST** accurately reflect the user's position in the organizational hierarchy — verify against the org chart or the creation request.
- **MUST NOT** assign a role that is higher in the hierarchy than the user's actual position.

### 5.2 OWD Interaction Warning

> **⚠️ Role Hierarchy and Record Visibility**: Salesforce Role Hierarchy interacts directly with Org-Wide Defaults (OWD). A user assigned to a role that is higher in the hierarchy than their actual position will inherit read (and potentially write) access to records owned by all users below them. This can expose sensitive customer, order, or clinical data to users who should not see it.
>
> - Role too high → user sees **too many records** (data exposure risk)
> - Role not assigned or too low → user sees **too few records** (access gap)
>
> When in doubt, confirm the correct role with the requesting manager before saving.

---

## 6. SSO & Authentication (OKTA)

uLab Systems uses **OKTA as the sole authentication provider** for all Salesforce users. Do not configure native Salesforce password-based authentication for any new user.

### 6.1 Federation ID Setup

1. On the user record, locate the **Single Sign-On** section.
2. Check the **Single Sign-On** checkbox to enable SSO for the user.
3. Enter the **Federation ID** — this value **MUST exactly match** the user's OKTA identifier. In most cases, this is the user's corporate email address (e.g., `paulette.tumbaco@ulabsystems.com`). Confirm the exact value in the OKTA admin console if unsure.
4. A mismatch between the Federation ID in Salesforce and the OKTA identifier will prevent the user from logging in.

### 6.2 No-Password Mandate

> **⚠️ No Password**: **MUST NOT** set a Salesforce password for any new user. Authentication is managed exclusively by OKTA. Do **not** send the "Welcome Email" option that includes a Salesforce password reset link — this creates confusion and does not work with SSO-only orgs.

---

## 7. Post-Creation Checklist

Complete every item after saving the user record.

- [ ] **Permission Sets assigned** — all default Permission Sets for the user's profile are assigned per the Section 4.2 mapping table. For `uLab uAssist Team`: assign all 6 Permission Sets plus the `PSG for Profile uLab uAssist Team` Permission Set Group.
- [ ] **OKTA login verified** — the user has successfully authenticated via OKTA SSO (not a Salesforce password reset).
- [ ] **Email delivery confirmed** — the user has received the expected notification email; verify the Email field is correct if delivery fails.
- [ ] **Record visibility validated** — confirm with the user's manager that the user sees the expected records and does not have unintended access to records outside their scope.
- [ ] **uAssistant confirmed** — if the user's Role starts with "uAssist", verify the `uAssistant__c` checkbox is checked (see Section 4.3). For all other roles, verify it is unchecked.
- [ ] **Permission Set Group assigned if applicable** — assign the PSG listed in Section 4.2 for the user's profile (e.g., `PSG for Profile uLab uAssist Team` for uAssist Team users, `Dot C Basic-Light` for qualifying Dot Compliance users).
- [ ] **Jira ticket documented** — the creation request reference (Jira ticket number or equivalent) is recorded for traceability (see Section 8.1).

---

## 8. Governance & Traceability

### 8.1 Request Documentation

- The admin **MUST** record the **Jira ticket number** (or equivalent change request reference) when creating a user. This reference ties the user account to an approved, auditable business request.
- Document the reference in the associated case, a custom field, or the internal notes system used by your team.

### 8.2 Username Change Management

- Username changes after creation **MUST** go through **formal change management** — this is not a self-service action for the admin or the end user.
- Username changes can affect SSO configuration, Federation ID alignment, and downstream integrations. Route all such requests through the standard change request process.

### 8.3 Test and Placeholder Name Guard

> **⚠️ MUST NOT create users with placeholder or test names**: Before saving any user record, verify that **First Name**, **Last Name**, and **Username** do not contain any of the following patterns: `Test`, `TBD`, `Do Not`, `Temp`, `Placeholder`, or similar non-identifying strings.
>
> - **MUST NOT** activate a user with a placeholder username pattern.
> - If a test account is created for setup or integration testing purposes, it **MUST** be deactivated immediately after use and flagged for review by a senior admin.

---

## 9. Troubleshooting

| Error / Symptom | Likely Cause | Resolution |
|-----------------|--------------|------------|
| User cannot log in after creation | SSO not enabled on user record, or Federation ID does not match the user's OKTA identifier | Verify the **Single Sign-On** checkbox is checked; verify the **Federation ID** in Salesforce exactly matches the identifier in OKTA admin console |
| Duplicate username error on save | The `firstname.lastname@ulabsystems.com` username is already taken by an active or inactive user | Search all users (including inactive) for the username; coordinate with a senior admin to resolve the conflict before proceeding |
| Duplicate alias error on save | The generated alias (first letter + last name, max 8 chars) is already in use | Add a number suffix or use an alternate abbreviation — ensure the alias remains unique |
| User sees too many records after creation | Role assigned is too high in the hierarchy, granting unintended OWD-based visibility | Review the role assignment against the org chart; reassign to the correct role that matches the user's actual position |
| User sees too few records after creation | Role was not assigned, or the assigned role is too low | Assign the correct role; also check OWD settings for the affected objects with a senior admin |
| Permission Set not appearing or assignment fails | The user's License type does not support the Permission Set being assigned | Verify the User License assigned to the user supports the Permission Set; some PS require a full Salesforce license |
| uAssistant feature not visible to the user | `uAssistant__c` field not checked, or required Permission Set (`uAssistant_Assignment`) not assigned | Check the `uAssistant__c` field on the user record (if Role starts with "uAssist") and confirm `uAssistant_Assignment` Permission Set is assigned |
| Email delivery not working after creation | Incorrect email address entered in the Email field | Verify the Email field against HR records or the original creation request; correct the address and re-test |
