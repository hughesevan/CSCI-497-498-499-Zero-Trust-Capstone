New-NetFirewallRule `
    -DisplayName "HTS - Block Unauthorized Ubuntu SSH" `
    -Direction Outbound `
    -Action Block `
    -Protocol TCP `
    -RemoteAddress 192.168.201.65 `
    -RemotePort 22 `
    -Profile Any
