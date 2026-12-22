. /tmp/claude-0/s/469761105518/scratchpad/h/leanA-audit/env.sh
cd $A/neg2; echo "---- control 2b: same change, sanity theorems claw_other/net_other removed from Statement.lean"
python3 - <<'P'
s=open('TheoremA/Statement.lean').read()
i=s.index("/-- The claw is net-free and has"); s=s[:i]+"\nend FHM\n"
open('TheoremA/Statement.lean','w').write(s)
P
lake build 2>&1 | grep -E "^error|completed|^✖" | head -20
