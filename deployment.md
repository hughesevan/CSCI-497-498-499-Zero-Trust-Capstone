# HTS - Zero Trust Network Deployment

## Hardware and Software Requirements

### Hardware
- A physical or virtual server to host Active Directory
  Domain Services and protected resources.
- One or more employee workstations.
- A router and/or firewall capable of enforcing network
  access restrictions.
- Sufficient storage for shared resources and security logs.

### Software
- Windows Server 2019 or later.
- Windows 11 Pro or Enterprise.
- Active Directory Domain Services.
- Windows Defender Firewall.
- Windows Event Forwarding.
- PowerShell.
- Ubuntu Server (optional. For testing cross-platform
  network access restrictions).
- VirtualBox or another hypervisor if deploying within
  a virtualized environment.
  
## 1. Identify Organizational Requirements
- Identify the organization's departments, employees, systems, and protected resources.
- Determine which resources each employee requires to perform their assigned role.

## 2. Establish the Network Environment
- Configure the Windows Server, employee workstations, and any additional servers required by your organization.
- Establish network connectivity between systems.
- Configure separate network segments for employee workstations, servers, and administrative resources where the infrastructure permits (this lab, for example, does not allow full segmentation. Your infrastructure may vary.)

## 3. Configure Centralized Identity Management
- Install and configure Active Directory Domain Services.
- Establish an Active Directory domain.
- Configure DNS and join employee workstations to the domain.
- Utilize Kerberos for centralized domain authentication.

## 4. Implement Role-Based Access Control
- Create organizational units and security groups corresponding to each department.
- Create individual employee accounts and assign them to the appropriate security groups.
- Configure SMB share permissions and NTFS permissions for protected departmental resources.
- Enforce least privilege by granting employees access only to the resources necessary for their assigned role.

## 5. Secure Administrative Access
- Establish separate accounts for standard employee activities and administrative responsibilities.
- Maintain at least two named full administrative accounts to provide accountability and administrative redundancy.
- Disable unnecessary default administrative accounts.
- Configure auditing to record changes to privileged accounts, including the enabling of disabled administrative accounts.

## 6. Restrict Unauthorized Network Communication
- Identify the network services required for normal business operations.
- Configure firewall rules to restrict unnecessary or unauthorized communication between systems.
- Verify that restricted services cannot be accessed from unauthorized workstations.
- Implement independent network segmentation where possible to further reduce opportunities for lateral movement.

Within the HTS implementation, network restrictions were enforced directly on the workstation due to limitations within the existing lab infrastructure.

## 7. Configure Centralized Security Logging
- Enable auditing for successful and failed authentication attempts, account changes, and privileged activities.
- Configure Windows Event Forwarding and Windows Remote Management.
- Establish event forwarding subscriptions on the designated log collector.
- Configure the necessary permissions for forwarding services to access security events.
- Verify that authentication events are successfully received from employee workstations. (Important! Do not assume they went through without manually checking logs.)

## 8. Establish Log Retention and Protection
- Configure appropriate storage capacity and retention policies for security logs.
- Enable automatic archiving to prevent existing events from being overwritten.
- Restrict access to security logs to authorized personnel.
- Establish independent log storage and oversight where possible to protect against administrative account compromise.

## 9. Perform Functional and Security Testing
- Verify successful authentication for authorized employees.
- Verify that employees cannot access unauthorized departmental resources.
- Test the separation of standard and administrative privileges.
- Verify that disabled accounts cannot authenticate.
- Test firewall restrictions and unauthorized network communication.
- Simulate employee credential compromise to evaluate the effectiveness of access restrictions.
- Verify that authentication and security events are recorded appropriately.

## 10. Perform Performance and Reliability Testing
- Measure Kerberos authentication response times across multiple authentication requests.
- Verify that authentication requests meet established performance requirements (performance requirements will defer per organization).
- Simulate authentication service unavailability and verify that new authentication requests fail.
- Restore connectivity and verify that authentication functionality returns.
- Independently test protected resource denial during authentication outages where the infrastructure permits.

## 11. Maintain and Improve the Architecture
- Regularly review employee accounts, security group memberships, and resource permissions.
- Monitor authentication events and investigate suspicious activity.
- Maintain operating system and security updates.
- Review firewall rules and network access policies as organizational requirements change.
- Implement additional security measures, including multifactor authentication and independent network segmentation (if possible)

## Supporting Scripts

The PowerShell scripts provided in the `scripts/` directory help you set up and test the configuration.
