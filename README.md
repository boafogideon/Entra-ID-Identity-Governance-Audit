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
- GitHub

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
| HR-Users | Human Resources |
| Finance-Users | Finance |
| IT-Users | Information Technology |
| Sales-Users | Sales |

Each group was configured with assigned membership.
These groups will serve as the baseline for
identifying unauthorized and excessive access
through automated PowerShell audits.

## Project Status

In progress.
