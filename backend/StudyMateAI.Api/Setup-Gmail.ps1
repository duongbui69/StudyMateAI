$ErrorActionPreference = 'Stop'
$address = (Read-Host 'Gmail address').Trim()
$secret = Read-Host 'Google app password' -AsSecureString
try {
    $value = [System.Net.NetworkCredential]::new('', $secret).Password.Replace(' ', '')
    if ($value.Length -ne 16 -or $address -notmatch '^[^@\s]+@[^@\s]+$') {
        throw 'Check the email address and 16-character app password.'
    }
    @{
        'Smtp:Host' = 'smtp.gmail.com'
        'Smtp:Port' = '587'
        'Smtp:Username' = $address
        'Smtp:Password' = $value
    } | ConvertTo-Json | dotnet user-secrets set --project $PSScriptRoot | Out-Null
    if ($LASTEXITCODE -ne 0) { throw 'Failed to save SMTP settings.' }
    Write-Host 'SMTP settings saved. Restart the API in Development.'
} finally {
    $value = $null
    $secret.Dispose()
}
