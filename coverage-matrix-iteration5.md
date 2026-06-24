# MigrationIteration1 Executable Coverage Matrix

| Component | Source Legacy Artifact | Analyzed | Mapped | Migrated | Verified |
|---|---|---:|---:|---:|---:|
| Smoke suite | `PC_Motor_SmokeTest_Motor_CreatePolicyUsingAnnualBillingType.java` | Yes | Yes | Yes | Partial |
| Browser bootstrap | `BaseTest.java` | Yes | Yes | Yes | Partial |
| Login flow | `BaseTest.AuthenticateLogin(...)` | Yes | Yes | Yes | Partial |
| Windows auth hook | `BaseTest.Authentication_AUTOIT(...)` | Yes | Yes | Partial | No |
| Account navigation | `PC_TopMenu.java` | Yes | Yes | Yes | Partial |
| Side menu navigation | `SideMenu.java` | Yes | Yes | Yes | Partial |
| Enter Account Information | `PC_EnterAccountInformation_Page.java` | Yes | Yes | Yes | Partial |
| Create Account | `PC_CreateAccount_Page.java` | Yes | Yes | Yes | Partial |
| Account File Summary | `PC_AccountFileSummary_Page.java` | Yes | Yes | Yes | Partial |
| New Submissions | `PC_NewSubmissions_Page.java` | Yes | Yes | Yes | Partial |
| Policy Info | `PC_PolicyInfo_Page.java` | Yes | Yes | Yes | Partial |
| Motor Coverables | `PC_CoverablesOfPolicy_Motor_Page.java` | Yes | Yes | Yes | Partial |
| Risk Analysis | `PC_RiskAnalysis_Page.java` | Yes | Yes | Yes | Partial |
| Policy Review | `PC_PolicyReview_Page.java` | Yes | Yes | Yes | Partial |
| Quote | `PC_Quote_Page.java` | Yes | Yes | Yes | Partial |
| Payments | `PC_Payments_Page.java` | Yes | Yes | Yes | Partial |
| Submission Bound | `PC_SubmissionBound_Page.java` | Yes | Yes | Yes | Partial |
| Summary/logout | `PC_Summary_Page.java`, `MyActivities_Page.java` | Yes | Yes | Partial | Partial |
| Generic helper runtime | `GenericFunctions.java` | Yes | Yes | Partial | No |
| PC generic runtime | `PC_GenericFunctions.java` | Yes | Yes | Partial | No |
| Test data migration | Excel workbooks | Yes | Yes | Yes | Partial |
| Execution config | `CONSTANTS.java`, workbook config | Yes | Yes | Yes | Partial |
| Local secrets pattern | credentials workbook / constants | Yes | Yes | Yes | Partial |
| Preflight validation | N/A new hardening layer | N/A | Yes | Yes | Yes |
| Headless browser support | Browser setup in `BaseTest.java` | Yes | Yes | Yes | Partial |

## Status meaning
- **Analyzed**: legacy source was inspected.
- **Mapped**: a target migration destination/design exists.
- **Migrated**: an executable or semi-executable artifact exists in `MigrationIteration1/`.
- **Verified**: manually or structurally validated in the migration workspace; not equivalent to full AUT runtime validation.
