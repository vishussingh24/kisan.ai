# Test Script - Date Change Demo
# Ye script dikhayega ki Git dates kaise change hoti hai

Write-Host "🧪 Testing Git Date Manipulation..." -ForegroundColor Cyan

# Create test folder
$testFolder = "git-date-test"
if (Test-Path $testFolder) {
    Remove-Item -Recurse -Force $testFolder
}
mkdir $testFolder | Out-Null
cd $testFolder

# Initialize git
git init | Out-Null
git config user.name "Test User"
git config user.email "test@example.com"

Write-Host "`n📝 Creating commits with custom dates..." -ForegroundColor Yellow

# Commit 1 - 10 days ago
echo "Content 1" > file1.txt
$date1 = (Get-Date).AddDays(-10).ToString("yyyy-MM-dd 10:00:00")
$env:GIT_AUTHOR_DATE = $date1
$env:GIT_COMMITTER_DATE = $date1
git add .
git commit -m "Commit from 10 days ago" --quiet
Remove-Item Env:\GIT_AUTHOR_DATE
Remove-Item Env:\GIT_COMMITTER_DATE

# Commit 2 - 5 days ago
echo "Content 2" > file2.txt
$date2 = (Get-Date).AddDays(-5).ToString("yyyy-MM-dd 14:30:00")
$env:GIT_AUTHOR_DATE = $date2
$env:GIT_COMMITTER_DATE = $date2
git add .
git commit -m "Commit from 5 days ago" --quiet
Remove-Item Env:\GIT_AUTHOR_DATE
Remove-Item Env:\GIT_COMMITTER_DATE

# Commit 3 - Today
echo "Content 3" > file3.txt
git add .
git commit -m "Commit from today" --quiet

Write-Host "`n✅ Commits created! Check the dates:" -ForegroundColor Green
Write-Host ""
git log --format="%ai - %s" --all

Write-Host "`n📊 Detailed log:" -ForegroundColor Cyan
git log --pretty=format:"%C(yellow)%h%Creset %C(blue)%ad%Creset - %s" --date=format:'%Y-%m-%d %H:%M:%S' --all

Write-Host "`n`n💡 Dekh! Dates change ho gayi hai!" -ForegroundColor Green
Write-Host "Ye same cheez GitHub pe bhi work karegi!" -ForegroundColor Green

# Cleanup
cd ..
Write-Host "`n🗑️  Test folder delete kar du? (Press Enter)" -ForegroundColor Yellow
Read-Host
Remove-Item -Recurse -Force $testFolder
Write-Host "✅ Cleanup done!" -ForegroundColor Green
