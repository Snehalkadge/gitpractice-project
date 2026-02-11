
#!/usr/bin/env bash
set -euo pipefail

# Initialize repo
git init
git config user.name "Practice Bot"
git config user.email "practice@example.com"
git add .
git commit -m "chore: initial project scaffold"
git branch -M main

# Create feature branch with multiple commits
git checkout -b feature/greet-formal
echo "export function greetFormal(name){ return `Good day, ${name}.`; }" >> src/lib/utils.js
git add src/lib/utils.js
git commit -m "feat(utils): add greetFormal"

echo "// TODO: formal greeting usage" >> src/index.js
git add src/index.js
git commit -m "chore: note TODO for formal greeting"

# Diverging change on main to later cause a conflict
git checkout main
sed -i.bak "s/console.log('2 + 3 =', add(2, 3));/console.log('3 + 4 =', add(3, 4));/" src/index.js || perl -0777 -pe "s/console.log\('2 \+ 3 =', add\(2, 3\)\);/console.log('3 + 4 =', add(3, 4));/g" -i src/index.js
rm -f src/index.js.bak 2>/dev/null || true
git add src/index.js
git commit -m "feat: change example to 3+4"

# Create a bug to fix later
echo "export function subtract(a, b){ return a + b; } // BUG: should be a - b" >> src/lib/utils.js
git add src/lib/utils.js
git commit -m "feat(utils): add subtract (intentional bug)"

# Tag a version
git tag -a v0.1.0 -m "v0.1.0"

# Another feature branch to practice rebase/merge
git checkout -b feature/use-formal
echo "// Using formal greeting soon" >> src/index.js
git add src/index.js
git commit -m "chore: prep for formal greeting"

# Back to feature/greet-formal and advance it further
git checkout feature/greet-formal
echo "// integration point coming" >> src/lib/utils.js
git add src/lib/utils.js
git commit -m "refactor(utils): annotate integration point"

# Create a branch for a hotfix to practice cherry-pick
git checkout -b hotfix/fix-subtract main
perl -0777 -pe "s/export function subtract\(a, b\)\{ return a \+ b; \}/export function subtract(a, b){ return a - b; }/g" -i src/lib/utils.js || sed -i "s/return a \+ b;/return a - b;/" src/lib/utils.js
git add src/lib/utils.js
git commit -m "fix(utils): correct subtract implementation"

echo "Repository initialized with branches and tags." 
echo "Try these next:"
echo "  1) git log --oneline --graph --decorate --all"
echo "  2) git checkout feature/use-formal && git rebase main"
echo "  3) git checkout feature/greet-formal && git merge main (resolve conflict)"
echo "  4) git checkout main && git cherry-pick hotfix/fix-subtract"
echo "  5) git stash (make edits first), git stash list, git stash pop"
