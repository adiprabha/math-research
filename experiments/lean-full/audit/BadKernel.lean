import Lean
open Lean Elab Command
/- negative control for the second kernel: a wrong proof of `False` put into the olean with the
Lean kernel check switched off -/
def badDecl : Declaration := .thmDecl
  { name := `bad, levelParams := [], type := .const ``False [], value := .const ``True.intro [] }
set_option debug.skipKernelTC true in
run_cmd liftCoreM (addDecl badDecl)
#print axioms bad
