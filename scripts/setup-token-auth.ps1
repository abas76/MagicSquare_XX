# MagicSquare_XX — GitHub Token 인증 설정
# 사용법: .\scripts\setup-token-auth.ps1

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path $PSScriptRoot -Parent
$git = "C:\Program Files\Git\bin\git.exe"
$credentialScript = Join-Path $PSScriptRoot "git-credential-token.ps1"

if (-not (Test-Path $git)) {
    Write-Error "Git을 찾을 수 없습니다. Git for Windows를 설치하세요."
}

Set-Location $repoRoot

# .env 없으면 example 복사
if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "[!] .env 파일을 생성했습니다. GITHUB_TOKEN 값을 입력한 뒤 다시 실행하세요." -ForegroundColor Yellow
    Write-Host "    토큰 발급: https://github.com/settings/tokens (repo 권한)" -ForegroundColor Yellow
    exit 1
}

# 토큰 확인
$tokenLine = Get-Content ".env" -Encoding UTF8 | Where-Object { $_ -match '^GITHUB_TOKEN=' } | Select-Object -First 1
if (-not $tokenLine -or $tokenLine -match 'ghp_your_token_here') {
    Write-Error ".env 에 유효한 GITHUB_TOKEN을 설정하세요."
}

# 원격 URL — username 고정, password 자리에 token
& $git remote set-url origin "https://abas76@github.com/abas76/MagicSquare_XX.git"

# Token credential helper (github.com 전용)
$helperCmd = "!powershell -NoProfile -ExecutionPolicy Bypass -File `"$credentialScript`""
& $git config --local credential.https://github.com.helper $helperCmd
& $git config --local credential.https://github.com.useHttpPath true

Write-Host "[OK] Token 인증 설정 완료" -ForegroundColor Green
Write-Host "     remote: https://abas76@github.com/abas76/MagicSquare_XX.git"
Write-Host "     helper: scripts/git-credential-token.ps1 (.env GITHUB_TOKEN)"
Write-Host ""
Write-Host "연결 테스트: git fetch origin"
