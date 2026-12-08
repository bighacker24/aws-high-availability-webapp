# Mission 026 — Secure Application-to-Database Connectivity

## Status
Completed technical validation and infrastructure cleanup.

## Objective
Establish and validate secure connectivity between a private EC2 application instance and a private Amazon RDS PostgreSQL database using TLS encryption and least-privilege database permissions.

## Infrastructure Configuration

| Component | Configuration |
|---|---|
| AWS Region | us-east-2 |
| VPC | 10.0.0.0/16 |
| EC2 Instance Type | t3.micro |
| Operating System | Amazon Linux 2023 |
| Application Availability Zone | us-east-2a |
| Database Availability Zone | us-east-2b |
| Database Engine | PostgreSQL 18.3 |
| PostgreSQL Client | 18.7 |
| Database Port | 5432 |
| Public Database Access | Disabled |
| Storage Encryption | Enabled |

## Implementation

1. Reviewed Terraform compute, IAM, networking and security group configurations.
2. Generated and reviewed a saved Terraform execution plan.
3. Temporarily enabled the NAT Gateway and increased ASG desired capacity to one.
4. Connected to the private EC2 instance using AWS Systems Manager Session Manager.
5. Installed the PostgreSQL 18 client.
6. Verified private DNS resolution and PostgreSQL network connectivity.
7. Downloaded the Amazon RDS certificate bundle.
8. Retrieved administrator credentials through AWS Secrets Manager.
9. Established a secure PostgreSQL connection using sslmode=verify-full.
10. Created and validated a restricted application database role.

## Security Validation

- EC2 instance had no public IP address.
- RDS was not publicly accessible.
- Database traffic was permitted through security group rules.
- TLS 1.3 encryption was successfully established.
- Server certificate and hostname verification were enforced.
- Database credentials were not hardcoded into Terraform.
- The application role was granted read-only access to the test table.

## Database Authorization

Created the following database objects:

- Database role: webapp_user
- Schema: app
- Table: app.healthcheck

Granted CONNECT, USAGE and SELECT permissions at their respective levels.

| Permission | Effective Result |
|---|---|
| LOGIN | Allowed |
| SELECT | Allowed |
| INSERT | Denied |
| UPDATE | Denied |
| DELETE | Denied |
| CREATEDB | Disabled |
| CREATEROLE | Disabled |
| SUPERUSER | Disabled |

Successfully retrieved the Operational test record as webapp_user. An unauthorized INSERT operation was rejected by PostgreSQL.

## Troubleshooting

### Database Authentication Failure

Initial connection attempts failed with a password authentication error.

DNS resolution, TCP connectivity and TLS verification were successful, allowing troubleshooting to focus on database credentials rather than networking.

The issue was resolved using the existing RDS-managed credentials retrieved from AWS Secrets Manager.

No infrastructure modifications or administrator password resets were required.

## Infrastructure Cleanup

Generated and reviewed mission026-cleanup.tfplan before applying.

Terraform execution results:

- Resources added: 0
- Resources changed: 1
- Resources destroyed: 3

Reduced ASG desired capacity to zero, deleted the NAT Gateway, released its Elastic IP and removed the associated private internet route.

## Independent AWS Verification

| Resource | Final Status |
|---|---|
| ASG Desired Capacity | 0 |
| ASG Instances | None |
| NAT Gateway | Deleted |
| RDS Status | Available |
| RDS Public Access | False |
| RDS Storage Encryption | True |

## Cost Management

Temporary compute and NAT resources were removed to reduce unnecessary charges.

RDS and its managed secret remain deployed for subsequent disaster recovery exercises and may continue incurring charges.

## Lab Limitations

- Database connectivity was validated through psql rather than the actual web application.
- PostgreSQL client installation and certificate configuration were performed manually and are not persistent across EC2 replacement.
- The application role password was managed manually for this exercise.
- RDS remains Single-AZ for cost management.

## Skills Demonstrated

- AWS VPC networking
- Terraform conditional resource provisioning
- EC2 Auto Scaling
- IAM instance profiles
- AWS Systems Manager
- AWS Secrets Manager
- Amazon RDS administration
- Linux package management
- PostgreSQL role management
- TLS certificate verification
- Principle of least privilege
- Infrastructure troubleshooting
- AWS cost optimization

## Conclusion

Successfully demonstrated secure private connectivity between the AWS application and database tiers, validated restricted database permissions, and removed temporary infrastructure using Terraform.

## Next Mission

Mission 027 — Resilience and Disaster Recovery.
