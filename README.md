# Secure EC2 Provisioning & Hardening (Terraform + Ansible)

## Goal
Prepare Infrastructure-as-Code and configuration management to provision an EC2 instance using Terraform and harden it using Ansible security best practices.

This project focuses on building the full workflow locally and preparing automation for cloud execution.

## Stack
- AWS EC2
- Terraform
- Ansible
- Linux

## What I Implemented (Completed Locally)
- Terraform configuration for EC2 provisioning
- Security Group design (SSH access)
- SSH key-based access setup
- Ansible inventory and ansible.cfg
- Ansible playbooks/roles for:
  - Non-root user creation
  - Disabling root SSH login
  - Firewall enablement
  - Docker installation
- Idempotent Ansible task structure
- Local validation of Ansible logic

## Current Status
- Infrastructure and Ansible automation prepared locally
- Cloud execution (Terraform apply on AWS + Ansible run on EC2) is pending

This project represents an infrastructure + configuration automation lab, with cloud execution planned as the final step.

## Intended Workflow
1. Provision EC2 using Terraform
2. Update inventory with EC2 public IP
3. Run Ansible playbooks over SSH
4. Verify server hardening manually

## Verification (after cloud execution)
- SSH login using non-root user
- Root login disabled
- Firewall active
- Docker installed


## Project Architecture
Developer
   │
   │ Run Terraform
   ▼
AWS Infrastructure
   │
   ├── EC2 Instance
   ├── Security Group
   ├── SSH Access
   │
   ▼
Ansible Configuration
   │
   ├── Install required packages
   ├── Configure firewall
   ├── Apply security hardening
   │
   ▼
Secure EC2 Server
- terraform/ → Infrastructure as Code
- ansible/ → Configuration management
- screenshots/ → Local testing and future cloud proof

## Repository Structure
secure-ec2-terraform-ansible
│
├── terraform
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── ansible
│   ├── inventory.yml
│   ├── ansible.cfg
│   └── roles
│
└── README.md

## Screenshots
See screenshots folder (local setup and automation preparation).
