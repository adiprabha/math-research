import Mathlib
set_option profiler true
set_option profiler.threshold 50
theorem t1 : ∀ i j : Fin 6, (![0,2,1,3,4,5] : Fin 6 → Fin 6) i = (![0,2,1,3,4,5] : Fin 6 → Fin 6) j → i = j := by decide
theorem t2 : ∀ i j : Fin 6, (![0,2,1,3,4,5] : Fin 6 → Fin 6) i = (![0,2,1,3,4,5] : Fin 6 → Fin 6) j → i = j := by decide +kernel
def p6 (a b c d e f : Fin 6) : Fin 6 → Fin 6 := fun i => [a,b,c,d,e,f].get i
theorem t3 : ∀ i j : Fin 6, (p6 0 2 1 3 4 5) i = (p6 0 2 1 3 4 5) j → i = j := by decide +kernel
theorem t4 : ∀ s ∈ [p6 0 2 1 3 4 5, p6 0 2 1 3 5 4], ∀ i j : Fin 6, s i = s j → i = j := by decide +kernel
theorem t5 : ∀ s ∈ [(![0,2,1,3,4,5] : Fin 6 → Fin 6), ![0,2,1,3,4,5]], ∀ i j : Fin 6, s i = s j → i = j := by decide +kernel
