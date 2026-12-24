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

## Phase 1: Identity Lab Configuration

### 1.1 Microsoft Entra ID Environment

Established a Microsoft Entra ID Free tenant to
simulate an enterprise identity environment for
automated access auditing and security assessments.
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

Each group was configured with assigned membership.
These groups will serve as the baseline for
identifying unauthorized and excessive access
through automated PowerShell audits.
### 1.3 Test User Provisioning

Provisioned six fictional employee accounts across
IT, Human Resources, Finance, and Sales.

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

Verified the installation of the Authentication,
Users, and Groups modules.
### 2.2 Microsoft Graph Authentication

Established a connection between PowerShell and
Microsoft Entra ID using Microsoft Graph.

Configured read-only delegated permissions to
retrieve user information and security group
memberships while following least privilege principles.
<img width="1460" height="746" alt="image" src="https://github.com/user-attachments/assets/37460e6c-42f0-4291-950f-8223a1c95b0c" />



## Project Status

In progress.
