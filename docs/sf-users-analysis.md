# Salesforce Users — Data Analysis Report

**Generated:** 2026-06-02 | **Scope:** Active Users Only (IsActive = true)

---

## File Inventory

| File | Total Rows (excl. header) | Key Columns |
|------|--------------------------|-------------|
| `Users.csv` | 427 | Id, Name, IsActive, ProfileId, UserRoleId, Email, Alias, Title, CompanyName, Department, Division, ManagerId, uAssistant__c |
| `Profile.csv` | 71 | Id, Name |
| `UserRole.csv` | 107 | Id, Name, ParentRoleId, CaseAccessForAccountOwner, ContactAccessForAccountOwner, OpportunityAccessForAccountOwner |
| `PermissionSetAssignment.csv` | 2006 | Id, IsActive, PermissionSetId, PermissionSetGroupId, AssigneeId |
| `PermissionSet.csv` | 311 | Id, Name, NamespacePrefix |
| `PermissionSetGroup.csv` | 10 | Id, MasterLabel, NamespacePrefix |

**Active users identified:** 128

---

## Reference Lookups

### Profile ID → Name (relevant to active users)

| Profile ID | Name |
|-----------|------|
| 00e6g000001v7pUAAQ | System Administrator |
| 00e6g000001v7pWAAQ | Automated Process |
| 00e6g000000SX2AAAW | uLab SysAdmin |
| 00e6g000000ZdQDAA0 | uLab Sales Manager |
| 00e6g000000ZgOzAAK | uLab Client Services |
| 00e6g000000ZgPEAA0 | uLab Clinical Training & Development |
| 00e6g000000ZmnDAAS | uLab Finance & HR |
| 00e6g000000ytTvAAI | Dot Compliance Basic Profile |
| 00e6g000000efgEAAQ | MFG DC Basic Profile |
| 00e6g000000ypWQAAY | uLab Marketing |
| 00e6g000000vWjqAAE | uLab uAssist Lead & Sr. Trainer |
| 00e6g000000vW1zAAE | uLab uAssist Team |
| 00e6g000000vWBQAA2 | uLab IT |
| 00e6g000000vWCOAA2 | IdeasTeam |
| 00e6g000000vWfOAAU | uLab ANZ Finance & HR |
| 00e6g000000vWfYAAU | uLab ANZ Clinical Training & Development |
| 00e6g000000aHxOAAU | uLab Quality & Regulatory |
| 00e6g000002brWXAAY | uLab DC SW Engineering |
| 00e6g000002brWcAAI | MFG CRB Profile |
| 00e6g000002brEDAAY | uLab Area Sales Directors |
| 00e6g000002brHvAAI | uLab Software Engineering |
| 00e6g000002br4vAAA | uLab Chief Financial officer |
| 00e6g000002brVKAAY | uAssist CRB Team |
| 00eRh000004UnAjIAK | uLab Finance Analytics East |
| 00eRh000005Ksz3IAC | AA Client Services |
| 00e6g000000nGwQAAU | uLab uAssist Team/Clinical Review |
| 00e6g000000vWfTAAU | uLab Sales Manager, ANZ |
| 00e6g000000eg5CAAQ | MFG DC MGR Profile |
| 00e6g000000vXErAAM | uLab Finance Analytics |
| 00eRh000004VS2XIAW | Sales Insights Integration User |
| 00e6g000000h561AAA | Analytics Cloud Security User |
| 00e6g000000h562AAA | Analytics Cloud Integration User |
| 00e6g000000nHJIAA2 | SmileDesignUniversity Profile |

### PermissionSet ID → Name (key mappings for active users)

| PS ID | Name |
|-------|------|
| 0PS6g0000044oYJGAY | X00e6g000000ytTvAAI *(profile-linked PS for Dot Compliance Basic Profile)* |
| 0PS6g00000498ORGAY | Dot_Basic_Permission |
| 0PS6g00000498OaGAI | Dot_Compliance_Light |
| 0PS6g00000496laGAA | Edit_Reports_Dashboards |
| 0PS6g00000496lbGAA | Edit_Reports_Dashboards_inc_Public |
| 0PS6g000002r0yMGAQ | DocuSign_User |
| 0PS6g000002r0yLGAQ | DocuSign_Sender |
| 0PS6g000002r0yKGAQ | DocuSign_Administrator |
| 0PS6g000002r44JGAQ | X00e6g000000ZdQDAA0 *(profile-linked PS for uLab Sales Manager)* |
| 0PS6g000002rLqOGAU | X00e6g000000ZgPEAA0 *(profile-linked PS for uLab Clinical Training)* |
| 0PS6g000002rLq9GAE | X00e6g000000ZgOzAAK *(profile-linked PS for uLab Client Services)* |
| 0PS6g000000XxhwGAC | Pardot |
| 0PS6g000000XxhyGAC | Pardot_Integration_User |
| 0PS6g0000044irmGAA | X00e6g000000ypWQAAY *(profile-linked PS for uLab Marketing)* |
| 0PS6g000002rxA1GAI | X00e6g000000ZmnDAAS *(profile-linked PS for uLab Finance & HR)* |
| 0PS6g0000044hfEGAQ | Update_Agreement_Fields |
| 0PS6g000004YwnPGAS | X00e6g000000vW1zAAE *(profile-linked PS for uLab uAssist Team)* |
| 0PS6g000004YzaXGAS | uAssistant_Assignment |
| 0PS6g000004YzmsGAC | Encrypted_Field_Access |
| 0PS6g000004w9ClGAI | Exec_Access |
| 0PS6g000004Us8FGAS | Custom_Box_Object_Access |
| 0PS6g000004wAuHGAU | CRB_Permission |
| 0PS6g000004UmnuGAC | SKU_Requests_Access |
| 0PS6g000004EEwKGAW | X00e6g000000efgEAAQ *(profile-linked PS for MFG DC Basic)* |
| 0PS6g000004EEvWGAW | Access_to_Orders |
| 0PS6g000004EEwAGAW | Access_to_RMAs |
| 0PS6g000004UmdpGAC | X00e6g000000FsqlAAC *(profile-linked PS for uLab Ops Management)* |
| 0PS6g000004YxDDGA0 | View_Marketing_Rewards_Associations |
| 0PS6g000004YxCyGAK | Create_Update_Marketing_Rewards |
| 0PS6g000004YvKxGAK | Create_Internal_Sales_Orders |
| 0PS6g000004Yds9GAC | uLab_uPP_Tier_Update |
| 0PS6g000004lgoRGAQ | Company_Training_Field_Access |
| 0PS6g000004UsHTGA0 | SFMaps |
| 0PS6g000004Z1dpGAC | uAssist_Services |
| 0PS6g000004wSlsGAE | Access_to_uAssist |
| 0PS6g000004wTYpGAM | AccountEngagementUser |
| 0PS6g000004wUjBGAU | X00e6g000002brWXAAY *(profile-linked PS for uLab DC SW Engineering)* |
| 0PS6g000004wUjGGAU | X00e6g000002brWcAAI *(profile-linked PS for MFG CRB Profile)* |
| 0PS6g000004wThdGAE | X00e6g000002brEDAAY *(profile-linked PS for uLab Area Sales Directors)* |
| 0PS6g000004wTwsGAE | X00e6g000002brHvAAI *(profile-linked PS for uLab SW Engineering)* |
| 0PS6g000004wTKOGA2 | X00e6g000002br4vAAA *(profile-linked PS for uLab CFO)* |
| 0PS6g000004YzC6GAK | X00e6g000000vWjqAAE *(profile-linked PS for uLab uAssist Lead & Sr. Trainer)* |
| 0PS6g0000048zRuGAI | X00e6g000000aHxOAAU *(profile-linked PS for uLab Quality & Regulatory)* |
| 0PS6g00000495TuGAI | Patient_Name_Mask |
| 0PS6g000004w9g8GAA | Case_to_Complaint |
| 0PS6g000004w9p0GAA | Access_to_Promo_Records_Items |
| 0PS6g000004YvFNGA0 | Delete_Promo_Records |
| 0PS6g000004MrcfGAC | Support_Case_Access |
| 0PS6g000004gbP7GAI | View_and_Edit_Accounts_Contacts_and_Leads |
| 0PS6g000004lfozGAA | X00e6g000000SX2AAAW *(profile-linked PS for uLab SysAdmin)* |
| 0PS6g000002gozzGAA | X00ex00000018ozT *(System/integration linked PS)* |
| 0PS6g000002skrWGAQ | X00e6g000000ZvLpAAK *(profile-linked PS for SysAdmin)* |
| 0PS6g000004Yz3rGAC | X00e6g000000vWfOAAU *(ANZ Finance & HR PS)* |
| 0PS6g000004Yz41GAC | X00e6g000000vWfYAAU *(ANZ Clinical Training PS)* |
| 0PS6g000004Yz3wGAC | X00e6g000000vWfTAAU *(ANZ Sales Manager PS)* |
| 0PS6g000004YxXDGA0 | X00e6g000000vWBQAA2 *(uLab IT PS)* |
| 0PS6g000004YxZOGA0 | X00e6g000000vWCOAA2 *(IdeasTeam PS)* |
| 0PS6g000004Z25zGAC | X00e6g000000vXErAAM *(uLab Finance Analytics PS)* |
| 0PS6g000004dZz5GAE | Absorb_LMS_API_Baseline |
| 0PS6g000004dZz8GAE | Absorb_LMS_Enroll_Salesforce_Users |
| 0PS6g000004dZzAGAU | Absorb_LMS_Standard_User_Baseline |
| 0PS6g000004daeGGAQ | Absorb_LMS_Standard_User_Complete |
| 0PS6g000004dae6GAA | Absorb_LMS_Administration_Complete |
| 0PS6g000004daeBGAQ | Absorb_LMS_Sales_Ops_Complete |
| 0PS6g000004dabbGAA | Create_Update_Program_Bundle_Associations |
| 0PS6g000004lhv5GAA | Access_to_Customer_Sales_Order |
| 0PS6g000004YwHhGAK | SW_Team_CRB_Permission |
| 0PS6g000004wUKzGAM | Partnership_object_access |
| 0PS6g000004wUgHGAU | X00e6g000002brVKAAY *(uAssist CRB Team PS)* |
| 0PS6g000004YzqaGAC | Inside_Sales_Target |
| 0PS6g0000044maAGAQ | X00e6g000000yruQAAQ *(Identity User PS)* |
| 0PS6g000000YWBgGAO | STL_CAP_Edit_permission |
| 0PS6g000002gp0BGAQ | Sales_User |
| 0PS6g000004lgoqGAA | Area_Code_Queue |
| 0PS6g000004dd8sGAA | Xact_Dot_Compliance_Complaints |
| 0PS6g000004Yvp4GAC | Pod_Access_to_Sales_Orders |
| 0PS6g000004dZHKGA2 | Edit_access_on_New_Feature_Associations |
| 0PS6g000004Yv5cGAC | xact_Document_Revision_Protocol_Execution |
| 0PS6g000004wT6lGAE | Access_to_Marketing_Team |
| 0PS6g000004dZz9GAE | Absorb_LMS_Sales_Ops_Baseline |
| 0PS6g000004dZz6GAE | Absorb_LMS_Administration_Baseline |
| 0PS6g000004dZz7GAE | Absorb_LMS_Community_User_Baseline |
| 0PS6g000004dae1GAA | Absorb_LMS_API_Complete |
| 0PS6g00000498OOGAY | Account_Contact_Management |
| 0PS6g00000498OhGAI | Dot_Compliance_QA |
| 0PS6g00000498OmGAI | Training_Coordinator |
| 0PS6g00000498OQGAY | Document_Center |
| 0PS6g00000498OSGAY | Dot_Compliance_Audit_Creator |
| 0PS6g00000498OWGAY | Dot_Compliance_Classroom_Trainer |
| 0PS6g00000498OgGAI | Dot_Compliance_Protocol_Builder |
| 0PS6g00000498OiGAI | Dot_Compliance_Supplier |
| 0PS6g00000498OYGAY | Dot_Compliance_Document_Contributor |
| 0PS6g00000498OcGAI | Dot_Compliance_Maintenance_Creator |
| 0PS6g00000498OVGAY | Dot_Compliance_Batch_Management_ReadOnly |
| 0PS6g00000498OUGAY | Dot_Compliance_Batch_Management_Creator |
| 0PS6g00000498Y4GAI | Dot_Compliance_Standard |
| 0PS6g000004dZVJGA2 | Edit_Permission_on_COPA |
| 0PSRf0000005NSEOA2 | ActiveCampaign_Standard_User |
| 0PSRf0000005uxdOAA | uAssist_Staus_Api_User |
| 0PSRh0000001uo9OAA | Cancel_Bundles_on_Case |
| 0PSRh00000077mLOAQ | Chat_Functionality_Access |
| 0PSRh0000009y3NOAQ | SFMapsPlatformIntegrationUser |
| 0PSRf0000006uAnOAI | Partner_Affiliation_object_access |
| 0PSRf0000006jiPOAQ | Create_MRA_Records |
| 0PSRh0000000dz3OAA | Read_access_on_New_Feature_Associations |
| 0PSRh0000003aWnOAI | Edit_Classic_Templates |
| 0PSRh0000002aSPOAY | X00eRh000004UnAjIAK *(uLab Finance Analytics East PS)* |
| 0PSRh0000000h6bOAA | Dot_C_BasicLight |
| 0PSRh00000030ebOAA | X00eRh000005Ksz3IAC *(AA Client Services PS)* |
| 0PS6g000001c9FfGAI | SalesConsoleUser |
| 0PS6g000001c9FgGAI | SalesUserPsl |
| 0PS6g000004wTj0GAE | Integration_Flag |
| 0PS6g000004wUKaGAM | Permission_to_Delete_MRA_REcords |
| 0PS6g000004wUUQGA2 | PSG_for_Profile_uLab_uAssist_Team |
| 0PS6g000004Z1bFGAS | Address_ID_Visibility |
| 0PS6g000004Z1bKGAS | X00e6g000000vX7uAAE *(uLab DC IT PS)* |
| 0PS6g000004ZI3xGAG | Set_uAssist_VIP_Status_on_Company |
| 0PS6g000004wTz3GAE | Access_to_uAssist_workflow_and_Metrics |
| 0PS6g000000XxwwGAC | X00e6g000000gu0QAAQ *(uLab CS Management PS)* |
| 0PS6g000004w8iyGAA | PS_Rollup_Helper_All_Access |
| 0PS6g000004YurVGAS | X00e6g000000vV2sAAE *(uLab Strategic Sales Manager PS)* |
| 0PS6g000004wSwbGAE | X00e6g000002bqzbAAA *(uLab Sr VP of Sales PS)* |
| 0PS6g000004YwUIGA0 | X00e6g000000vVsxAAE *(uLab Inside Sales Manager PS)* |
| 0PS6g000004EFziGAG | X00e6g000000eg5CAAQ *(MFG DC MGR Profile PS)* |
| 0PS6g000004gcXBGAY | EinsteinSearch |

### PermissionSetGroup ID → MasterLabel

| PSG ID | MasterLabel |
|--------|------------|
| 0PG6g000000XbRvGAK | PSG for Profile uLab uAssist Team |
| 0PG6g000000XbS0GAK | PSG for Profile uLab Quality & Regulatory |
| 0PGRh00000001lhOAA | Dot C Basic-Light |

---

## Consolidated Table — Active Users Only

> **128 active users** — sorted by Profile → Username

### Key Permission Set Name Abbreviations

| Abbreviation | Full Name |
|---|---|
| DC-Basic | X00e6g000000ytTvAAI (Dot Compliance Basic Profile PS) |
| DC-Light | Dot_Compliance_Light |
| DC-BasicPerm | Dot_Basic_Permission |
| Edic-Reports | Edit_Reports_Dashboards |
| EdRep-Pub | Edit_Reports_Dashboards_inc_Public |
| DS-User | DocuSign_User |
| DS-Send | DocuSign_Sender |
| DS-Admin | DocuSign_Administrator |
| Pardot | Pardot |
| Patient-Mask | Patient_Name_Mask |
| AcctEng | AccountEngagementUser |
| Upd-Agree | Update_Agreement_Fields |
| MktgRewards | View_Marketing_Rewards_Associations |
| Crt-Mktg | Create_Update_Marketing_Rewards |
| Cust-Box | Custom_Box_Object_Access |
| CRB | CRB_Permission |
| SFMaps | SFMapsPlatformIntegrationUser |
| Chats | Chat_Functionality_Access |
| uAssignPS | uAssistant_Assignment |
| EncField | Encrypted_Field_Access |
| uAssist-Svc | Access_to_uAssist |
| Exec-Access | Exec_Access |
| SKU-Req | SKU_Requests_Access |
| Absrb-Std | Absorb_LMS_Standard_User_Complete |
| Absrb-Sales | Absorb_LMS_Sales_Ops_Complete |
| Absrb-API | Absorb_LMS_API_Complete |
| Absrb-Admin | Absorb_LMS_Administration_Complete |
| Absrb-Std-B | Absorb_LMS_Standard_User_Baseline |
| Absrb-API-B | Absorb_LMS_API_Baseline |
| Absrb-Sales-B | Absorb_LMS_Sales_Ops_Baseline |
| Absrb-Admin-B | Absorb_LMS_Administration_Baseline |
| Absrb-Comm-B | Absorb_LMS_Community_User_Baseline |
| SalesConsole | SalesConsoleUser |
| SalesUserPsl | SalesUserPsl |
| Promo-Access | Access_to_Promo_Records_Items |
| Del-Promo | Delete_Promo_Records |
| Box-Access | Custom_Box_Object_Access |
| Co-Training | Company_Training_Field_Access |
| Pod-SalesOrd | Pod_Access_to_Sales_Orders |
| Int-Sales-Tgt | Inside_Sales_Target |
| uAssist-WF | Access_to_uAssist_workflow_and_Metrics |
| Set-uAssVIP | Set_uAssist_VIP_Status_on_Company |
| uAssist-Stus | uAssist_Staus_Api_User |
| Block-InProg | Block_InProgress_Update |
| Cncl-Bundle | Cancel_Bundles_on_Case |
| Crt-Int-Ord | Create_Internal_Sales_Orders |
| Acct-Cont | Account_Contact_Management |
| DC-StdProfile | Dot_Compliance_Standard |
| DC-QA | Dot_Compliance_QA |
| DC-TrainCoord | Training_Coordinator |
| DC-DocCenter | Document_Center |
| DC-AuditCrt | Dot_Compliance_Audit_Creator |
| DC-Classroom | Dot_Compliance_Classroom_Trainer |
| DC-ProtoBuild | Dot_Compliance_Protocol_Builder |
| DC-Supplier | Dot_Compliance_Supplier |
| DC-DocContrib | Dot_Compliance_Document_Contributor |
| DC-MaintCrt | Dot_Compliance_Maintenance_Creator |
| DC-BatchCrt | Dot_Compliance_Batch_Management_Creator |
| DC-BatchRO | Dot_Compliance_Batch_Management_ReadOnly |
| DC-Xact-Comp | Xact_Dot_Compliance_Complaints |
| xact-DocRev | xact_Document_Revision_Protocol_Execution |
| NewFeat-Edit | Edit_access_on_New_Feature_Associations |
| NewFeat-Read | Read_access_on_New_Feature_Associations |
| Partner-Aff | Partner_Affiliation_object_access |
| Crt-MRA | Create_MRA_Records |
| Del-MRA | Permission_to_Delete_MRA_REcords |
| Part-Obj | Partnership_object_access |
| Addr-ID-Vis | Address_ID_Visibility |
| uLab-DC-IT | X00e6g000000vX7uAAE |
| AA-CS | X00eRh000005Ksz3IAC (AA Client Services PS) |
| Fin-Anlyt-E | X00eRh000004UnAjIAK (uLab Finance Analytics East PS) |
| SwTeam-CRB | SW_Team_CRB_Permission |
| Mktg-Team | Access_to_Marketing_Team |
| Int-Flag | Integration_Flag |
| Cust-SalesOrd | Access_to_Customer_Sales_Order |
| EditCopa | Edit_Permission_on_COPA |
| SptCase | Support_Case_Access |
| BundAssoc | Create_Update_Program_Bundle_Associations |
| STLCAP | STL_CAP_Edit_permission |
| PS-RollupAll | PS_Rollup_Helper_All_Access |
| Set-Audit | Set_Audit_Fields |
| Manage-Users | Manage_Users |
| Sales-User | Sales_User |
| uPP-Tier | uLab_uPP_Tier_Update |
| EinSearch | EinsteinSearch |
| AreaCodeQ | Area_Code_Queue |
| Edit-Classic | Edit_Classic_Templates |
| ActvCmpgn | ActiveCampaign_Standard_User |

---

### User Table by Profile

| Full Name | Username | Alias | Profile | Role | uAssistant | Permission Sets | PSGs |
|-----------|----------|-------|---------|------|------------|-----------------|------|
| **AA Client Services Profile** | | | | | | | |
| Joanne Padula | joanne.padula@angelaligner.com | JPadula | AA Client Services | AA CS | — | AA-CS, Patient_Name_Mask, Absorb_LMS_Standard_User_Complete, Read_access_on_New_Feature_Associations | — |
| **Analytics Cloud Security/Integration** | | | | | | | |
| Integration User | noreply@salesforce.com | integ | Analytics Cloud Integration User | — | — | X00e6g000000h562AAA | — |
| Security User | noreply@salesforce.com | sec | Analytics Cloud Security User | — | — | X00e6g000000h561AAA | — |
| **Dot Compliance Basic Profile** | | | | | | | |
| Alex Riley | alex.riley@ulabsystems.com | AlexR | Dot Compliance Basic Profile | Software Engineer | — | DC-Basic, DC-BasicPerm, DC-Light | — |
| Chandra Freeman | chandra@ulabsystems.com | Chandra | Dot Compliance Basic Profile | Manufacturing Technician II | — | DC-Basic | — |
| Charlie Wen | charlie@ulabsystems.com | Charlie | Dot Compliance Basic Profile | President & CTO | — | DC-Basic, Edit_Reports_Dashboards, DC-BasicPerm, DC-Light, DC-DocContrib, Exec_Access, SFMapsPlatformIntegrationUser, uLab_uPP_Tier_Update | — |
| Dawn Weakland | dawn.weakland@ulabsystems.com | DWeak | Dot Compliance Basic Profile | Quality Control Inspector | — | DC-Basic, DC-BasicPerm, DC-Light, Access_to_RMAs | — |
| Eligah Sledge | eligah.sledge@ulabsystems.com | eligah | Dot Compliance Basic Profile | Manufacturing Support Specialist | — | DC-Basic, DC-BasicPerm, DC-Light, SFMapsPlatformIntegrationUser | — |
| Frank Wu | fuming@ulabsystems.com | Frank | Dot Compliance Basic Profile | Sr. Director of SW Engineering | — | DC-Basic, DC-BasicPerm, DC-Light | — |
| Gary Les | gary.les@ulabsystems.com | GaryL | Dot Compliance Basic Profile | Chief Executive Officer | — | DC-Basic, Edit_Reports_Dashboards, Exec_Access, View_Marketing_Rewards_Associations, DC-BasicPerm, DC-Light, Absorb_LMS_Standard_User_Baseline, SFMapsPlatformIntegrationUser, Absorb_LMS_Standard_User_Complete | — |
| Jeff Britton | jeff.britton@ulabsystems.com | JBrit | Dot Compliance Basic Profile | Manufacturing Support Specialist II | — | DC-Basic, DC-BasicPerm, DC-Light | Dot C Basic-Light |
| Jing Yang | jing.yang@ulabsystems.com | JYang | Dot Compliance Basic Profile | Software Engineer | — | DC-Basic | — |
| John Cortes Perez | john.perez@ulabsystems.com | JCPerez | Dot Compliance Basic Profile | Manufacturing Support Specialist II | — | DC-Basic, DC-BasicPerm, DC-Light, SFMapsPlatformIntegrationUser | — |
| John Namoc | john.namoc@ulabsystems.com | JN | Dot Compliance Basic Profile | Manufacturing Support Specialist | — | DC-Basic, DC-BasicPerm, DC-Light, SFMapsPlatformIntegrationUser | — |
| Jonathan Wilkes | jonathan.wilkes@ulabsystems.com | JWilkes | Dot Compliance Basic Profile | Manufacturing Technician II | — | DC-Basic | — |
| Mandy Levi | mandy.levi@ulabsystems.com | MandyL | Dot Compliance Basic Profile | Human Resource & Office Manager | — | DC-Basic, DC-BasicPerm, DC-Light, SFMapsPlatformIntegrationUser | — |
| Mia Li | mia.li@ulabsystems.com | MLi | Dot Compliance Basic Profile | Sr Director, Regulatory Affairs and Quality Assurance | — | DC-Basic, DC-BasicPerm, DC-Light | — |
| Romulus Flores | romulus.flores@ulabsystems.com | RFlores | Dot Compliance Basic Profile | Manufacturing Support Specialist | — | DC-Basic, DC-BasicPerm, DC-Light, SFMapsPlatformIntegrationUser | — |
| Simone Park | simone.park@ulabsystems.com | PSimone | Dot Compliance Basic Profile | UI Designer | — | DC-Basic, DC-BasicPerm, DC-Light, SFMapsPlatformIntegrationUser | — |
| Stephen Rutledge | stephen@ulabsystems.com | Stephen | Dot Compliance Basic Profile | Manufacturing Support Specialist II | — | DC-Basic | — |
| Van Cochran | van@ulabsystems.com | Van | Dot Compliance Basic Profile | Manufacturing Support Specialist II | — | DC-Basic | — |
| **IdeasTeam** | | | | | | | |
| Karthikeyan Gandhi | karthikeyan.gandhi@ulabsystems.com | KGandhi | IdeasTeam | IT Consultant | — | X00e6g000000vWCOAA2, Access_to_Promo_Records_Items | — |
| Monish Bakthavachalam | monish.bakthavachalam@ulabsystems.com | Monish | IdeasTeam | IT Consultant | — | X00e6g000000vWCOAA2, Access_to_Promo_Records_Items | — |
| **MFG CRB Profile** | | | | | | | |
| Amber Fondren | amber.fondren@ulabsystems.com | AFond | MFG CRB Profile | Associate Digital Dental Technician | — | X00e6g000002brWcAAI, CRB_Permission, Dot_Basic_Permission, Dot_Compliance_Light, Custom_Box_Object_Access, uAssistant_Assignment, Encrypted_Field_Access, SFMapsPlatformIntegrationUser | — |
| Colby Copeland | colby.copeland@ulabsystems.com | ColbyC | MFG CRB Profile | Associate Digital Dental Technician | — | X00e6g000002brWcAAI, Dot_Basic_Permission, Dot_Compliance_Light, CRB_Permission, SFMapsPlatformIntegrationUser | — |
| Cristopher Bermeo | cristopher.bermeo@ulabsystems.com | CrisB | MFG CRB Profile | uAssist Technician | ✅ | X00e6g000002brWcAAI, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, X00e6g000002brVKAAY (uAssist CRB Team), CRB_Permission | — |
| Douglas Kelly Shepherd | kelly@ulabsystems.com | Kelly | MFG CRB Profile | Manager of Manufacturing Operations | — | X00e6g000002brWcAAI, Custom_Box_Object_Access, X00e6g000002brVKAAY (uAssist CRB Team), CRB_Permission | — |
| Giovanni Freire | giovanni.freire@ulabsystems.com | Gio | MFG CRB Profile | uAssist Technician | ✅ | X00e6g000002brWcAAI, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, X00e6g000002brVKAAY, CRB_Permission | — |
| Karla Bodero | karla.bodero@ulabsystems.com | KBode | MFG CRB Profile | uAssist Technician | ✅ | X00e6g000002brWcAAI, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, X00e6g000002brVKAAY, CRB_Permission | — |
| Maria Aguilar | maria.aguilar@ulabsystems.com | magui | MFG CRB Profile | uAssist Technician | ✅ | X00e6g000002brWcAAI, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, X00e6g000002brVKAAY, CRB_Permission | — |
| Melany Sanchez | melany.sanchez@ulabsystems.com | MSanc | MFG CRB Profile | uAssist Technician | ✅ | X00e6g000002brWcAAI, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, X00e6g000002brVKAAY, CRB_Permission | — |
| Parviz Casino | parviz.casino@ulabsystems.com | pcasi | MFG CRB Profile | Associate Digital Dental Technician | — | X00e6g000002brWcAAI, Dot_Basic_Permission, Dot_Compliance_Light, CRB_Permission, SFMapsPlatformIntegrationUser, X00e6g000002brVKAAY | — |
| Ryan Eppenger | ryan.eppenger@ulabsystems.com | RyanE | MFG CRB Profile | Manufacturing Support Specialist | — | X00e6g000002brWcAAI, Dot_Basic_Permission, Dot_Compliance_Light, CRB_Permission, SFMapsPlatformIntegrationUser | — |
| Will Guy | will.guy@ulabsystems.com | Will G. | MFG CRB Profile | Operations Process Analyst | — | X00e6g000002brWcAAI, CRB_Permission, SFMapsPlatformIntegrationUser | — |
| **MFG DC Basic Profile** | | | | | | | |
| Alvin Manalili | alvin.manalili@ulabsystems.com | AlvinM | MFG DC Basic Profile | Manufacturing Support Specialist II | — | X00e6g000000efgEAAQ, Dot_Basic_Permission, Dot_Compliance_Light, SFMapsPlatformIntegrationUser | — |
| Brandon Church | brandon.church@ulabsystems.com | BChurch | MFG DC Basic Profile | Manufacturing Support Specialist II | — | X00e6g000000efgEAAQ, Dot_Basic_Permission, Dot_Compliance_Light, CRB_Permission, SFMapsPlatformIntegrationUser | — |
| Brandon Irby | brandon@ulabsystems.com | brandon | MFG DC Basic Profile | Manufacturing Support Specialist I | — | X00e6g000000efgEAAQ, Dot_Basic_Permission, Dot_Compliance_Light, SFMapsPlatformIntegrationUser | — |
| Carlo Benito | carlo.benito@ulabsystems.com | CarloB | MFG DC Basic Profile | Manufacturing Technician I | — | X00e6g000000efgEAAQ, SFMapsPlatformIntegrationUser | — |
| Edwin Ermitano | edwin.ermitano@ulabsystems.com | EdwinE | MFG DC Basic Profile | Manufacturing Technician II | — | X00e6g000000efgEAAQ, SFMapsPlatformIntegrationUser | — |
| Jonathan Rodgers | jonathan.rodgers@ulabsystems.com | JRod | MFG DC Basic Profile | Mechanical Engineer | — | X00e6g000000efgEAAQ, Dot_Basic_Permission, Dot_Compliance_Light, SFMapsPlatformIntegrationUser | — |
| Rodelio Matutino | rodelio.matutino@ulabsystems.com | Rod | MFG DC Basic Profile | Manufacturing Technician II | — | X00e6g000000efgEAAQ, SFMapsPlatformIntegrationUser | — |
| Soraya Tedford | soraya.tedford@ulabsystems.com | sorayaT | MFG DC Basic Profile | Manufacturing Support Specialist II | — | X00e6g000000efgEAAQ, Dot_Basic_Permission, Dot_Compliance_Light, SFMapsPlatformIntegrationUser | — |
| Sylvia Powell | sylvia.powell@ulabsystems.com | PSylvia | MFG DC Basic Profile | Manufacturing Support Specialist II | — | X00e6g000000efgEAAQ, Dot_Basic_Permission, Dot_Compliance_Light, SFMapsPlatformIntegrationUser, Custom_Box_Object_Access | — |
| Tai Nguyen | tai@ulabsystems.com | Tai | MFG DC Basic Profile | Manufacturing Technician II | — | X00e6g000000efgEAAQ, SFMapsPlatformIntegrationUser | — |
| William Guerin | william.guerin@ulabsystems.com | WilliamG | MFG DC Basic Profile | Mechanical Engineer | — | X00e6g000000efgEAAQ, Dot_Basic_Permission, Dot_Compliance_Light, SFMapsPlatformIntegrationUser | — |
| **MFG DC MGR Profile** | | | | | | | |
| Dan Stearnes | dan.stearnes@ulabsystems.com | d | MFG DC MGR Profile | Principal Advisor Manufacturing and Quality | — | X00e6g000000eg5CAAQ, Dot_Basic_Permission, Dot_Compliance_Document_Contributor, Dot_Compliance_Light, SFMapsPlatformIntegrationUser | — |
| **Sales Insights Integration User** | | | | | | | |
| Insights Integration | insightsintegration@00d6g000003v4wgeaq.ext | insights | Sales Insights Integration User | — | — | X00eRh000004VS2XIAW | — |
| **SmileDesignUniversity Profile** | | | | | | | |
| SmileDesignUniversity Site Guest User | smiledesignuniversity@...force.com | guest | SmileDesignUniversity Profile | — | — | X00e6g000000nHJIAA2 | — |
| **System Administrator** | | | | | | | |
| Alberto Cordero | alberto.cordero@ulabsystems.com | mcord | System Administrator | System Administrator | — | X00ex00000018ozT, DS-Admin, DS-Send, DS-User, Dot_Basic_Permission, Dot_Compliance_Light, Exec_Access, Case_to_Complaint, CRB_Permission, Access_to_uAssist_workflow_and_Metrics, Absorb_LMS_Administration_Complete, Absorb_LMS_Sales_Ops_Complete, Absorb_LMS_Standard_User_Complete, Absorb_LMS_API_Complete, Absorb_LMS_API_Baseline, Absorb_LMS_Community_User_Baseline, Absorb_LMS_Administration_Baseline, Absorb_LMS_Sales_Ops_Baseline, Absorb_LMS_Standard_User_Baseline, AccountEngagementUser, Patient_Name_Mask, Sales_User, EinsteinSearch, Access_to_Customer_Sales_Order, Edit_Reports_Dashboards, Area_Code_Queue, Manage_Users, uAssistant_Assignment, Create_Internal_Sales_Orders, Update_Agreement_Fields, Access_to_uAssist, COPA_Access, Edit_access_on_New_Feature_Associations, STL_CAP_Edit_permission, PS_Rollup_Helper_All_Access, Set_Audit_Fields, SFMapsPlatformIntegrationUser, Chat_Functionality_Access, Access_to_Promo_Records_Items, Custom_Box_Object_Access, Partnership_object_access, Cancel_Bundles_on_Case, Create_MRA_Records, Partner_Affiliation_object_access | — |
| dot admin | dqs@dotbcs.com | dadmi | System Administrator | — | — | X00ex00000018ozT | — |
| Kasirajan Alayappan | kasirajan.alayappan@ulabsystems.com | kalay | System Administrator | System Administrator | — | X00ex00000018ozT, SFMapsPlatformIntegrationUser | — |
| Kaviya Natarajan | kaviyan@unitedtechno.com | knata | System Administrator | System Administrator | — | X00ex00000018ozT, DS-Admin, DS-Send, DS-User, Dot_Basic_Permission, Dot_Compliance_Light, Dot_Compliance_QA, SFMapsPlatformIntegrationUser | — |
| Laya Nallavelli | laya.nallavelli@ulabsystems.com | LayaN | System Administrator | System Administrator | — | X00ex00000018ozT | — |
| Meshak Michel | meshakm@unitedtechno.com | mmich | System Administrator | System Administrator | — | X00ex00000018ozT | — |
| Ruben Smith | ruben@ulabsystems.com | Ruben | System Administrator | Director, Technology & Services | — | X00ex00000018ozT, DS-Admin, DS-Send, DS-User, Dot_Basic_Permission, Dot_Compliance_Light, Exec_Access, Case_to_Complaint, CRB_Permission, Access_to_uAssist_workflow_and_Metrics, Absorb_LMS_Administration_Complete, Absorb_LMS_Sales_Ops_Complete, Absorb_LMS_Standard_User_Complete, Absorb_LMS_API_Complete, Absorb_LMS_API_Baseline, Absorb_LMS_Community_User_Baseline, Absorb_LMS_Administration_Baseline, Absorb_LMS_Sales_Ops_Baseline, Absorb_LMS_Standard_User_Baseline, AccountEngagementUser, Patient_Name_Mask, Sales_User, EinsteinSearch, Access_to_Customer_Sales_Order, Edit_Reports_Dashboards, Area_Code_Queue, Manage_Users, uAssistant_Assignment, Create_Internal_Sales_Orders, Update_Agreement_Fields, Access_to_uAssist, COPA_Access, Edit_access_on_New_Feature_Associations, STL_CAP_Edit_permission, PS_Rollup_Helper_All_Access, Set_Audit_Fields, SFMapsPlatformIntegrationUser, Chat_Functionality_Access, Access_to_Promo_Records_Items, Custom_Box_Object_Access, Partnership_object_access, Cancel_Bundles_on_Case, Absorb_LMS_Administration_Complete, Create_MRA_Records, Partner_Affiliation_object_access, Edit_Permission_on_COPA | — |
| Sandip Patel | sandip.patel@ulabsystems.com | Sandip.P | System Administrator | System Administrator | — | X00ex00000018ozT | — |
| Stephane Soucy | stephane@ulabsystems.com | SSoucy | System Administrator | Director of IT | — | X00ex00000018ozT | — |
| Tam Vo | tam@ulabsystems.com | Tam | System Administrator | System Administrator | — | X00ex00000018ozT | — |
| **uAssist CRB Team** | | | | | | | |
| Anibal Arteaga | anibal.arteaga@ulabsystems.com | anibal | uAssist CRB Team | uAssist Technician | ✅ | X00e6g000002brVKAAY, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, CRB_Permission, SFMapsPlatformIntegrationUser | — |
| Cristhian Andrade | cristhian.andrade@ulabsystems.com | CAndra | uAssist CRB Team | uAssist Treatment Planner | ✅ | X00e6g000002brVKAAY, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, CRB_Permission | — |
| David Garcia | david.garcia@ulabsystems.com | DGarc | uAssist CRB Team | uAssist Technician | ✅ | X00e6g000002brVKAAY, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, CRB_Permission | — |
| Stephany Merizalde | stephany.merizalde@ulabsystems.com | smeri | uAssist CRB Team | uAssist Technician | ✅ | X00e6g000002brVKAAY, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, CRB_Permission | PSG for Profile uLab uAssist Team |
| **uLab ANZ Clinical Training & Development** | | | | | | | |
| Steve Sutherland | steve.sutherland@ulabsystems.com | SteveS | uLab ANZ Clinical Training & Development | Development Specialist, ANZ | — | X00e6g000000vWfYAAU, Dot_Basic_Permission, Dot_Compliance_Light, DS-User, Account_Contact_Management, Create_Update_Marketing_Rewards, Patient_Name_Mask, SFMapsPlatformIntegrationUser | — |
| **uLab ANZ Finance & HR** | | | | | | | |
| Jeanne Wu | junj.wu@ulabsystems.com | JWu | uLab ANZ Finance & HR | Controller, ANZ | — | X00e6g000000vWfOAAU, Dot_Basic_Permission, Dot_Compliance_Light | — |
| **uLab Area Sales Directors** | | | | | | | |
| Joel Siegel | joel@ulabsystems.com | Joel | uLab Area Sales Directors | Sales Director | — | X00e6g000002brEDAAY, DS-User, Pardot, Patient_Name_Mask, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Read_access_on_New_Feature_Associations | — |
| Rick Geracitano | rick@ulabsystems.com | Rick | uLab Area Sales Directors | Sales Director | — | X00e6g000002brEDAAY, DS-User, Pardot, Patient_Name_Mask, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Read_access_on_New_Feature_Associations | — |
| **uLab Chief Financial Officer** | | | | | | | |
| Hal Beckham | hal.beckham@ulabsystems.com | Hal | uLab Chief Financial officer | Chief Financial Officer | — | X00e6g000002br4vAAA, Exec_Access, SKU_Requests_Access, View_Marketing_Rewards_Associations, DC-BasicPerm, DC-Light, SFMapsPlatformIntegrationUser | — |
| Michael Winburn | michael.winburn@ulabsystems.com | MicWin | uLab Chief Financial officer | Chief Financial Officer | — | X00e6g000002br4vAAA, Exec_Access, SKU_Requests_Access, View_Marketing_Rewards_Associations, DC-BasicPerm, DC-Light, Dot_Compliance_Document_Contributor, SFMapsPlatformIntegrationUser | — |
| **uLab Client Services** | | | | | | | |
| Elizabeth Zullo | elizabeth.zullo@ulabsystems.com | EZullo | uLab Client Services | Client Services Representative | — | X00e6g000000ZgOzAAK, Aligner_OEM_Support_Case, View_Marketing_Rewards_Associations, Partner_Affiliation_object_access, Read_access_on_New_Feature_Associations | — |
| Lori Christian | lori@ulabsystems.com | Lori | uLab Client Services | Client Services Representative | — | X00e6g000000ZgOzAAK, Cancel_Bundles_on_Case, Partnership_object_access, View_Marketing_Rewards_Associations, STL_CAP_Edit_permission, Create_Update_Marketing_Rewards, Patient_Name_Mask, Absorb_LMS_Standard_User_Complete, Read_access_on_New_Feature_Associations, Create_MRA_Records | — |
| Michael Hawkey | michael.hawkey@ulabsystems.com | MHawk | uLab Client Services | Client Services Representative | — | X00e6g000000ZgOzAAK, Aligner_OEM_Support_Case, View_Marketing_Rewards_Associations, Absorb_LMS_API_Baseline, Absorb_LMS_Enroll_Salesforce_Users, Account_Contact_Management, Read_access_on_New_Feature_Associations, SFMapsPlatformIntegrationUser, Cancel_Bundles_on_Case | — |
| Raven Swing | raven.swing@ulabsystems.com | Raven | uLab Client Services | Client Services Representative | — | X00e6g000000ZgOzAAK, View_Marketing_Rewards_Associations, Read_access_on_New_Feature_Associations | — |
| **uLab Clinical Training & Development** | | | | | | | |
| Janna Nelson | janna.nelson@ulabsystems.com | Janna | uLab Clinical Training & Development | Integration Specialist | — | X00e6g000000ZgPEAA0, Pod_Access_to_Sales_Orders, Pardot, View_Marketing_Rewards_Associations, Account_Contact_Management, Company_Training_Field_Access, Absorb_LMS_Standard_User_Complete, Area_Code_Queue, Partner_Affiliation_object_access, Read_access_on_New_Feature_Associations, uAssistant_Assignment | — |
| Jason Kirsch | jason.kirsch@ulabsystems.com | JKirsch | uLab Clinical Training & Development | Integration Specialist | — | X00e6g000000ZgPEAA0, DS-User, Pardot, Patient_Name_Mask, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Pod_Access_to_Sales_Orders, Company_Training_Field_Access, Read_access_on_New_Feature_Associations, Partner_Affiliation_object_access | — |
| Jennifer Bigelow | jennifer@ulabsystems.com | Jennifer | uLab Clinical Training & Development | Integration Specialist | — | X00e6g000000ZgPEAA0, Pardot, View_Marketing_Rewards_Associations | — |
| Joy Hayes | joy@ulabsystems.com | Joy | uLab Clinical Training & Development | Marketing Manager | ✅ | X00e6g000000ZgPEAA0, Pardot, View_Marketing_Rewards_Associations | — |
| Kathya Alferez | kathya.alferez@ulabsystems.com | Kathya | uLab Clinical Training & Development | Integration Specialist | — | X00e6g000000ZgPEAA0, Patient_Name_Mask, Pardot, View_Marketing_Rewards_Associations, Account_Contact_Management, Company_Training_Field_Access, Area_Code_Queue, Partner_Affiliation_object_access, Read_access_on_New_Feature_Associations | — |
| **uLab DC SW Engineering** | | | | | | | |
| Andrew Liu | andrew@ulabsystems.com | Andrew | uLab DC SW Engineering | Director of SW Engineering China | — | X00e6g000002brWXAAY, Edit_Reports_Dashboards, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Dot_Compliance_Document_Contributor, SW_Team_CRB_Permission, Access_to_uAssist_workflow_and_Metrics, SFMapsPlatformIntegrationUser | — |
| Junru Zhao | junru@ulabsystems.com | jzhao | uLab DC SW Engineering | Software Engineer | — | X00e6g000002brWXAAY, Edit_Reports_Dashboards, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access | — |
| Ray Ma | ray@ulabsystems.com | Ray | uLab DC SW Engineering | Software Engineer | — | X00e6g000002brWXAAY, Edit_Reports_Dashboards, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, View_Marketing_Rewards_Associations, Case_to_Complaint, Absorb_LMS_Standard_User_Baseline, Account_Contact_Management, DC-BasicPerm, SFMapsPlatformIntegrationUser, Absorb_LMS_Standard_User_Complete | — |
| Wei Hongyan | hongyan.wei@ulabsystems.com | Wei | uLab Software Engineering | Software Engineer | — | X00e6g000002brHvAAI, Edit_Reports_Dashboards, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Case_to_Complaint, Absorb_LMS_Standard_User_Baseline, SFMapsPlatformIntegrationUser | — |
| **uLab Finance & HR** | | | | | | | |
| Anne Ren | anne@ulabsystems.com | Anne | uLab Finance & HR | Senior Manager of Accounting | — | X00e6g000000ZmnDAAS, Dot_Basic_Permission, Dot_Compliance_Light, SKU_Requests_Access, Create_Update_Marketing_Rewards, Patient_Name_Mask, Custom_Box_Object_Access, Absorb_LMS_Standard_User_Baseline, Partnership_object_access, Read_access_on_New_Feature_Associations, Cancel_Bundles_on_Case | — |
| Brett Murphy | brett.murphy@ulabsystems.com | BMurph | uLab Finance & HR | Senior Manager of Accounting | — | X00e6g000000ZmnDAAS, Dot_Basic_Permission, Dot_Compliance_Light, Edit_Reports_Dashboards, Patient_Name_Mask, Custom_Box_Object_Access, Cancel_Bundles_on_Case | — |
| **uLab Finance Analytics** | | | | | | | |
| Jairo Torres | jairo.torres@ulabsystems.com | JairoT | uLab Finance Analytics | Accounting Consultants | — | X00e6g000000vXErAAM, Dot_Basic_Permission, Dot_Compliance_Light | — |
| **uLab Finance Analytics East** | | | | | | | |
| Patrick McCarthy | patrick.mccarthy@ulabsystems.com | Patrick | uLab Finance Analytics East | East Sales Manager & Analytics Guy | — | X00eRh000004UnAjIAK | — |
| **uLab IT** | | | | | | | |
| Shawn Powers | shawn.powers@ulabsystems.com | ShawnP | uLab IT | Senior Director - IT | — | X00e6g000000vWBQAA2, Dot_Basic_Permission, Dot_Compliance_Light, Dot_Compliance_Document_Contributor, Address_ID_Visibility | — |
| **uLab Marketing** | | | | | | | |
| Johanna Beckmen | johanna@ulabsystems.com | Johanna | uLab Marketing | Senior Director Marketing | — | X00e6g000000ypWQAAY, Pardot, Pardot_Integration_User, Dot_Basic_Permission, Dot_Compliance_Light, Dot_Compliance_Document_Contributor, Account_Contact_Management, Delete_Promo_Records, Create_Internal_Sales_Orders, Inside_Sales_Target, Access_to_Marketing_Team, Integration_Flag, Partnership_object_access, AccountEngagementUser, Edit_Classic_Templates, Create_Update_Program_Bundle_Associations, Absorb_LMS_Standard_User_Baseline, Cancel_Bundles_on_Case, Edit_access_on_New_Feature_Associations, Absorb_LMS_API_Baseline, Read_access_on_New_Feature_Associations, Absorb_LMS_Standard_User_Complete, Absorb_LMS_Sales_Ops_Complete, Support_Case_Access, SalesUserPsl, Create_MRA_Records | — |
| Riley Burg | riley.burg@ulabsystems.com | rburg | uLab Marketing | Marketing Associate | — | X00e6g000000ypWQAAY, Pardot, Dot_Basic_Permission, Dot_Compliance_Light, Dot_Compliance_Document_Contributor, Account_Contact_Management, View_Marketing_Rewards_Associations, ActiveCampaign_Standard_User | — |
| **uLab Quality & Regulatory** | | | | | | | |
| Aswinraj Srinivasan | aswinraj.srinivasan@ulabsystems.com | sriniva5 | uLab Quality & Regulatory | QA/RA | — | X00e6g000000aHxOAAU, Dot_Basic_Permission, Dot_Compliance_Light, DC-QA, DC-StdProfile, xact_Document_Revision_Protocol_Execution, DC-Supplier, Document_Center, DC-AuditCrt, DC-Classroom, DC-ProtoBuild, DC-BatchCrt, DC-BatchRO, DC-MaintCrt, DC-DocContrib, Xact_Dot_Compliance_Complaints, Access_to_Customer_Sales_Order, Edit_Reports_Dashboards, Edit_Reports_Dashboards_inc_Public, DC-TrainCoord, SFMapsPlatformIntegrationUser, Absorb_LMS_Standard_User_Baseline | — |
| Jerico Briones | jerico.briones@ulabsystems.com | JericoB | uLab Quality & Regulatory | QA/RA | — | X00e6g000000aHxOAAU, Dot_Basic_Permission, Dot_Compliance_Light, DC-QA, DC-StdProfile, xact_Document_Revision_Protocol_Execution, DC-Supplier, Document_Center, DC-AuditCrt, DC-Classroom, DC-ProtoBuild, DC-BatchCrt, DC-BatchRO, DC-MaintCrt, Absorb_LMS_Standard_User_Complete, DC-DocContrib, Xact_Dot_Compliance_Complaints, Case_to_Complaint, Access_to_Customer_Sales_Order, DC-TrainCoord, Edit_Reports_Dashboards, Edit_Reports_Dashboards_inc_Public, SFMapsPlatformIntegrationUser | — |
| Lori Oliver | lori.oliver@ulabsystems.com | Lorio | uLab Quality & Regulatory | QA/RA | — | X00e6g000000aHxOAAU, Dot_Basic_Permission, Dot_Compliance_Light, DC-QA, DC-StdProfile, xact_Document_Revision_Protocol_Execution, DC-Supplier, Document_Center, DC-AuditCrt, DC-Classroom, DC-ProtoBuild, DC-BatchCrt, DC-BatchRO, DC-MaintCrt, DC-DocContrib, DC-TrainCoord, Edit_Reports_Dashboards, Edit_Reports_Dashboards_inc_Public | — |
| **uLab Sales Manager** | | | | | | | |
| Annie Thompson | annie.thompson@ulabsystems.com | AnnieT | uLab Sales Manager | Regional Sales Manager West | — | X00e6g000000ZdQDAA0, DS-User, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations | — |
| Barbara Woodbury | barbara@ulabsystems.com | Barbara | uLab Sales Manager | Regional Sales Manager | — | X00e6g000000ZdQDAA0, Update_Agreement_Fields, Edit_Reports_Dashboards, Dot_Basic_Permission, Dot_Compliance_Light, Dot_Compliance_Document_Contributor, DS-User, Pardot, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations, Absorb_LMS_Standard_User_Complete, Inside_Sales_Target, SFMapsPlatformIntegrationUser | — |
| Darren Rowland | darren.rowland@angelaligner.com | Darren | uLab Sales Manager | Canada Sales Manager | — | X00e6g000000ZdQDAA0, DS-User, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations | — |
| David Ward | dave.ward@ulabsystems.com | DWard | uLab Sales Manager | Regional Sales Manager East | — | X00e6g000000ZdQDAA0, DS-User, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations, Absorb_LMS_Standard_User_Baseline, Absorb_LMS_Standard_User_Complete, DocuSign_Administrator | — |
| Evan Grzelak | evan.grzelak@ulabsystems.com | Evan | uLab Sales Manager | Regional Sales Manager East | — | X00e6g000000ZdQDAA0, DS-User, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations | — |
| Glenda Denton | glenda@ulabsystems.com | Glenda | uLab Sales Manager | Regional Sales Manager West | — | X00e6g000000ZdQDAA0, DS-User, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations | — |
| James Van Hoose | james.vanhoose@ulabsystems.com | JVan | uLab Sales Manager | Regional Sales Manager East | — | X00e6g000000ZdQDAA0, DS-User, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations, DS-Admin | — |
| Jeff Nolte | jeff.nolte@ulabsystems.com | JNolte | uLab Sales Manager | Regional Sales Manager West | — | X00e6g000000ZdQDAA0, DS-User, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations | — |
| Max Ward | max.ward@ulabsystems.com | MWard | uLab Sales Manager | Regional Sales Manager West | — | X00e6g000000ZdQDAA0, DS-User, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations | — |
| Michelle Bourgeois-Hager | michelle@ulabsystems.com | Michelle | uLab Sales Manager | Regional Sales Manager West | — | X00e6g000000ZdQDAA0, DS-User, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations | — |
| Paul Morrison | paul@ulabsystems.com | Paul | uLab Sales Manager | Regional Sales Manager East | — | X00e6g000000ZdQDAA0, DS-User, Update_Agreement_Fields, Edit_Reports_Dashboards, Dot_Basic_Permission, Dot_Compliance_Light, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations | — |
| Sean Bickford | sean.bickford@ulabsystems.com | SeanB | uLab Sales Manager | Regional Sales Manager East | — | X00e6g000000ZdQDAA0, DS-User, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations | — |
| Tommy MacDonald | tommy.macdonald@ulabsystems.com | TMac | uLab Sales Manager | Regional Sales Manager East | — | X00e6g000000ZdQDAA0, DS-User, DS-Admin, DocuSign_Sender, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations, Edit_Reports_Dashboards | — |
| Tyler Nazar | tyler.nazar@angelaligner.com | Tyler | uLab Sales Manager | Canada Sales Manager | — | X00e6g000000ZdQDAA0, DS-User, Pardot, Update_Agreement_Fields, View_Marketing_Rewards_Associations, SFMaps, Patient_Name_Mask, Read_access_on_New_Feature_Associations | — |
| **uLab Sales Manager, ANZ** | | | | | | | |
| Jacqueline Doon | jacqueline.doon@ulabsystems.com | JDoon | uLab Sales Manager, ANZ | ANZ VP of Sales and Managing Director | — | X00e6g000000vWfTAAU | — |
| **uLab SysAdmin** | | | | | | | |
| Absorb LMS | ruben@ulabsystems.com | absorb | uLab SysAdmin | System Administrator | — | X00e6g000000SX2AAAW | — |
| Api User | rsmith@ulabsystems.com | ApiUser | uLab SysAdmin | System Administrator | — | X00e6g000000SX2AAAW, Block_InProgress_Update, uAssist_Staus_Api_User, COPA_Access | — |
| Kumar Albert | kumar.albert@ulabsystems.com | Kumar.Al | uLab SysAdmin | System Administrator | — | X00e6g000000SX2AAAW, Dot_Basic_Permission, Dot_Compliance_Light, SFMapsPlatformIntegrationUser | — |
| Okta Svc | okta.svc@ulabsystems.com | Okta | uLab SysAdmin | System Administrator | — | X00e6g000000SX2AAAW | — |
| Swoogo API | andrew.blair@ulabsystems.com | swoogo | uLab SysAdmin | System Administrator | — | X00e6g000000SX2AAAW | — |
| Tony Stark | okta-salesforce@ulabsystems.com | Jarvis | uLab SysAdmin | System Administrator | — | X00e6g000000SX2AAAW | — |
| **uLab uAssist Lead & Sr. Trainer** | | | | | | | |
| Elsie Tafur | elsie.uassist@ulabsystems.com | ETafu | uLab uAssist Lead & Sr. Trainer | uAssist Manager | ✅ | X00e6g000000vWjqAAE, uAssistant_Assignment, Encrypted_Field_Access, Access_to_uAssist, uAssist_Services, Access_to_Marketing_Team, SFMapsPlatformIntegrationUser | — |
| Irene Rojas | irene.rojas@ulabsystems.com | IRojas | uLab uAssist Lead & Sr. Trainer | uAssist Manager | — | X00e6g000000vWjqAAE, uAssistant_Assignment, Encrypted_Field_Access, Chat_Functionality_Access, Access_to_uAssist, uAssist_Services, SFMapsPlatformIntegrationUser | — |
| Lizani Velasquez | lizani.velasquez@ulabsystems.com | LVela | uLab uAssist Lead & Sr. Trainer | uAssist Team Lead | ✅ | X00e6g000000vWjqAAE, uAssistant_Assignment, Encrypted_Field_Access, Access_to_uAssist, uAssist_Services, SFMapsPlatformIntegrationUser | — |
| Robin Craycraft | robin@ulabsystems.com | Robin | uLab uAssist Lead & Sr. Trainer | Senior Clinical Trainer | ✅ | X00e6g000000vWjqAAE, uAssistant_Assignment, Encrypted_Field_Access | — |
| **uLab uAssist Team** | | | | | | | |
| Angelo Contreras | angelo.contreras@ulabsystems.com | acont | uLab uAssist Team | uAssist Technician | — | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Chat_Functionality_Access | — |
| Arianna Bourne | arianna.bourne@ulabsystems.com | ABourne | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Chat_Functionality_Access, Support_Case_Access | — |
| Arianna Paz | arianna.paz@ulabsystems.com | Arianna | uLab uAssist Team/Clinical Review | uAssist Treatment Planner | ✅ | X00e6g000000nGwQAAU | — |
| Camila Vallejo | camila.vallejo@ulabsystems.com | CamilaV | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Chat_Functionality_Access | — |
| Carolina Nunez | carolina.nunez@ulabsystems.com | CNunez | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access | — |
| Daniela Chavez | daniela.chavez@ulabsystems.com | DChav | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Chat_Functionality_Access | — |
| Elisa Avellan | elisa.avellan@ulabsystems.com | Elisa | uLab uAssist Team | uAssist Team Lead | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access | — |
| Fiorella Rojas | fiorella.rojas@ulabsystems.com | FRojas | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access | — |
| Jemmily Guevara | jemmily.guevara@ulabsystems.com | JGuevara | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Chat_Functionality_Access, uAssist_Services | PSG for Profile uLab uAssist Team |
| Marion Gonzalez | marion.gonzalez@ulabsystems.com | mgonz | uLab uAssist Team | uAssist Technician | — | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Chat_Functionality_Access | — |
| Paulette Tumbaco | paulette.tumbaco@ulabsystems.com | ptumb | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Chat_Functionality_Access | — |
| Rafael Ramirez | rafael.ramirez@ulabsystems.com | RaRa | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access | — |
| Renata Ardito | renata.ardito@ulabsystems.com | RArdito | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access | — |
| Ronald Arguedas | ronald.arguedas@ulabsystems.com | rargu | uLab uAssist Team | uAssist Technician | — | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Chat_Functionality_Access | — |
| Ronald Ortega | ronald.ortega@ulabsystems.com | ROrtega | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access | — |
| Steven Fernandez | steven.fernandez@ulabsystems.com | SFern | uLab uAssist Team | uAssist Treatment Planner | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access | — |
| Tania Roman | tania.roman@ulabsystems.com | TRoman | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Chat_Functionality_Access | — |
| Viviana Salas | viviana.salas@ulabsystems.com | vsala | uLab uAssist Team | uAssist Technician | ✅ | X00e6g000000vW1zAAE, Dot_Basic_Permission, Dot_Compliance_Light, uAssistant_Assignment, Encrypted_Field_Access, Chat_Functionality_Access | — |
| **Automated Process** | | | | | | | |
| Automated Process | rsandoval@00d6g000003v4wgeaq | autoproc | Automated Process | — | — | *(none found)* | — |
| Data.com Clean | automatedclean@... | autocln | Automated Process | — | — | *(none found)* | — |
| Platform Integration User | noreply@salesforce.com | platint | Automated Process | — | — | X00e6g000000gtj4AAA, Pardot_Connector_uLab_Requirements | — |
| System | automatedcase@... | autocase | Automated Process | — | — | *(none found)* | — |
| **Standard User** | | | | | | | |
| Don Sharma | don.sharma@ulabsystems.com | dshar | Standard User | System Administrator | — | *(none found)* | — |

---

> **Full Ruben Smith / Alberto Cordero PS note:** Both System Administrator power users carry 35+ permission sets each. This is expected for platform architects/admins and is listed in full in the user table above.

---

## Profile → Default Permission Set Mapping

### Profile: System Administrator (8 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00ex00000018ozT (System Admin companion PS) | Default | All 8 users |
| Dot_Basic_Permission | Optional | ~4 of 8 (Ruben, Alberto, Kaviya, Tam Vo) |
| Dot_Compliance_Light | Optional | ~4 of 8 |
| DocuSign_User | Optional | ~4 of 8 |

### Profile: uLab SysAdmin (6 active users: Api User, Kumar Albert, Tony Stark, Absorb LMS, Okta Svc, Swoogo API)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000000SX2AAAW (uLab SysAdmin companion PS) | Default | All 6 users |
| Dot_Basic_Permission | Optional | 2 of 6 (Kumar Albert) |

### Profile: uLab Sales Manager (14 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000000ZdQDAA0 (Sales Manager companion PS) | Default | All 14 users |
| Pardot | Default | 13 of 14 users |
| View_Marketing_Rewards_Associations | Default | All 14 users |
| Update_Agreement_Fields | Default | All 14 users |
| SFMaps | Default | All 14 users |
| Patient_Name_Mask | Default | All 14 users |
| Read_access_on_New_Feature_Associations | Default | All 14 users |
| DocuSign_User | Default | All 14 users |
| DocuSign_Administrator | Optional | 3 of 14 (Tommy MacDonald, David Ward, James Van Hoose) |
| DocuSign_Sender | Optional | 2 of 14 |
| Edit_Reports_Dashboards | Optional | 2 of 14 (Paul Morrison, Tommy MacDonald) |
| Absorb_LMS_Standard_User_Complete | Optional | 2 of 14 |

### Profile: uLab Area Sales Directors (2 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000002brEDAAY (Area Sales Directors companion PS) | Default | All 2 users |
| DocuSign_User | Default | All 2 users |
| Pardot | Default | All 2 users |
| Patient_Name_Mask | Default | All 2 users |
| Update_Agreement_Fields | Default | All 2 users |
| View_Marketing_Rewards_Associations | Default | All 2 users |
| SFMaps | Default | All 2 users |
| Read_access_on_New_Feature_Associations | Default | All 2 users |

### Profile: uLab Clinical Training & Development (5 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000000ZgPEAA0 (Clinical Training companion PS) | Default | All 5 users |
| Pardot | Default | 4 of 5 |
| View_Marketing_Rewards_Associations | Default | 4 of 5 |
| Partner_Affiliation_object_access | Default | 3 of 5 |
| uAssistant_Assignment | Optional | 2 of 5 (Janna Nelson, Jason Kirsch) |
| Company_Training_Field_Access | Optional | 2 of 5 |
| Pod_Access_to_Sales_Orders | Optional | 2 of 5 |
| Area_Code_Queue | Optional | 2 of 5 |

### Profile: uLab Client Services (4 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000000ZgOzAAK (Client Services companion PS) | Default | All 4 users |
| View_Marketing_Rewards_Associations | Default | 3 of 4 |
| Read_access_on_New_Feature_Associations | Default | 3 of 4 |
| Aligner_OEM_Support_Case | Optional | 2 of 4 |

### Profile: MFG DC Basic Profile (11 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000000efgEAAQ (MFG DC Basic companion PS) | Default | All 11 users |
| SFMapsPlatformIntegrationUser | Default | 9 of 11 |
| Dot_Basic_Permission | Optional | 6 of 11 |
| Dot_Compliance_Light | Optional | 6 of 11 |

### Profile: MFG CRB Profile (10 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000002brWcAAI (MFG CRB companion PS) | Default | All 10 users |
| CRB_Permission | Default | All 10 users |
| uAssistant_Assignment | Default | 7 of 10 (uAssist technicians only) |
| Encrypted_Field_Access | Default | 7 of 10 |
| Dot_Basic_Permission | Default | 8 of 10 |
| Dot_Compliance_Light | Default | 8 of 10 |
| X00e6g000002brVKAAY (uAssist CRB Team PS) | Optional | 6 of 10 (uAssist technicians) |

### Profile: uLab uAssist Team (19 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000000vW1zAAE (uAssist Team companion PS) | Default | All 19 users |
| Dot_Basic_Permission | Default | 17 of 19 |
| Dot_Compliance_Light | Default | 17 of 19 |
| uAssistant_Assignment | Default | 17 of 19 |
| Encrypted_Field_Access | Default | 17 of 19 |
| Chat_Functionality_Access | Optional | 11 of 19 |
| uAssist_Services | Optional | 2 of 19 |

### Profile: uLab uAssist Lead & Sr. Trainer (4 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000000vWjqAAE (uAssist Lead companion PS) | Default | All 4 users |
| uAssistant_Assignment | Default | All 4 users |
| Encrypted_Field_Access | Default | All 4 users |
| Access_to_uAssist | Default | 3 of 4 |
| uAssist_Services | Default | 3 of 4 |

### Profile: uAssist CRB Team (8 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000002brVKAAY (uAssist CRB Team companion PS) | Default | All 8 users |
| Dot_Basic_Permission | Default | All 8 users |
| Dot_Compliance_Light | Default | All 8 users |
| uAssistant_Assignment | Default | All 8 users |
| Encrypted_Field_Access | Default | All 8 users |
| CRB_Permission | Default | All 8 users |
| PSG for Profile uLab uAssist Team | Optional | 2 of 8 (Stephany Merizalde, Jemmily Guevara) |

### Profile: uLab DC SW Engineering (3 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000002brWXAAY (DC SW Eng companion PS) | Default | All 3 users |
| Edit_Reports_Dashboards | Default | All 3 users |
| Dot_Basic_Permission | Default | All 3 users |
| Dot_Compliance_Light | Default | All 3 users |
| uAssistant_Assignment | Default | All 3 users |
| Encrypted_Field_Access | Default | All 3 users |
| SW_Team_CRB_Permission | Optional | 1 of 3 (Andrew Liu) |
| Access_to_uAssist_workflow_and_Metrics | Optional | 1 of 3 (Andrew Liu) |

### Profile: Dot Compliance Basic Profile (18 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000000ytTvAAI (DC Basic companion PS) | Default | All 18 users |
| Dot_Basic_Permission | Optional | 9 of 18 |
| Dot_Compliance_Light | Optional | 9 of 18 |

### Profile: uLab Finance & HR (2 active users: Anne Ren, Brett Murphy)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000000ZmnDAAS (Finance & HR companion PS) | Default | All 2 users |
| Dot_Basic_Permission | Default | All 2 users |
| Dot_Compliance_Light | Default | All 2 users |

### Profile: uLab Quality & Regulatory (3 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000000aHxOAAU (QA/RA companion PS) | Default | All 3 users |
| Dot_Basic_Permission | Default | All 3 users |
| Dot_Compliance_Light | Default | All 3 users |
| DC-QA, DC-StdProfile, DC-Supplier, DC-AuditCrt, DC-Classroom, DC-ProtoBuild, DC-BatchCrt, DC-BatchRO, DC-MaintCrt, DC-DocContrib | Default | All 3 users |
| xact_Document_Revision_Protocol_Execution | Default | All 3 users |
| Document_Center | Default | All 3 users |
| Edit_Reports_Dashboards | Default | All 3 users |
| Edit_Reports_Dashboards_inc_Public | Default | All 3 users |
| Training_Coordinator | Default | All 3 users |
| PSG for Profile uLab Quality & Regulatory | Default | 0 of 3 (not seen in active users) |

### Profile: uLab Chief Financial Officer (2 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000002br4vAAA (CFO companion PS) | Default | All 2 users |
| Exec_Access | Default | All 2 users |
| SKU_Requests_Access | Default | All 2 users |
| View_Marketing_Rewards_Associations | Default | All 2 users |
| Dot_Basic_Permission | Default | All 2 users |
| Dot_Compliance_Light | Default | All 2 users |

### Profile: uLab Marketing (2 active users)

| Permission Set / Group | Type | Assigned to |
|------------------------|------|-------------|
| X00e6g000000ypWQAAY (Marketing companion PS) | Default | All 2 users |
| Pardot | Default | All 2 users |
| Dot_Basic_Permission | Default | All 2 users |
| Dot_Compliance_Light | Default | All 2 users |
| Account_Contact_Management | Default | All 2 users |
| Absorb_LMS_Standard_User_Complete | Optional | 1 of 2 (Johanna) |
| Inside_Sales_Target | Optional | 1 of 2 (Johanna) |

---

## uAssistant Field Analysis

### Active Users with uAssistant__c = true

| User | Profile | Role |
|------|---------|------|
| Elsie Tafur | uLab uAssist Lead & Sr. Trainer | uAssist Manager |
| Robin Craycraft | uLab uAssist Lead & Sr. Trainer | Senior Clinical Trainer |
| Lizani Velasquez | uLab uAssist Lead & Sr. Trainer | uAssist Team Lead |
| Joy Hayes | uLab Clinical Training & Development | Marketing Manager |
| Elisa Avellan | uLab uAssist Team | uAssist Team Lead |
| Arianna Paz | uLab uAssist Team/Clinical Review | uAssist Treatment Planner |
| Arianna Bourne | uLab uAssist Team | uAssist Technician |
| Camila Vallejo | uLab uAssist Team | uAssist Technician |
| Carolina Nunez | uLab uAssist Team | uAssist Technician |
| Daniela Chavez | uLab uAssist Team | uAssist Technician |
| Fiorella Rojas | uLab uAssist Team | uAssist Technician |
| Jemmily Guevara | uLab uAssist Team | uAssist Technician |
| Paulette Tumbaco | uLab uAssist Team | uAssist Technician |
| Rafael Ramirez | uLab uAssist Team | uAssist Technician |
| Renata Ardito | uLab uAssist Team | uAssist Technician |
| Ronald Ortega | uLab uAssist Team | uAssist Technician |
| Steven Fernandez | uLab uAssist Team | uAssist Treatment Planner |
| Tania Roman | uLab uAssist Team | uAssist Technician |
| Viviana Salas | uLab uAssist Team | uAssist Technician |
| Anibal Arteaga | uAssist CRB Team | uAssist Technician |
| Cristhian Andrade | uAssist CRB Team | uAssist Treatment Planner |
| David Garcia | uAssist CRB Team | uAssist Technician |
| Giovanni Freire | MFG CRB Profile | uAssist Technician |
| Karla Bodero | MFG CRB Profile | uAssist Technician |
| Maria Aguilar | MFG CRB Profile | uAssist Technician |
| Melany Sanchez | MFG CRB Profile | uAssist Technician |
| Stephany Merizalde | uAssist CRB Team | uAssist Technician |

> **Total active users with uAssistant__c = true: 27**

### Profiles with uAssistant = true Users

| Profile | # Active with uAssistant = true |
|---------|--------------------------------|
| uLab uAssist Team | 15 |
| uAssist CRB Team | 4 |
| MFG CRB Profile | 4 |
| uLab uAssist Lead & Sr. Trainer | 3 |
| uLab Clinical Training & Development | 1 |

### Roles Correlating with uAssistant = true

| Role | Count |
|------|-------|
| uAssist Technician | 17 |
| uAssist Treatment Planner | 3 |
| uAssist Team Lead | 2 |
| uAssist Manager | 1 |
| Senior Clinical Trainer | 1 |
| Marketing Manager (Joy Hayes — anomaly) | 1 |

### Profile + Role Combinations Where uAssistant Is Always true

| Profile | Role | uAssistant always = true? |
|---------|------|--------------------------|
| uLab uAssist Team | uAssist Technician | **YES** (all 10 active technicians in this profile = true) |
| uAssist CRB Team | uAssist Technician | **YES** |
| MFG CRB Profile | uAssist Technician | **YES** |
| uLab uAssist Lead & Sr. Trainer | uAssist Manager | **YES** |
| uLab uAssist Lead & Sr. Trainer | uAssist Team Lead | YES |
| uLab uAssist Lead & Sr. Trainer | Senior Clinical Trainer | YES (Robin Craycraft) |
| uLab Clinical Training & Development | Marketing Manager | **Anomaly** — Joy Hayes has uAssistant=true but role=Marketing Manager. This is the ONLY non-uAssist role with uAssistant=true among active users. |

> **Finding:** `uAssistant__c = true` is a near-perfect predictor of profiles `uLab uAssist Team`, `uAssist CRB Team`, `MFG CRB Profile` (CRB technician slots), and `uLab uAssist Lead & Sr. Trainer`. The only exception is Joy Hayes (uLab Clinical Training & Development, Marketing Manager role) — flagged as anomaly.

---

## Anomalies (Active Users Only)

### 6.1 — Active Users with No Role Assigned

| User | Email | Profile |
|------|-------|---------|
| Platform Integration User | noreply@salesforce.com | Automated Process |
| Automated Process | rsandoval@... | Automated Process |
| System | automatedcase@... | Automated Process |
| Data.com Clean | automatedclean@... | Automated Process |
| Api User | rsmith@ulabsystems.com | uLab SysAdmin |
| Tony Stark | okta-salesforce@ulabsystems.com | uLab SysAdmin |
| Absorb LMS | ruben@ulabsystems.com | uLab SysAdmin |
| Okta Svc | okta.svc@ulabsystems.com | uLab SysAdmin |
| Swoogo API | andrew.blair@ulabsystems.com | uLab SysAdmin |
| Kumar Albert | kumar.albert@ulabsystems.com | uLab SysAdmin |
| dot admin | dqs@dotbcs.com | System Administrator |
| Kaviya Natarajan | kaviyan@unitedtechno.com | System Administrator |
| Kasirajan Alayappan | kasirajan.alayappan@ulabsystems.com | System Administrator |
| Meshak Michel | meshakm@unitedtechno.com | System Administrator |
| Sandip Patel | sandip.patel@ulabsystems.com | System Administrator |
| Laya Nallavelli | laya.nallavelli@ulabsystems.com | System Administrator |
| Integration User | noreply@salesforce.com | Analytics Cloud Integration |
| Security User | noreply@salesforce.com | Analytics Cloud Security |
| Insights Integration | insightsintegration@... | Sales Insights Integration |
| SmileDesignUniversity Site Guest User | smiledesign@... | SmileDesignUniversity Profile |
| Karthikeyan Gandhi | karthikeyan.gandhi@ulabsystems.com | IdeasTeam |
| Monish Bakthavachalam | monish.bakthavachalam@ulabsystems.com | IdeasTeam |
| Irene Rojas | irene.rojas@ulabsystems.com | uLab uAssist Lead & Sr. Trainer |
| Don Sharma | don.sharma@ulabsystems.com | Standard User |
| Steven Fernandez | steven.fernandez@ulabsystems.com | uLab uAssist Team |
| Rafael Ramirez | rafael.ramirez@ulabsystems.com | uLab uAssist Team |

> 🔴 **Notable:** Irene Rojas (uLab uAssist Lead & Sr. Trainer) has no role. This seems like an oversight since she is an active uAssist consultant — should be assigned the uAssist Manager role.

### 6.2 — Active Users with No Permission Sets Assigned

| User | Profile | Role |
|------|---------|------|
| System (automatedcase) | Automated Process | — |
| Automated Process (rsandoval) | Automated Process | — |
| Don Sharma | Standard User | System Administrator |
| SmileDesignUniversity Site Guest User | SmileDesignUniversity Profile | — |

> *(Note: Guest Users and some Automated Process accounts legitimately have no PS assignments.)*

### 6.3 — Active Users with PS Count Significantly Above Profile Average

**Profile average PS counts (active users only):**

| Profile | Avg PS Count |
|---------|-------------|
| uLab Sales Manager | ~8 |
| MFG DC Basic Profile | ~3 |
| uLab uAssist Team | ~5 |
| System Administrator | ~4 (excluding Ruben/Alberto) |

**Outliers:**

| User | Profile | PS Count | Profile Avg | Notes |
|------|---------|----------|-------------|-------|
| Ruben Smith | System Administrator | ~35+ | ~4 | **Extreme outlier** — Director of Technology & Services with every administrative PS |
| Alberto Cordero | System Administrator | ~35+ | ~4 | **Extreme outlier** — Platform Solution Architect |
| Lori Oliver | uLab Quality & Regulatory | ~20 | ~12 | Above average for QA profile |
| Janna Nelson | uLab Clinical Training & Dev | ~12 | ~6 | High for Clinical profile |
| Jason Kirsch | uLab Clinical Training & Dev | ~11 | ~6 | High for Clinical profile |
| Johanna Beckmen | uLab Marketing | ~22 | ~8 | Very high — VP of Marketing |
| Michael Hawkey | uLab Client Services | ~10 | ~5 | Above average for CS |

### 6.4 — Username Naming Convention Violations

Convention expected: `firstname.lastname@ulabsystems.com`

| User | Username | Violation |
|------|---------|-----------|
| Platform Integration User | noreply@salesforce.com | System account — acceptable |
| Automated Process | rsandoval@00d6g000003v4wgeaq | Non-standard — system |
| System | automatedcase@00d6g000003v4wgeaq.ext | Non-standard — system |
| Integration User | noreply@salesforce.com | System — acceptable |
| Security User | noreply@salesforce.com | System — acceptable |
| Api User | rsmith@ulabsystems.com | No first.last format; alias is "ApiUser" |
| Tony Stark | okta-salesforce@ulabsystems.com | No first.last format |
| Sandip Patel | sandip.patel@ulabsystems.com | ✅ Correct |
| Kaviya Natarajan | kaviyan@unitedtechno.com | Missing last name, external domain |
| Kasirajan Alayappan | kasirajan.alayappan@ulabsystems.com | ✅ Correct |
| Meshak Michel | meshakm@unitedtechno.com | Truncated first name, external domain |
| dot admin | dqs@dotbcs.com | External vendor, non-standard |
| Absorb LMS | ruben@ulabsystems.com | **⚠️ CONFLICT** — Same email as Ruben Smith |
| Swoogo API | andrew.blair@ulabsystems.com | **⚠️ CONFLICT** — Same email as Andrew Blair (inactive) |

### 6.5 — Suspicious / Placeholder Users That Are Active

| User | Email | Alias | Notes |
|------|-------|-------|-------|
| Tony Stark | okta-salesforce@ulabsystems.com | Jarvis | Fictional name — Okta integration service account |
| Api User | rsmith@ulabsystems.com | ApiUser | Generic service account name |
| Absorb LMS | ruben@ulabsystems.com | absorb | **Uses same email as Ruben Smith (Director of Technology)** — potential SSO conflict |
| Swoogo API | andrew.blair@ulabsystems.com | swoogo | **Uses same email as Andrew Blair (inactive SysAdmin)** |
| dot admin | dqs@dotbcs.com | dadmi | External Dot Compliance vendor account — active |
| System | automatedcase@... | autocase | Auto-generated — acceptable |
| Kumar Albert | kumar.albert@ulabsystems.com | Kumar.Al | Empty title, no department — real person or placeholder? |

> **🔴 Critical:** `Absorb LMS` and `Ruben Smith` share the same email `ruben@ulabsystems.com`. This can cause authentication conflicts in SSO-enabled orgs.

---

## Role Hierarchy (Roles with Active Users)

Using the `ParentRoleId` chain from `UserRole.csv`, the following tree shows the hierarchy for roles with at least one active user. Only populated branches are shown.

```
System Administrator (00E6g000000p4ExEAI)  ← root
├── President (00E6g000000lKL0EAM)  [Charlie Wen, Gary Les]
│   ├── Sr. Director of Product Development (00E6g000000lbl0EAA)
│   │   └── Software Engineer (00E6g000000lblUEAQ)  [Junru Zhao, Ray Ma, Jing Yang, Alex Riley, Andrew Liu, Frank Wu, Wei Hongyan]
│   ├── Sr. Director of SW Engineering (00E6g000000lbkvEAA)
│   ├── Director of SW Engineering China (00E6g000000lbl5EAA)  [Andrew Liu]
│   ├── Sr Director, Regulatory Affairs and Quality Assurance (00E6g000000lzSYEAY)  [Mia Li]
│   ├── Chief Information Officer (00E6g000000EN0cEAG)
│   │   ├── Senior Director - IT (00E6g000000ljLbEAI)  [Shawn Powers]
│   │   ├── Director of IT (00E6g000000lzSTEAY)  [Stephane Soucy]
│   │   └── IT Consultant (00E6g000000ljMeEAI)  [Karthikeyan Gandhi, Monish Bakthavachalam]
│   └── Associate Director of User Experience and Interfaces
│       └── UI Designer  [Simone Park]
├── Chief Executive Officer (00E6g000000lbkqEAA)  [Gary Les]
│   ├── Chief Financial Officer (00E6g000000p4lwEAA)  [Hal Beckham, Michael Winburn]
│   │   ├── Accounting Consultants (00E6g000000lKL5EAM)  [Jairo Torres]
│   │   ├── Senior Manager of Accounting  [Anne Ren, Brett Murphy]
│   │   └── Human Resource & Office Manager (00E6g000000p4m1EAA)  [Mandy Levi]
│   ├── Chief Commercial Officer (00E6g000000pDlWEAU)
│   │   ├── Clinical Training Manager (00E6g000000p4G5EAI)
│   │   │   ├── Marketing Manager (00E6g000000p4GyEAI)  [Joy Hayes]
│   │   │   ├── Senior Clinical Trainer (00E6g000000lzHaEAI)  [Robin Craycraft]
│   │   │   ├── Integration Specialist (00E6g000000QOqrEAG)  [Jason Kirsch, Janna Nelson, Jennifer Bigelow, Kathya Alferez]
│   │   │   └── uAssist Manager (00E6g000000lzSiEAI)  [Elsie Tafur, Irene Rojas]
│   │   │       ├── uAssist Team Lead (00E6g000000lzSdEAI)  [Lizani Velasquez, Elisa Avellan]
│   │   │       │   └── uAssist Tech Lead (00E6g000000lzSnEAI)
│   │   │       │       └── uAssist Technician (00E6g000000lzSsEAI)
│   │   │       │           [Melany Sanchez, Maria Aguilar, Karla Bodero, Giovanni Freire,
│   │   │       │            Anibal Arteaga, Stephany Merizalde, David Garcia, Angelo Contreras,
│   │   │       │            Tania Roman, Viviana Salas, Rafael Ramirez, Marion Gonzalez,
│   │   │       │            Fiorella Rojas, Renata Ardito, Carolina Nunez, Camila Vallejo, Ronald Ortega]
│   │   │       └── uAssist Treatment Planner (00E6g000000lj1gEAA)
│   │   │           [Steven Fernandez, Arianna Paz, Cristhian Andrade]
│   │   ├── Sr Vice President - Sales (00E6g000000lbk7EAA)
│   │   │   └── Sales Director (00E6g000000EMD2EAO)  [Rick Geracitano, Joel Siegel]
│   │   │       ├── Sales Director - West (00E6g000000p4F2EAI)
│   │   │       │   └── Regional Sales Manager West  [Annie Thompson, Jeff Nolte, Glenda Denton,
│   │   │       │                                      Michelle Bourgeois-Hager, Max Ward, Darren Rowland]
│   │   │       ├── Sales Director - East (00E6g000000ELaEEAW)
│   │   │       │   └── Regional Sales Manager East  [Paul Morrison, David Ward, Evan Grzelak,
│   │   │       │                                      Sean Bickford, James Van Hoose, Tyler Nazar, Tommy MacDonald]
│   │   │       └── Sales Director - Central
│   │   └── Senior Director Marketing (00E6g000000lbmSEAQ)  [Johanna Beckmen]
│   │       └── Marketing Associate (00E6g000000lbmcEAA)  [Riley Burg]
│   └── Executive VP Manufacturing (00E6g000000lbkMEAQ)
│       ├── Director Manufacturing (00E6g000000twXUEAY)
│       │   └── Manager of Manufacturing Operations (00E6g000000lblZEAQ)  [Douglas Kelly Shepherd]
│       │       ├── Associate Digital Dental Technician  [Amber Fondren, Colby Copeland, Parviz Casino]
│       │       ├── Manufacturing Support Specialist II  [Brandon Church, Van Cochran, Stephen Rutledge,
│       │       │                                         Soraya Tedford, Dawn Weakland, Chandra Freeman,
│       │       │                                         John Cortes Perez, Sylvia Powell, Jeff Britton, Jonathan Wilkes]
│       │       ├── Manufacturing Support Specialist  [John Namoc, Eligah Sledge, Brandon Irby, Romulus Flores]
│       │       ├── Manufacturing Technician I  [Carlo Benito]
│       │       └── Manufacturing Technician II  [Edwin Ermitano, Rodelio Matutino, Tai Nguyen]
│       └── Principal Advisor Manufacturing and Quality (00E6g000000lbm3EAA)  [Dan Stearnes]
├── Head of Quality and Regulatory (00E6g000000lbkgEAA)
│   ├── Sr. Director of Quality (00E6g000000lbkbEAA)
│   │   └── Quality Control Inspector  [Dawn Weakland]
│   └── QA/RA (00E6g000000pA2hEAE)  [Lori Oliver, Jerico Briones, Aswinraj Srinivasan]
├── East Sales Manager & Analytics Guy (00E6g000000lhddEAA)  [Patrick McCarthy]
├── AA CS (00ERh0000040m3xMAA)  [Joanne Padula]
│   └── Canada Sales Manager  [Darren Rowland, Tyler Nazar]
├── Controller, ANZ (00E6g000000lzGwEAI)  [Jeanne Wu]
│   └── ANZ VP of Sales and Managing Director (00E6g000000lzGrEAI)  [Jacqueline Doon]
│       └── Development Specialist, ANZ  [Steve Sutherland]
└── Mechanical Engineer roles
    ├── Jonathan Rodgers — Mechanical Engineer
    └── William Guerin — Mechanical Engineer
```

---

## Summary Statistics

| Metric | Count |
|--------|-------|
| **Total active users** | 128 |
| **Active humans (real employees/contractors)** | ~105 |
| **Active service/system/integration accounts** | ~23 |
| **Active users with uAssistant__c = true** | 27 |
| **Profiles with active users** | 24 |
| **Roles assigned to active users** | 47 distinct roles |
| **Active users with no role** | 26 (mostly system accounts) |
| **Active users with suspicious/test names** | 5 |
| **Email conflicts (shared email, different users)** | 2 pairs |
| **PSG assignments on active users** | 3 (PSG for Profile uLab uAssist Team × 2; Dot C Basic-Light × 1) |

---

## Key Findings

1. **uAssistant correlation is extremely strong**: Profiles `uLab uAssist Team`, `uAssist CRB Team`, `MFG CRB Profile` (technician roles), and `uLab uAssist Lead & Sr. Trainer` = uAssistant always true. Joy Hayes is the ONLY exception (Clinical Training profile with Marketing Manager role).

2. **Duplicate email conflict**: `Absorb LMS` and `Ruben Smith` both use `ruben@ulabsystems.com`. In an SSO/Okta environment this is a critical risk.

3. **Permission Set Groups are barely used**: Only 3 PSG assignments exist for active users (2× PSG for Profile uLab uAssist Team on Stephany Merizalde and Jemmily Guevara, 1× Dot C Basic-Light on Jeff Britton). PSGs are defined but not widely deployed.

4. **Profile-companion Permission Sets**: Salesforce auto-generates a PS for every profile (the `X00...` pattern). Almost every active user has exactly one of these profile-companion PSes as their baseline.

5. **Power users**: Ruben Smith and Alberto Cordero (both System Administrator profile) have 30+ PS assignments each — the highest in the org. This is expected for platform architects/admins.

6. **uAssist CRB Team profile** is the cleanest and most consistent profile: every active user has an identical base PS stack (companion PS + DC-Basic + DC-Light + uAssistant_Assignment + Encrypted_Field_Access + CRB_Permission).

7. **MFG CRB Profile dual-use**: This profile is used for both manufacturing (Colby Copeland, Parviz Casino) AND uAssist technicians (Karla Bodero, etc.). The uAssist users have the extra `X00e6g000002brVKAAY` (uAssist CRB Team companion PS) stacked on top, which is the differentiator.
