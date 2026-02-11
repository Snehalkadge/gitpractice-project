
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

git init | Out-Null
git config user.name "Practice Bot"
git config user.email "practice@example.com"
git add .
git commit -m "chore: initial project scaffold" | Out-Null
git branch -M main

git checkout -b feature/greet-formal
Add-Content src/lib/utils.js "export function greetFormal(name){ return `Good day, ${name}.`; }"
git add src/lib/utils.js
git commit -m "feat(utils): add greetFormal" | Out-Null

Add-Content src/index.js "// TODO: formal greeting usage"
git add src/index.js
git commit -m "chore: note TODO for formal greeting" | Out-Null

git checkout main
(Get-Content src/index.js) -replace "2 \+ 3", "3 + 4" | Set-Content src/index.js
git add src/index.js
git commit -m "feat: change example to 3+4" | Out-Null

Add-Content src/lib/utils.js "export function subtract(a, b){ return a + b; } // BUG: should be a - b"
git add src/lib/utils.js
git commit -m "feat(utils): add subtract (intentional bug)" | Out-Null

git tag -a v0.1.0 -m "v0.1.0"

git checkout -b feature/use-formal
Add-Content src/index.js "// Using formal greeting soon"
git add src/index.js
git commit -m "chore: prep for formal greeting" | Out-Null

git checkout feature/greet-formal
Add-Content src/lib/utils.js "// integration point coming"
git add src/lib/utils.js
git commit -m "refactor(utils): annotate integration point" | Out-Null

git checkout -b hotfix/fix-subtract main
(Get-Content src/lib/utils.js) -replace "a \+ b;", "a - b;" | Set-Content src/lib/utils.js
git add src/lib/utils.js
git commit -m "fix(utils): correct subtract implementation" | Out-Null

Write-Host "Repository initialized with branches and tags."
Write-Host "Try these next:"
Write-Host "  1) git log --oneline --graph --decorate --all"
Write-Host "  2) git checkout feature/use-formal && git rebase main"
Write-Host "  3) git checkout feature/greet-formal && git merge main (resolve conflict)"
Write-Host "  4) git checkout main && git cherry-pick hotfix/fix-subtract"
Write-Host "  5) git stash (make edits first), git stash list, git stash pop"
