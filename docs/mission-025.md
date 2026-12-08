# Mission 025 — Private PostgreSQL RDS Deployment

**Date:** December 8, 2026  
**Project:** AWS High Availability Web Application  
**Region:** us-east-2 (Ohio)  
**Status:** Deployment and infrastructure verification complete

## 1. Objective

Deploy a secure, private Amazon RDS PostgreSQL database using Terraform to establish the database tier of a three-tier AWS architecture.

## 2. Architecture

The database was deployed within the existing VPC (10.0.0.0/16).

- Database subnet A: 10.0.21.0/24
- Database subnet B: 10.0.22.0/24
- Database subnet group: ha-webapp-db-subnet-group
- Database security group permits PostgreSQL traffic on TCP port 5432 from the application security group.
- Public database accessibility is disabled.
- Database credentials are managed through AWS Secrets Manager.

## 3. Database Configuration

| Parameter | Configuration |
|---|---|
| Database identifier | ha-webapp-db |
| Database name | webappdb |
| Engine | PostgreSQL |
| Engine version | 18.3 |
| Instance class | db.t4g.micro |
| Allocated storage | 20 GB |
| Storage type | gp3 |
| Storage encryption | Enabled |
| Availability Zone | us-east-2b |
| Multi-AZ | Disabled |
| Backup retention | 1 day |
| Public accessibility | Disabled |
| Port | 5432 |
| Infrastructure management | Terraform |

## 4. Implementation

- Created the RDS Terraform configuration in rds.tf.
- Referenced existing database subnets and security groups.
- Configured an RDS database subnet group across two Availability Zones.
- Enabled storage encryption and AWS-managed master credentials
