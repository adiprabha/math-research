import TheoremA.Main
import Challenge
example : @FHM.chromSym = @Comparator.chromSym := rfl
example : @FHM.arcLift = @Comparator.arcLift := rfl
example : @FHM.IsPCA = @Comparator.IsPCA := rfl
/-- `EPositive` is literally the conclusion of `Comparator.pca_epositive`. -/
example : FHM.PCAPositive := fun V _ _ G hG => Comparator.pca_epositive G hG
