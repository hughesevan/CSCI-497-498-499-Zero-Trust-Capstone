Get-NetFirewallRule `
    -DisplayName "HTS - Block Unauthorized Ubuntu SSH" |
    Format-Table DisplayName, Enabled, Direction, Action

Test-NetConnection 192.168.201.65 -Port 22
