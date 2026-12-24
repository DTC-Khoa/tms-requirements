param(
    [Parameter(Mandatory = $true)]
    [string]$Owner,

    [Parameter(Mandatory = $true)]
    [string]$Repository
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "GitHub CLI (gh) chưa được cài."
}

Write-Host "GitHub Projects v2 không thể cấu hình đầy đủ bằng một lệnh CLI cố định trên mọi tài khoản."
Write-Host "Tạo project trên GitHub UI, sau đó chạy:"
Write-Host "  gh project link --owner $Owner --number <PROJECT_NUMBER> --repo $Repository"
Write-Host "Các cột cần có: Backlog | In Analysis | Specified | In Development | In Review | Done"
