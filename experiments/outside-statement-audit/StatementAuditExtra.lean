import FHMFinal
import TheoremA.Sanity
import Bridge5
import DefTests
/-! Follow-up to the outside statement audit (reviews/outside/FHM-Lean-Statement-Audit.md):
the objects the audit could not inspect, and the one inspection command it found missing. -/
open FHM Check5 AuditFHM

/-- `P7` is the path 0-1-2-3-4-5-6. -/
theorem P7_adj : ∀ i j : Fin 7, P7.Adj i j ↔ (i.val + 1 = j.val ∨ j.val + 1 = i.val) := by
  unfold P7; decide
/-- `C8` is the cycle 0-1-...-7-0. -/
theorem C8_adj : ∀ i j : Fin 8, C8.Adj i j ↔ ((i.val + 1) % 8 = j.val ∨ (j.val + 1) % 8 = i.val) := by
  unfold C8; decide
theorem P7_epos' : EPositive P7 := FHM.fhm _ _ P7_ok.1 P7_ok.2

#print axioms P7_epos'
#print axioms P7_adj
#print axioms C8_adj
#print P7
#print C8
#print AuditFHM.mk
#print Check5.IsExpansion
#print Check5.XG
#print Check5.eInf
#print Check5.eLam
#print Nat.Partition
#check @FHM.fhm
#print axioms FHM.fhm
