git config core.hooksPath .githooks
git add .githooks/post-commit* 
git commit -m "Add auto-push hooks"
# On Windows with Git Bash / Unix:
chmod +x .githooks/post-commit	