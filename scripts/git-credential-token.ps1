# Git credential helper — .env 의 GITHUB_TOKEN 사용
# GitHub HTTPS push/pull 시 password 자리에 PAT 전달

$repoRoot = Split-Path $PSScriptRoot -Parent
$envFile = Join-Path $repoRoot ".env"
$token = $null

if (Test-Path $envFile) {
    Get-Content $envFile -Encoding UTF8 | ForEach-Object {
        $line = $_.Trim()
        if ($line -and -not $line.StartsWith("#") -and $line -match '^GITHUB_TOKEN=(.+)$') {
            $token = $matches[1].Trim().Trim('"').Trim("'")
        }
    }
}

if (-not $token) {
    $token = $env:GITHUB_TOKEN
}

if ($token) {
    Write-Output "username=abas76"
    Write-Output "password=$token"
}
