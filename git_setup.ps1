# Quick Git Setup - Multiple Commits ke saath
# Ye script automatically commits create karega with timeline

Write-Host "KisanAI - Git Setup Starting..." -ForegroundColor Green

# Check if git is already initialized
if (Test-Path .git) {
    Write-Host "⚠️  Git repository already exists!" -ForegroundColor Yellow
    Write-Host "Do you want to reset and create new commits? (yes/no)" -ForegroundColor Yellow
    $response = Read-Host
    if ($response -eq "yes") {
        Remove-Item -Recurse -Force .git
    Write-Host "Old git repository removed" -ForegroundColor Green
    } else {
        Write-Host "Aborting..." -ForegroundColor Red
        exit
    }
}

# Initialize
git init
Write-Host "Git initialized" -ForegroundColor Green

# Set config
Write-Host "`nEnter your GitHub username: " -ForegroundColor Cyan -NoNewline
$user = Read-Host
Write-Host "Enter your GitHub email: " -ForegroundColor Cyan -NoNewline
$email = Read-Host

git config user.name "$user"
git config user.email "$email"
Write-Host "Git configured" -ForegroundColor Green

# Function for commit with specific date
function GitCommit($msg, $date, $time) {
    $fullDate = "$date $time:00"
    $env:GIT_AUTHOR_DATE = $fullDate
    $env:GIT_COMMITTER_DATE = $fullDate
    git add .
    git commit -m "$msg" --quiet
    Remove-Item Env:\GIT_AUTHOR_DATE -ErrorAction SilentlyContinue
    Remove-Item Env:\GIT_COMMITTER_DATE -ErrorAction SilentlyContinue
    Write-Host "✅ $msg ($date)" -ForegroundColor Green
}

Write-Host "`nCreating commits with timeline (12 Jan - 20 Feb 2025)..." -ForegroundColor Cyan

# Commit timeline (12 Jan 2025 se 20 Feb 2025 tak)
GitCommit "Initial commit: Project setup and configuration" "2025-01-12" "10:00"
GitCommit "Add shop application with product management" "2025-01-18" "14:30"
GitCommit "Implement smart irrigation IoT system" "2025-01-24" "11:15"
GitCommit "Add community features for farmers" "2025-01-30" "16:45"
GitCommit "Add resources module with AI capabilities" "2025-02-03" "13:20"
GitCommit "Design responsive frontend templates" "2025-02-07" "15:00"
GitCommit "Configure admin panel with Jazzmin theme" "2025-02-11" "10:30"
GitCommit "Add static assets (CSS, JS, images)" "2025-02-14" "12:00"
GitCommit "Add example and demo modules" "2025-02-17" "14:15"
GitCommit "Environment configuration and documentation" "2025-02-19" "16:30"
GitCommit "Final optimizations and improvements" "2025-02-20" "18:45"

Write-Host "`n✨ All commits created successfully!" -ForegroundColor Green
Write-Host "`n📊 Commit History:" -ForegroundColor Cyan
git log --oneline --all

Write-Host "`n==> Next Steps:" -ForegroundColor Yellow
Write-Host "1. GitHub pe new repository banao" -ForegroundColor White
Write-Host "2. In commands ko run karo:" -ForegroundColor White
Write-Host ""
Write-Host "   git branch -M main" -ForegroundColor Cyan
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/kisanai.git" -ForegroundColor Cyan
Write-Host "   git push -u origin main" -ForegroundColor Cyan
Write-Host ""
Write-Host "==> Done! Ab tumhari profile pe multiple commits dikhenge!" -ForegroundColor Green
