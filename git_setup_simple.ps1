# Git Setup Script - Simple Version
# Creates multiple commits with timeline

Write-Host "Starting Git Setup..." -ForegroundColor Green

# Check if git exists
if (Test-Path .git) {
    Write-Host "Git repository already exists!" -ForegroundColor Yellow
    Write-Host "Remove it? (yes/no): " -ForegroundColor Yellow -NoNewline
    $response = Read-Host
    if ($response -eq "yes") {
        Remove-Item -Recurse -Force .git
        Write-Host "Removed old repository" -ForegroundColor Green
    } else {
        Write-Host "Exiting..." -ForegroundColor Red
        exit
    }
}

# Initialize git
git init
Write-Host "Git initialized" -ForegroundColor Green

# Get user details
Write-Host ""
Write-Host "Enter GitHub username: " -ForegroundColor Cyan -NoNewline
$user = Read-Host
Write-Host "Enter GitHub email: " -ForegroundColor Cyan -NoNewline
$email = Read-Host

git config user.name "$user"
git config user.email "$email"
Write-Host "Git configured successfully" -ForegroundColor Green

# Function to create commit with custom date
function Create-Commit {
    param($message, $date, $time)
    $fullDate = "$date $time:00"
    $env:GIT_AUTHOR_DATE = $fullDate
    $env:GIT_COMMITTER_DATE = $fullDate
    git add .
    git commit -m "$message" --quiet
    Remove-Item Env:\GIT_AUTHOR_DATE -ErrorAction SilentlyContinue
    Remove-Item Env:\GIT_COMMITTER_DATE -ErrorAction SilentlyContinue
    Write-Host "[OK] $message - $date" -ForegroundColor Green
}

Write-Host ""
Write-Host "Creating commits (12 Jan - 20 Feb 2025)..." -ForegroundColor Cyan

# Create commits
Create-Commit "Initial commit: Project setup and configuration" "2025-01-12" "10:00"
Create-Commit "Add shop application with product management" "2025-01-18" "14:30"
Create-Commit "Implement smart irrigation IoT system" "2025-01-24" "11:15"
Create-Commit "Add community features for farmers" "2025-01-30" "16:45"
Create-Commit "Add resources module with AI capabilities" "2025-02-03" "13:20"
Create-Commit "Design responsive frontend templates" "2025-02-07" "15:00"
Create-Commit "Configure admin panel with Jazzmin theme" "2025-02-11" "10:30"
Create-Commit "Add static assets (CSS, JS, images)" "2025-02-14" "12:00"
Create-Commit "Add example and demo modules" "2025-02-17" "14:15"
Create-Commit "Environment configuration and documentation" "2025-02-19" "16:30"
Create-Commit "Final optimizations and improvements" "2025-02-20" "18:45"

Write-Host ""
Write-Host "SUCCESS! All 11 commits created!" -ForegroundColor Green
Write-Host ""
Write-Host "Commit History:" -ForegroundColor Cyan
git log --oneline --all

Write-Host ""
Write-Host "NEXT STEPS:" -ForegroundColor Yellow
Write-Host "Run these commands:" -ForegroundColor White
Write-Host ""
Write-Host "  git branch -M main" -ForegroundColor Cyan
Write-Host "  git remote add origin https://github.com/vishussingh24/kisan.ai.git" -ForegroundColor Cyan
Write-Host "  git push -u origin main" -ForegroundColor Cyan
Write-Host ""
Write-Host "Done!" -ForegroundColor Green
