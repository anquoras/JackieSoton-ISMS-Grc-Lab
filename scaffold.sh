#!/usr/bin/env bash
set -euo pipefail
# Scaffold the JackieSoton Security Lab & ISMS portfolio repo.
# Run from inside your (empty) repo folder:  bash scaffold.sh
# Then place CLAUDE.md and README.md at the root, and Project_Plan.md in 00-overview/.

dirs=(
  00-overview
  01-govern/Policies
  01-govern/Procedures
  02-build/identity
  02-build/hardening
  02-build/detection
  03-operate/Incident_Writeups
  03-operate/Tabletop_ICO_Notification
  04-assure
  05-reporting
  evidence
)

for d in "${dirs[@]}"; do
  mkdir -p "$d"
  touch "$d/.gitkeep"
done

# Keep local secrets/IDs out of git.
cat > .gitignore <<'EOF'
# Local-only notes holding real tenant/subscription GUIDs, IPs, etc.
env.local.md
*.local.md
.env
EOF

echo "Folders created. Now add CLAUDE.md + README.md at the root and Project_Plan.md in 00-overview/."
