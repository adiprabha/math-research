import FHM.B.Assembly
import FHM.B.Averaging
import FHM.B.PCABlow
import FHM.B.ReductionClass
import FHM.B.C4Stable
import FHM.B.C4Sides
import FHM.B.ForcedClosure
import FHM.B.C5Dom
import FHM.B.LinkingGraph
import FHM.B.PathOrCycle
import FHM.B.CompareMixed
import FHM.B.CompareOut
import FHM.B.Between
import FHM.B.ClassesToOrder
import FHM.B.OrderToPCA

/-!
# The conditional main theorem

`FHM.conditionalMain : ConditionalMain`: if every proper circular arc graph is `e`-positive, then every
finite graph with no induced claw and no induced net is `e`-positive.  All fourteen components of
`FHM.B.Components` are proved in their own files; this file only puts them together.
-/

namespace FHM

theorem conditionalMain : ConditionalMain :=
  conditionalMain_of_components averaging pcaBlow reductionClass c4Stable c4Sides forcedClosure c5Dom
    linkingGraph pathOrCycle compareMixed compareOut between classesToOrder orderToPCA

end FHM
