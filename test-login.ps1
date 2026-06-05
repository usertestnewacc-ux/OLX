$body = @{
    identifier = "admin@olxclone.local"
    password = "Admin@12345"
} | ConvertTo-Json

$response = Invoke-WebRequest -Uri "http://localhost:5141/api/auth/login" `
    -Method Post `
    -Body $body `
    -ContentType "application/json" `
    -UseBasicParsing

$result = $response.Content | ConvertFrom-Json
Write-Host "Login Response:"
Write-Host "Token: $($result.token.Substring(0, 20))..."
Write-Host "Email: $($result.email)"
Write-Host "FullName: $($result.fullName)"
Write-Host "Role: $($result.role)"
