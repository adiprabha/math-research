. /tmp/claude-0/s/469761105518/scratchpad/h/leanA-audit/env.sh
for k in 1 2; do rm -rf $A/neg$k; mkdir $A/neg$k; cp -a $A/proj/. $A/neg$k/; done
cd $A/neg1
sed -i 's/^theorem chk8_true : chk8 = true := by decide +kernel/theorem chk8_true : chk8 = true := sorry/' TheoremA/Finite8.lean
diff $A/proj/TheoremA/Finite8.lean TheoremA/Finite8.lean
lake build 2>&1 | grep -iE "sorry|error|completed"; lake env lean TheoremA/Audit.lean 2>&1 | grep "axioms"
LP=$(lake env printenv LEAN_PATH); LEAN_PATH=$LP $L4E TheoremA.Main -- FHM.theoremA > $A/neg1.export
bash /home/user/math-research/experiments/check5/nanoda_config.sh $A/neg1.export '"FHM.theoremA"' > $A/neg1.json; $NANODA $A/neg1.json 2>&1 | tail -5; echo "nanoda rc=${PIPESTATUS[0]}"
echo ---- control 2
cd $A/neg2
sed -i 's/¬∃ f : Fin 4 → V, Function.Injective f ∧ ∀ i j, ¬G.Adj/¬∃ f : Fin 5 → V, Function.Injective f ∧ ∀ i j, ¬G.Adj/' TheoremA/Statement.lean
diff $A/proj/TheoremA/Statement.lean TheoremA/Statement.lean
lake build 2>&1 | grep -E "error|completed|Some required" | head -20
