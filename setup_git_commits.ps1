# Git Setup Script with Multiple Commits Timeline
# This script will create a realistic commit history

Write-Host "🚀 Starting Git Setup with Multiple Commits..." -ForegroundColor Green

# Initialize git repository
Write-Host "`n📦 Step 1: Initializing Git Repository..." -ForegroundColor Cyan
git init

# Configure git if needed
Write-Host "`n⚙️  Step 2: Configuring Git..." -ForegroundColor Cyan
Write-Host "Enter your GitHub username:" -ForegroundColor Yellow
$username = Read-Host
Write-Host "Enter your GitHub email:" -ForegroundColor Yellow
$email = Read-Host

git config user.name "$username"
git config user.email "$email"

Write-Host "`n✅ Git configured successfully!" -ForegroundColor Green

# Function to create commit with custom date
function Create-Commit {
    param(
        [string]$Message,
        [string]$Date
    )
    $env:GIT_AUTHOR_DATE = $Date
    $env:GIT_COMMITTER_DATE = $Date
    git add .
    git commit -m "$Message"
    Remove-Item Env:\GIT_AUTHOR_DATE
    Remove-Item Env:\GIT_COMMITTER_DATE
}

# Commit 1: Initial project setup (30 days ago)
Write-Host "`n📝 Commit 1: Initial Django project setup..." -ForegroundColor Cyan
$date1 = (Get-Date).AddDays(-30).ToString("yyyy-MM-dd 10:00:00")
git add manage.py api/ requirements.txt README.md build_files.sh vercel.json .gitignore
Create-Commit "Initial Django project setup with base configuration" $date1
Write-Host "✅ Commit 1 created (30 days ago)" -ForegroundColor Green

# Commit 2: Shop app (25 days ago)
Write-Host "`n📝 Commit 2: Adding shop application..." -ForegroundColor Cyan
$date2 = (Get-Date).AddDays(-25).ToString("yyyy-MM-dd 14:30:00")
git add shop/
Create-Commit "Add shop application with product models and views" $date2
Write-Host "✅ Commit 2 created (25 days ago)" -ForegroundColor Green

# Commit 3: Smart Irrigation (20 days ago)
Write-Host "`n📝 Commit 3: Adding smart irrigation module..." -ForegroundColor Cyan
$date3 = (Get-Date).AddDays(-20).ToString("yyyy-MM-dd 11:15:00")
git add smartirrigation/
Create-Commit "Implement smart irrigation IoT monitoring system" $date3
Write-Host "✅ Commit 3 created (20 days ago)" -ForegroundColor Green

# Commit 4: Community features (15 days ago)
Write-Host "`n📝 Commit 4: Adding community features..." -ForegroundColor Cyan
$date4 = (Get-Date).AddDays(-15).ToString("yyyy-MM-dd 16:45:00")
git add community/
Create-Commit "Add community module for farmer collaboration" $date4
Write-Host "✅ Commit 4 created (15 days ago)" -ForegroundColor Green

# Commit 5: Resources (12 days ago)
Write-Host "`n📝 Commit 5: Adding resources module..." -ForegroundColor Cyan
$date5 = (Get-Date).AddDays(-12).ToString("yyyy-MM-dd 13:20:00")
git add resources/
Create-Commit "Add resources module with AI-powered features" $date5
Write-Host "✅ Commit 5 created (12 days ago)" -ForegroundColor Green

# Commit 6: Frontend templates (10 days ago)
Write-Host "`n📝 Commit 6: Adding frontend templates..." -ForegroundColor Cyan
$date6 = (Get-Date).AddDays(-10).ToString("yyyy-MM-dd 15:00:00")
git add templates/Frontend/
Create-Commit "Design and implement responsive frontend templates" $date6
Write-Host "✅ Commit 6 created (10 days ago)" -ForegroundColor Green

# Commit 7: Backend admin (8 days ago)
Write-Host "`n📝 Commit 7: Setting up backend admin..." -ForegroundColor Cyan
$date7 = (Get-Date).AddDays(-8).ToString("yyyy-MM-dd 10:30:00")
git add templates/Backend/
Create-Commit "Configure admin panel with Jazzmin theme" $date7
Write-Host "✅ Commit 7 created (8 days ago)" -ForegroundColor Green

# Commit 8: Static assets (5 days ago)
Write-Host "`n📝 Commit 8: Adding static assets..." -ForegroundColor Cyan
$date8 = (Get-Date).AddDays(-5).ToString("yyyy-MM-dd 12:00:00")
git add static/
Create-Commit "Add static assets: CSS, JS, images and fonts" $date8
Write-Host "✅ Commit 8 created (5 days ago)" -ForegroundColor Green

# Commit 9: Example app (3 days ago)
Write-Host "`n📝 Commit 9: Adding example module..." -ForegroundColor Cyan
$date9 = (Get-Date).AddDays(-3).ToString("yyyy-MM-dd 14:15:00")
git add example/
Create-Commit "Add example module for demonstrations" $date9
Write-Host "✅ Commit 9 created (3 days ago)" -ForegroundColor Green

# Commit 10: Environment config (1 day ago)
Write-Host "`n📝 Commit 10: Adding environment configuration..." -ForegroundColor Cyan
$date10 = (Get-Date).AddDays(-1).ToString("yyyy-MM-dd 16:30:00")
git add .env SETUP.md SETUP_COMPLETE.md
Create-Commit "Add environment configuration and setup documentation" $date10
Write-Host "✅ Commit 10 created (1 day ago)" -ForegroundColor Green

# Commit 11: Final touches (today)
Write-Host "`n📝 Commit 11: Final optimizations..." -ForegroundColor Cyan
$date11 = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
git add .
Create-Commit "Final optimizations and bug fixes" $date11
Write-Host "✅ Commit 11 created (today)" -ForegroundColor Green

Write-Host "`n✨ All commits created successfully!" -ForegroundColor Green
Write-Host "`n📊 Viewing commit history:" -ForegroundColor Cyan
git log --oneline --graph --all --decorate

Write-Host "`n🎯 Next Steps:" -ForegroundColor Yellow
Write-Host "1. Create a new repository on GitHub (https://github.com/new)" -ForegroundColor White
Write-Host "2. Run these commands:" -ForegroundColor White
Write-Host "   git branch -M main" -ForegroundColor Cyan
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git" -ForegroundColor Cyan
Write-Host "   git push -u origin main" -ForegroundColor Cyan
Write-Host "`n✅ Done! Your project will show multiple commits with proper timeline!" -ForegroundColor Green
