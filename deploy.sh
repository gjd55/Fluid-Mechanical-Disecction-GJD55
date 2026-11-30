#!/usr/bin/env bash
set -e
REPO_URL="https://github.com/gjd55/Fluid-Mechanical-Disecction-GJD55.git"
cd "$(dirname "$0")"

[ -f index.html ] || cat > index.html <<'EOF'
<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><title>Fluid Mechanical Dissection</title></head>
<body><h1>Hello, world</h1></body>
</html>
EOF

[ -d .git ] || git init
git add .
git commit -m "Update site" || true
git branch -M main
git remote add origin "$REPO_URL" 2>/dev/null || git remote set-url origin "$REPO_URL"
git push -u origin main
