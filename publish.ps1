# publish.ps1 - one-command publish to GitHub Pages
# Usage: powershell -File publish.ps1 -RepoName ai-sub-guide [-DryRun]
# Requires: gh logged in as waiav123 (repo + workflow scopes)
param(
  [string]$RepoName = "ai-sub-guide",
  [switch]$DryRun
)
Set-Location $PSScriptRoot

$ghUser = (gh api user --jq .login 2>$null)
if ($ghUser -ne "waiav123") { throw "gh user is '$ghUser', not waiav123 - stop" }
Write-Host "gh user: $ghUser"

$repoExists = $false
$probe = (& gh repo view "$ghUser/$RepoName" --json name 2>&1) | Out-String
if ($probe -match '"name"') { $repoExists = $true }
Write-Host "repo exists: $repoExists"

$hasGit = Test-Path .git
Write-Host "git repo local: $hasGit"
Write-Host "files to publish: $((Get-ChildItem -File | Measure-Object).Count)"

if ($DryRun) {
  Write-Host "DRY RUN - nothing created, nothing pushed"
  exit 0
}

$ErrorActionPreference = "Stop"

if (-not $hasGit) {
  git init | Out-Null
  git checkout -b main | Out-Null
  git add -A
  git commit -m "ai-sub-guide: 30 pages + sitemap + robots`n`nCo-authored-by: OpenBot <335604065+openbotgit[bot]@users.noreply.github.com>" | Out-Null
  git remote add origin "https://github.com/$ghUser/$RepoName.git"
}

if (-not $repoExists) {
  gh repo create "$ghUser/$RepoName" --public --source . --push --description "AI subscription price and payment guide"
} else {
  git push -u origin main
}

(& gh api -X POST "repos/$ghUser/$RepoName/pages" -f "source[branch]=main" -f "source[path]=/" 2>&1) | Out-Null
Write-Host "Pages URL (live in 1-3 min): https://$ghUser.github.io/$RepoName/"
Write-Host "Next: IndexNow key file must sit at the user.github.io repo root, not this subpath."
