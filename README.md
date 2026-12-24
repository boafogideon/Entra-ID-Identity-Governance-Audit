# Automated Identity Governance & Access Auditing

## Project Overview

This project simulates an enterprise identity environment using Microsoft Entra ID and PowerShell to automate access auditing, identify identity security risks, and generate compliance reports.

## Objectives
- Establish role-based access control (RBAC).
- Audit user accounts and security group memberships.
- Detect excessive and unauthorized access.
- Automate security assessments using Microsoft Graph PowerShell.
- Generate audit reports and remediation recommendations.
## Technologies Used
- Microsoft Entra ID
- PowerShell
- Microsoft Graph
- Microsoft Excel
- GitHub

## Phase 1: Identity Lab Configuration

### 1.1 Microsoft Entra ID Environment

Established a Microsoft Entra ID Free tenant to
simulate an enterprise identity environment for
automated access auditing and security assessments.
<img width="1916" height="802" alt="01-Entra-ID-Environment-Redacted" src="https://github.com/user-attachments/assets/5f19a731-11e1-441f-8ca1-23ed77da2e20" />

### 1.2 Security Group Configuration

Created four department-based security groups in
Microsoft Entra ID to establish a role-based
access control (RBAC) baseline.

| Security Group | Department |
| --- | --- |
| HR-Users | Human Resources |
| Finance-Users | Finance |
| IT-Users | Information Technology |
| Sales-Users | Sales |
<img width="1917" height="862" alt="image" src="https://github.com/user-attachments/assets/49e2444a-2ae4-4afa-8748-2a78e34d3566" />

Each group was configured with assigned membership.
These groups will serve as the baseline for
identifying unauthorized and excessive access
through automated PowerShell audits.
### 1.3 Test User Provisioning

Provisioned six fictional employee accounts across
IT, Human Resources, Finance, and Sales.
<img width="1917" height="797" alt="image" src="https://github.com/user-attachments/assets/96a026e3-d0b1-4b5e-8c5b-cf188e108143" />

Configured department attributes and security
group memberships to simulate an enterprise
role-based access control environment.

Introduced intentional access discrepancies to
test the effectiveness of automated identity
security auditing and least privilege validation.
## Phase 2: PowerShell and Microsoft Graph Integration

### 2.1 PowerShell Environment Setup

Installed PowerShell 7 and the required Microsoft
Graph PowerShell modules to support automated
identity and access auditing.
<img width="1462" height="747" alt="sc4" src="https://github.com/user-attachments/assets/8185bf2c-4b6d-4b8c-9f0f-09ba6ad712c0" />

Verified the installation of the Authentication,
Users, and Groups modules.
### 2.2 Microsoft Graph Authentication

Established a connection between PowerShell and
Microsoft Entra ID using Microsoft Graph.

Configured read-only delegated permissions to
retrieve user information and security group
memberships while following least privilege principles.
<img width="1460" height="746" alt="image" src="https://github.com/user-attachments/assets/37460e6c-42f0-4291-950f-8223a1c95b0c" />

### 2.3 User Inventory

Retrieved six employee accounts from Microsoft
Entra ID using Microsoft Graph PowerShell.

Collected display names, department attributes,
and account statuses to establish an identity
inventory for automated access auditing.
<img width="1470" height="731" alt="sc6" src="https://github.com/user-attachments/assets/9a6aa9c3-3aef-47bd-a160-a25279cbda90" />

### 2.4 Security Group Inventory

Retrieved and verified four department-based
security groups using Microsoft Graph PowerShell.
Established a security group inventory for
automated access validation.
<img width="1470" height="676" alt="image" src="https://github.com/user-attachments/assets/64d41771-abf3-40f6-b91e-de1c4150d072" />
### 2.5 Group Membership Inventory

Retrieved employee security group memberships
using PowerShell loops and Microsoft Graph.

Compared departmental information against
assigned security groups to identify excessive,
incorrect, and missing access permissions.
<img width="1467" height="701" alt="image" src="https://github.com/user-attachments/assets/d9a0b919-e8ef-4874-a360-1a79dbae453b" />

## Phase 3: Automated Identity Access Auditing

Developed a reusable PowerShell script using
Microsoft Graph to evaluate employee access
against departmental security group requirements.

### Audit Capabilities

- Excessive access detection
- Missing access detection
- Disabled account membership detection
- Department-based access validation

### Audit Results

| Metric | Result |
|---|---|
| Employees audited | 6 |
| Compliant employees | 4 |
| Noncompliant employees | 2 |
| Access discrepancies | 3 |
| Compliance rate | 66.7% |
<img width="1457" height="677" alt="sc9" src="https://github.com/user-attachments/assets/1087d660-a7c7-4ea5-bcf1-eb03dcc35bd6" />

## Phase 4: Automated Audit Reporting

Generated CSV reports using PowerShell to
document identity audit results and access
control discrepancies.

### 4.1 Identity Audit Report

Generated a comprehensive report containing
employee information, account status, expected
access, actual group memberships, and compliance
status.
<img width="1901" height="1007" alt="sc10" src="https://github.com/user-attachments/assets/ed85a3b3-9a80-4fd6-a836-79b8a6b8782b" />

### 4.2 Access Findings Report

Generated a filtered report containing only
employees with access discrepancies to support
risk assessment, remediation, and access reviews.
<img width="1911" height="987" alt="sc11" src="https://github.com/user-attachments/assets/b454b440-e013-482f-a108-83e50d43465b" />

## Phase 5: Access Remediation and Validation

### 5.1 Disabled Account Detection

Simulated incomplete employee offboarding by
disabling an employee account while retaining
its existing security group membership.

Reran the automated audit script and successfully
identified the retained group membership.
<img width="1457" height="625" alt="image" src="https://github.com/user-attachments/assets/deb85059-7e78-4471-aeee-328123796141" />

### 5.2 Access Remediation and Validation

Remediated identified access discrepancies
through Microsoft Entra ID by removing excessive
group memberships, restoring required access,
and completing simulated employee offboarding.

Reran the automated PowerShell audit to verify
the effectiveness of remediation activities.

| Metric | Before remediation | After remediation |
|---|---|---|
| Accounts audited | 6 | 6 |
| Compliant accounts | 3 | 6 |
| Noncompliant accounts | 3 | 0 |
| Access findings | 4 | 0 |
| Compliance rate | 50% | 100% |
<img width="1467" height="605" alt="image" src="https://github.com/user-attachments/assets/fc61a7d3-872f-402d-8e61-718bf00ac863" />
<img width="1907" height="986" alt="image" src="https://github.com/user-attachments/assets/6dcb014a-892b-475b-bad8-c471850cfc53" />

## Conclusion

Successfully developed and tested an automated
identity governance and access auditing solution
using Microsoft Entra ID, Microsoft Graph,
and PowerShell.

The project demonstrated automated access
validation, least privilege enforcement, access
reviews, offboarding validation, audit reporting,
and remediation verification.

## Project Scope

This project uses six fictional employees and
four departmental security groups in a lab
environment. Compliance results reflect the
defined lab access policy, not a formal
enterprise compliance assessment.
