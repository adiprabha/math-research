import FHMFinal
#check @ProperCircularArc.pca_graph_epositive_infinite
#print axioms ProperCircularArc.pca_graph_epositive_infinite
#print axioms FHM.chromSym_eq_lib
#print axioms FHM.isPCA_to_lib
#print ProperCircularArc.IsPCA
#print ProperCircularArc.PCAModel
#print ProperCircularArc.PCAModel.graph
#print ProperCircularArc.IsProper
#print ProperCircularArc.chromSym
#print ProperCircularArc.specializeSymm
#print ProperCircularArc.Symm
#print ProperCircularArc.Pol
set_option pp.explicit true in
#print FHM.EPositive
set_option pp.explicit true in
#print FHM.chromSym
open Lean in
#eval show CoreM Unit from do
  let env ← getEnv
  let ms := env.header.moduleNames
  IO.println s!"modules loaded: {ms.size}"
  let roots := ms.toList.map (·.getRoot) |>.eraseDups
  IO.println s!"roots: {roots}"
  IO.println s!"FHM/TheoremA/PCA modules: {ms.toList.filter fun m => [`FHM,`FHMFinal,`TheoremA,`ProperCircularArc].contains m.getRoot}"
  IO.println s!"Challenge/Comparator present: {ms.toList.any fun m => (m.toString.splitOn "Challenge").length > 1 || (m.toString.splitOn "omparator").length > 1}"
  for (n, c) in env.constants.map₁.toList do
    if let .axiomInfo _ := c then
      if let some i := env.getModuleIdxFor? n then IO.println s!"axiom {n} in {ms[i.toNat]!}"
    if c.isUnsafe then
      if let some i := env.getModuleIdxFor? n then
        if [`FHM,`FHMFinal,`TheoremA,`ProperCircularArc].contains (ms[i.toNat]!).getRoot then IO.println s!"unsafe {n}"
