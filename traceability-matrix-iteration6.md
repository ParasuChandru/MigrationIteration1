# MigrationIteration1 Traceability Matrix

| Generated Artifact | Purpose | Legacy Source Reference | Status |
|---|---|---|---|
| `tests/pc_motor_smoke_tests.robot` | Migrated smoke suite | `PC_Motor_SmokeTest_Motor_CreatePolicyUsingAnnualBillingType.java` | generated |
| `resources/keywords/common_keywords.robot` | Common framework and setup keywords | `BaseTest.java`, `PC_TopMenu.java`, `SideMenu.java` | generated |
| `resources/keywords/policycenter_keywords.robot` | PolicyCenter business keywords | page object classes under `com/guidewire/policycenter` | generated |
| `resources/pages/policycenter_pages.robot` | Page/locator imports | page object classes under `com/guidewire/policycenter` | generated |
| `resources/locators/common.yaml` | Shared navigation locators | `PC_TopMenu.java`, `SideMenu.java`, `MyActivities_Page.java` | generated |
| `resources/locators/policycenter_login.yaml` | Login locators | `BaseTest.AuthenticateLogin(...)` | generated |
| `resources/locators/policycenter_enter_account_information.yaml` | Enter Account Information locators | `PC_EnterAccountInformation_Page.java` | generated |
| `resources/locators/policycenter_create_account.yaml` | Create Account locators | `PC_CreateAccount_Page.java` | generated |
| `resources/locators/policycenter_account_file_summary.yaml` | Account File Summary locators | `PC_AccountFileSummary_Page.java` | generated |
| `resources/locators/policycenter_new_submissions.yaml` | New Submissions locators | `PC_NewSubmissions_Page.java` | generated |
| `resources/locators/policycenter_policy_info.yaml` | Policy Info locators | `PC_PolicyInfo_Page.java` | generated |
| `resources/locators/policycenter_motor_coverables.yaml` | Motor Coverables locators | `PC_CoverablesOfPolicy_Motor_Page.java` | generated |
| `resources/locators/policycenter_risk_analysis.yaml` | Risk Analysis locators | `PC_RiskAnalysis_Page.java` | generated |
| `resources/locators/policycenter_policy_review.yaml` | Policy Review locators | `PC_PolicyReview_Page.java` | generated |
| `resources/locators/policycenter_quote.yaml` | Quote locators | `PC_Quote_Page.java` | generated |
| `resources/locators/policycenter_payments.yaml` | Payments locators | `PC_Payments_Page.java` | generated |
| `resources/locators/policycenter_submission_bound.yaml` | Submission Bound locators | `PC_SubmissionBound_Page.java` | generated |
| `libraries/config_loader.py` | Config/environment loader | `CONSTANTS.java`, workbook environment config | generated |
| `libraries/data_loader.py` | YAML data loader | Excel test data access pattern | generated |
| `libraries/legacy_excel_adapter.py` | Transitional Excel adapter | `Xls_ReadWrite.java` | generated |
| `libraries/policycenter_helpers.py` | Date and label-value parsing helpers | `GenericFunctions.java` | generated |
| `libraries/policycenter_runtime.py` | Dynamic locator and field fill runtime | `GenericFunctions.java`, `PC_GenericFunctions.java` | generated |
| `libraries/policycenter_auth.py` | Login/auth adapter | `BaseTest.AuthenticateLogin(...)`, `Authentication_AUTOIT(...)` | generated |
| `libraries/browser_manager.py` | Browser startup and headless handling | `BaseTest.BrowserSetUp(...)` | generated |
| `libraries/preflight_checks.py` | Migration preflight validation | new hardening layer | generated |
| `data/yaml/motor_smoke.yaml` | Smoke scenario data | `PC_Motor_Testdata.xlsx` | generated |
| `data/yaml/applications.yaml` | App mapping data | `ApplicationsHub.xlsx` | generated |
| `data/yaml/users.yaml` | User credential indirection | `ApplicationsHub.xlsx` | generated |
| `data/yaml/execution.yaml` | Execution run-mode data | workbook run mode sheet | generated |
| `data/yaml/legacy-mapping.yaml` | Excel-to-YAML traceability | both legacy workbooks | generated |
| `config/environments.yaml` | environment URL config | `ApplicationsHub.xlsx` | generated |
| `config/execution.yaml` | execution config | `BaseTest.java`, workbook runtime choices | generated |
| `config/secrets.template.yaml` | secret template | credentials workbook pattern | generated |
| `config/secrets.local.template.yaml` | local secret bootstrap | credentials workbook pattern | generated |
| `tests/test_config_loader.py` | unit tests for config loader | new validation layer | generated |
| `tests/test_policycenter_helpers.py` | unit tests for helper parsing/date logic | new validation layer | generated |
| `tests/test_preflight_checks.py` | unit tests for preflight checks | new validation layer | generated |
