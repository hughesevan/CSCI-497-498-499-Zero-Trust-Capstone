# Construction Day 1

## Date

July 30, 2026

## Time Spent

Approximately 4 hours

## Objectives

- Prepare the local Windows client environment
- Verify access to the professor-provided Ubuntu server
- Establish a clean infrastructure baseline

## Work Completed

- Created a Windows 11 Pro virtual machine in VirtualBox
- Assigned the workstation name HTS-WKS01
- Allocated 4 GB RAM, 2 virtual processors, and a 60 GB virtual disk
- Installed VirtualBox Guest Additions
- Created a baseline VirtualBox snapshot
- Verified OpenVPN connectivity to the classroom network
- Connected to the Ubuntu server through SSH
- Confirmed Ubuntu Server 24.04.3 LTS
- Recorded the server CPU, memory, storage, network, and service configuration
- Installed available Ubuntu updates and rebooted the server
- Verified that SSH is the only externally listening application service
- Tested Windows Server Remote Desktop connectivity

## Current Environment

### Windows Client

- Hostname: HTS-WKS01
- Operating system: Windows 11 Pro
- Hypervisor: Oracle VirtualBox
- Network mode: NAT
- Status: Ready for future domain join

### Ubuntu Server

- Operating system: Ubuntu Server 24.04.3 LTS
- CPU: 1 virtual CPU
- Memory: approximately 2 GB
- Disk: approximately 10 GB
- Access method: SSH through OpenVPN
- Status: Updated and ready for protected-resource configuration

## Issues Encountered

The provided Windows Server could not be reached through Remote Desktop.

## Requirements Supported

- FR-04: Initial infrastructure for separate systems and future network zones
- FR-08: Preparation of a controlled test environment
- PR-03: Initial availability and connectivity checks
- Additional groundwork for FR-01, FR-02, FR-03, FR-06, and FR-11

## Next Session

- Access the Windows Server
- Create a backup administrator
- Install or verify Active Directory Domain Services
- Configure DNS and the HTS domain
- Create organizational units, users, groups, and privileged accounts
