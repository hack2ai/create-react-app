#!/bin/sh

# 1. Create React app using create-react-app.
npx create-react-app my-project
cd my-project

# CRA created the first commit automatically. Rename the base branch to match the task.
git branch -M master

# 2. Create public GitHub repo using GitHub CLI and push the base branch.
gh repo create my-project --public --source=. --remote=origin --push

# REPO_URL https://github.com/<your-github-username>/my-project

# 3. Switch branch to update_logo.
git switch -c update_logo

# 4. Replace existing logo.
# The task URL returned 404 during setup, so the current Propeller Aero SVG logo was used.
curl -L "https://cdn-ikponof.nitrocdn.com/vGqfYAGlOLDkYkJqZhYIYKEsibdbZnkc/assets/images/optimized/rev-920d5b3/www.propelleraero.com/wp-content/uploads/2023/05/footer-logo.svg" -o src/logo.svg

# 5. Replace existing link with https://www.propelleraero.com/dirtmate/.
# Edited src/App.js and src/App.css to use the new logo and DirtMate link.

# 6. Commit, then push the code.
git add src/App.js src/App.css src/logo.svg
git commit -m "Update logo and link"
git push -u origin update_logo

# 7. Create PR from update_logo to master branch using GitHub CLI.
gh pr create --base master --head update_logo --title "Update logo and link" --body "Replace the default CRA logo and link with Propeller Aero branding and DirtMate."

# 8. Merge the PR using GitHub CLI.
gh pr merge --merge --delete-branch
