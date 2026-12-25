import PaperVerifier.TorusModel.LinkBlocking
import Mathlib.Analysis.SpecialFunctions.Exp

namespace TorusModel.FiniteCountingChangeOfVariables

abbrev Configuration (n : Nat) (G : Type*) := Fin n -> G

def twistCoordinate {n : Nat} {G : Type*} [Group G]
    (c : G) (i : Fin n) (u : Configuration n G) : Configuration n G :=
  fun j => if j = i then c * u j else u j

def twistCoordinateEquiv {n : Nat} {G : Type*} [Group G]
    (c : G) (i : Fin n) : Equiv (Configuration n G) (Configuration n G) where
  toFun := twistCoordinate c i
  invFun := twistCoordinate (Inv.inv c) i
  left_inv := by
    intro u
    funext j
    by_cases h : j = i <;> simp [twistCoordinate, h]
  right_inv := by
    intro u
    funext j
    by_cases h : j = i <;> simp [twistCoordinate, h]

/-- A single-coordinate group translation preserves every finite counting sum. -/
theorem finite_counting_sum_invariant {n : Nat} {G : Type*} [Group G] [Fintype G]
    {R : Type*} [AddCommMonoid R] (c : G) (i : Fin n)
    (f : Configuration n G -> R) :
    (Finset.univ.sum fun u : Configuration n G => f (twistCoordinate c i u)) =
      (Finset.univ.sum fun u : Configuration n G => f u) := by
  change (Finset.univ.sum fun u : Configuration n G => f ((twistCoordinateEquiv c i) u)) =
    (Finset.univ.sum fun u : Configuration n G => f u)
  exact Equiv.sum_comp (twistCoordinateEquiv c i) f

noncomputable def partitionFunction {n : Nat} {G : Type*} [Group G] [Fintype G]
    (S : Configuration n G -> Real) : Real :=
  Finset.univ.sum fun u => Real.exp (-S u)

noncomputable def twistedPartitionFunction {n : Nat} {G : Type*} [Group G] [Fintype G]
    (c : G) (i : Fin n) (S : Configuration n G -> Real) : Real :=
  Finset.univ.sum fun u => Real.exp (-S (twistCoordinate c i u))

/-- The finite counting-measure partition function is unchanged by a
single-coordinate change of variables. -/
theorem finite_partition_invariant {n : Nat} {G : Type*} [Group G] [Fintype G]
    (c : G) (i : Fin n) (S : Configuration n G -> Real) :
    twistedPartitionFunction c i S = partitionFunction S := by
  exact finite_counting_sum_invariant c i (fun u => Real.exp (-S u))

/-- A finite ordered stack of coordinate translations acts by an equivalence
on the finite configuration space. -/
def twistStackEquiv {n : Nat} {G : Type*} [Group G] :
    List (Fin n × G) -> Equiv (Configuration n G) (Configuration n G)
  | [] => Equiv.refl _
  | (i, c) :: rest => (twistCoordinateEquiv c i).trans (twistStackEquiv rest)

def applyTwistStack {n : Nat} {G : Type*} [Group G]
    (stack : List (Fin n × G)) (u : Configuration n G) : Configuration n G :=
  twistStackEquiv stack u

/-- Any finite ordered stack of coordinate translations preserves counting sums. -/
theorem finite_counting_sum_stack_invariant {n : Nat} {G : Type*} [Group G] [Fintype G]
    {R : Type*} [AddCommMonoid R]
    (stack : List (Fin n × G)) (f : Configuration n G -> R) :
    (Finset.univ.sum fun u : Configuration n G => f (applyTwistStack stack u)) =
      (Finset.univ.sum fun u : Configuration n G => f u) := by
  change (Finset.univ.sum fun u : Configuration n G => f (twistStackEquiv stack u)) =
    (Finset.univ.sum fun u : Configuration n G => f u)
  exact Equiv.sum_comp (twistStackEquiv stack) f

noncomputable def stackedTwistedPartitionFunction
    {n : Nat} {G : Type*} [Group G] [Fintype G]
    (stack : List (Fin n × G)) (S : Configuration n G -> Real) : Real :=
  Finset.univ.sum fun u => Real.exp (-S (applyTwistStack stack u))

/-- The finite counting-measure partition function is invariant under every
finite ordered stack of coordinate translations. -/
theorem finite_partition_stack_invariant
    {n : Nat} {G : Type*} [Group G] [Fintype G]
    (stack : List (Fin n × G)) (S : Configuration n G -> Real) :
    stackedTwistedPartitionFunction stack S = partitionFunction S := by
  exact finite_counting_sum_stack_invariant stack (fun u => Real.exp (-S u))
/-- A block map that intertwines fine and coarse equivalences preserves every
finite counting sum of a coarse observable. -/
theorem finite_block_sum_invariant_of_equivariant
    {X Y R : Type*} [Fintype X] [AddCommMonoid R]
    (fineTwist : Equiv X X) (coarseTwist : Equiv Y Y)
    (blockMap : X -> Y)
    (hcomm : forall x, blockMap (fineTwist x) = coarseTwist (blockMap x))
    (f : Y -> R) :
    (Finset.univ.sum fun x => f (coarseTwist (blockMap x))) =
      (Finset.univ.sum fun x => f (blockMap x)) := by
  calc
    (Finset.univ.sum fun x => f (coarseTwist (blockMap x))) =
        (Finset.univ.sum fun x => f (blockMap (fineTwist x))) := by
      apply Finset.sum_congr rfl
      intro x hx
      rw [← hcomm x]
    _ = (Finset.univ.sum fun x => f (blockMap x)) :=
      Equiv.sum_comp fineTwist (fun x => f (blockMap x))

noncomputable def blockedCountingPartition
    {X Y : Type*} [Fintype X]
    (blockMap : X -> Y) (S : Y -> Real) : Real :=
  Finset.univ.sum fun x => Real.exp (-S (blockMap x))

/-- Under the same intertwining hypothesis, the finite blocked Boltzmann
partition sum is invariant under the induced coarse twist. -/
theorem finite_block_partition_invariant_of_equivariant
    {X Y : Type*} [Fintype X]
    (fineTwist : Equiv X X) (coarseTwist : Equiv Y Y)
    (blockMap : X -> Y)
    (hcomm : forall x, blockMap (fineTwist x) = coarseTwist (blockMap x))
    (S : Y -> Real) :
    (Finset.univ.sum fun x => Real.exp (-S (coarseTwist (blockMap x)))) =
      blockedCountingPartition blockMap S := by
  exact finite_block_sum_invariant_of_equivariant fineTwist coarseTwist blockMap hcomm
    (fun y => Real.exp (-S y))
def pathWord {n : Nat} {G : Type*} [Group G]
    (u : Configuration n G) : List G := List.ofFn u

theorem pathWord_coordinate_twist {n : Nat} {G : Type*} [Group G]
    (z : G) (i : Fin n) (u : Configuration n G) :
    List.ofFn (twistCoordinate z i u) =
      TorusModel.twistOne z i.val (List.ofFn u) := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
      cases i using Fin.cases with
      | zero =>
          simp [twistCoordinate, TorusModel.twistOne, List.ofFn_succ]
      | succ i =>
          have hzero : Ne (0 : Fin (n + 1)) (Fin.succ i) :=
            Ne.symm (Fin.succ_ne_zero i)
          have hhead : twistCoordinate z (Fin.succ i) u 0 = u 0 := by
            simp [twistCoordinate, hzero]
          have htail :
              List.ofFn (fun j : Fin n => twistCoordinate z (Fin.succ i) u j.succ) =
                TorusModel.twistOne z i.val
                  (List.ofFn (fun j : Fin n => u j.succ)) := by
            have hi := ih i (fun j : Fin n => u j.succ)
            have hsucc : forall j : Fin n, (j.succ = Fin.succ i) <-> j = i := by
              intro j
              constructor
              · intro h
                apply Fin.ext
                exact Nat.succ.inj (congrArg Fin.val h)
              · rintro rfl
                rfl
            have hfun :
                (fun j : Fin n => twistCoordinate z (Fin.succ i) u j.succ) =
                  (fun j : Fin n => twistCoordinate z i (fun k : Fin n => u k.succ) j) := by
              funext j
              simp [twistCoordinate, hsucc j]
            rw [hfun]
            exact hi
          simp only [List.ofFn_succ]
          rw [hhead, htail]
          simp [TorusModel.twistOne, Fin.val_succ]

theorem pathProduct_coordinate_twist {n : Nat} {G : Type*} [Group G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (i : Fin n) (u : Configuration n G) :
    (pathWord (twistCoordinate z i u)).prod = z * (pathWord u).prod := by
  change (List.ofFn (twistCoordinate z i u)).prod = z * (List.ofFn u).prod
  rw [pathWord_coordinate_twist]
  exact TorusModel.twistOne_prod z hz (List.ofFn u) i.val
    (by simp)

theorem finite_block_surjective_of_equal_positive_fibers
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (d : Nat) (hd : 0 < d)
    (hfiber : forall y, Fintype.card {x : X // block x = y} = d) :
    Function.Surjective block := by
  intro y
  have hpos : 0 < Fintype.card {x : X // block x = y} := by
    rw [hfiber y]
    exact hd
  have hx : Nonempty {x : X // block x = y} := Fintype.card_pos_iff.mp hpos
  cases hx with
  | intro x => exact Exists.intro x.1 x.2

/-- The fine counting-measure sum of a coarse observable is the common fiber
size times its coarse sum. -/
theorem finite_block_partition_sum
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (d : Nat)
    (hfiber : forall y, Fintype.card {x : X // block x = y} = d)
    (g : Y -> Real) :
    Finset.sum Finset.univ (fun x : X => g (block x)) =
      (d : Real) * Finset.sum Finset.univ g := by
  have hfiberwise :
      Finset.sum Finset.univ (fun y : Y =>
        Finset.sum Finset.univ (fun x : {x : X // block x = y} => g (block x.1))) =
      Finset.sum Finset.univ (fun x : X => g (block x)) := by
    exact Fintype.sum_fiberwise block (fun x => g (block x))
  have hinner (y : Y) :
      Finset.sum Finset.univ (fun x : {x : X // block x = y} => g (block x.1)) =
        (d : Real) * g y := by
    calc
      Finset.sum Finset.univ (fun x : {x : X // block x = y} => g (block x.1)) =
          Finset.sum Finset.univ (fun _ : {x : X // block x = y} => g y) := by
        apply Finset.sum_congr rfl
        intro x hx
        rw [x.property]
      _ = (Fintype.card {x : X // block x = y} : Real) * g y := by simp
      _ = (d : Real) * g y := by rw [hfiber y]
  calc
    Finset.sum Finset.univ (fun x : X => g (block x)) =
        Finset.sum Finset.univ (fun y : Y =>
          Finset.sum Finset.univ (fun x : {x : X // block x = y} => g (block x.1))) :=
      hfiberwise.symm
    _ = Finset.sum Finset.univ (fun y : Y => (d : Real) * g y) := by
      apply Finset.sum_congr rfl
      intro y hy
      exact hinner y
    _ = (d : Real) * Finset.sum Finset.univ g := by rw [Finset.mul_sum]

/-- Reindexing the coarse state by a bijective twist leaves the fine counting
partition sum unchanged when every block fiber has the same size. -/
theorem finite_block_partition_sum_invariant_under_twist
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (d : Nat)
    (hfiber : forall y, Fintype.card {x : X // block x = y} = d)
    (twist : Y ≃ Y) (g : Y -> Real) :
    Finset.sum Finset.univ (fun x : X => g (twist (block x))) =
      Finset.sum Finset.univ (fun x : X => g (block x)) := by
  calc
    Finset.sum Finset.univ (fun x : X => g (twist (block x))) =
        (d : Real) * Finset.sum Finset.univ (fun y : Y => g (twist y)) :=
      finite_block_partition_sum block d hfiber (fun y => g (twist y))
    _ = (d : Real) * Finset.sum Finset.univ g := by
      rw [Equiv.sum_comp twist g]
    _ = Finset.sum Finset.univ (fun x : X => g (block x)) :=
      (finite_block_partition_sum block d hfiber g).symm


/-- Any observable of the ordered path product has the same finite counting
sum after a central element is inserted at one link coordinate. -/
theorem finite_path_product_observable_invariant
    {n : Nat} {G : Type*} [Group G] [Fintype G]
    {R : Type*} [AddCommMonoid R]
    (z : G) (hz : forall x : G, x * z = z * x)
    (i : Fin n) (f : G -> R) :
    (Finset.univ.sum fun u : Configuration n G => f (z * (pathWord u).prod)) =
      (Finset.univ.sum fun u : Configuration n G => f ((pathWord u).prod)) := by
  calc
    (Finset.univ.sum fun u : Configuration n G => f (z * (pathWord u).prod)) =
        (Finset.univ.sum fun u : Configuration n G =>
          f ((pathWord (twistCoordinate z i u)).prod)) := by
      apply Finset.sum_congr rfl
      intro u hu
      have h := pathProduct_coordinate_twist z hz i u
      simpa [pathWord] using (congrArg f h).symm
    _ = (Finset.univ.sum fun u : Configuration n G => f ((pathWord u).prod)) :=
      finite_counting_sum_invariant z i (fun u => f ((pathWord u).prod))

/-- Boltzmann sums depending only on the ordered path product are invariant
under a central twist in finite counting measure. -/
theorem finite_path_product_partition_invariant
    {n : Nat} {G : Type*} [Group G] [Fintype G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (i : Fin n) (S : G -> Real) :
    (Finset.univ.sum fun u : Configuration n G =>
      Real.exp (-S (z * (pathWord u).prod))) =
        (Finset.univ.sum fun u : Configuration n G =>
          Real.exp (-S ((pathWord u).prod))) := by
  exact finite_path_product_observable_invariant z hz i
    (fun g => Real.exp (-S g))

abbrev AlignedBlockConfig (m k : Nat) (G : Type*) := Fin m -> Fin k -> G

def alignedBlockMap {m k : Nat} {G : Type*} [Group G]
    (U : AlignedBlockConfig m k G) : Fin m -> G :=
  fun b => (TorusModel.FiniteCountingChangeOfVariables.pathWord (U b)).prod

def alignedFineBlockTwist {m k : Nat} {G : Type*} [Group G]
    (z : G) (b : Fin m) (j : Fin k) (U : AlignedBlockConfig m k G) : AlignedBlockConfig m k G :=
  fun b' =>
    if b' = b then
      TorusModel.FiniteCountingChangeOfVariables.twistCoordinate z j (U b')
    else U b'

def alignedCoarseBlockTwist {m : Nat} {G : Type*} [Group G]
    (z : G) (b : Fin m) (V : Fin m -> G) : Fin m -> G :=
  TorusModel.FiniteCountingChangeOfVariables.twistCoordinate z b V

theorem alignedBlockMap_intertwines_single_crossing
    {m k : Nat} {G : Type*} [Group G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (b : Fin m) (j : Fin k) (U : AlignedBlockConfig m k G) :
    alignedBlockMap (alignedFineBlockTwist z b j U) =
      alignedCoarseBlockTwist z b (alignedBlockMap U) := by
  funext a
  by_cases h : a = b
  case pos =>
    subst a
    simpa [alignedBlockMap, alignedFineBlockTwist, alignedCoarseBlockTwist,
      TorusModel.FiniteCountingChangeOfVariables.twistCoordinate] using
      TorusModel.FiniteCountingChangeOfVariables.pathProduct_coordinate_twist
        z hz j (U b)
  case neg =>
    simp [alignedBlockMap, alignedFineBlockTwist, alignedCoarseBlockTwist,
      TorusModel.FiniteCountingChangeOfVariables.twistCoordinate, h]


/-- Changing one fine link inside a fixed aligned block is a bijection of the
finite fine configuration space. -/
def alignedFineBlockTwistEquiv {m k : Nat} {G : Type*} [Group G]
    (z : G) (b : Fin m) (j : Fin k) :
    Equiv (AlignedBlockConfig m k G) (AlignedBlockConfig m k G) where
  toFun := alignedFineBlockTwist z b j
  invFun := alignedFineBlockTwist (Inv.inv z) b j
  left_inv := by
    intro U
    funext b'
    by_cases h : b' = b
    case pos =>
      subst b'
      simp only [alignedFineBlockTwist]
      exact (twistCoordinateEquiv z j).left_inv (U b)
    case neg =>
      simp [alignedFineBlockTwist, h]
  right_inv := by
    intro U
    funext b'
    by_cases h : b' = b
    case pos =>
      subst b'
      simp only [alignedFineBlockTwist]
      exact (twistCoordinateEquiv z j).right_inv (U b)
    case neg =>
      simp [alignedFineBlockTwist, h]

/-- Every coarse observable has an invariant finite counting sum under a
central twist crossing one aligned block: the fine-coordinate change of
variables induces exactly the coarse-coordinate twist. -/
theorem finite_aligned_block_sum_invariant
    {m k : Nat} {G R : Type*} [Group G] [Fintype G] [AddCommMonoid R]
    (z : G) (hz : forall x : G, x * z = z * x)
    (b : Fin m) (j : Fin k) (F : (Fin m -> G) -> R) :
    (Finset.univ.sum fun U : AlignedBlockConfig m k G =>
      F (alignedCoarseBlockTwist z b (alignedBlockMap U))) =
        (Finset.univ.sum fun U : AlignedBlockConfig m k G =>
          F (alignedBlockMap U)) := by
  exact finite_block_sum_invariant_of_equivariant
    (alignedFineBlockTwistEquiv z b j)
    (twistCoordinateEquiv z b)
    alignedBlockMap
    (fun U => alignedBlockMap_intertwines_single_crossing z hz b j U)
    F

end TorusModel.FiniteCountingChangeOfVariables

namespace TorusModel.FiniteCountingChangeOfVariables.Extension

def fiberMultiplicity
    {X Y : Type*} [Fintype X] [DecidableEq Y]
    (block : X -> Y) (y : Y) : Nat :=
  Fintype.card {x : X // block x = y}
/-- Equivariant bijections of fine and coarse states preserve each coarse fiber cardinality. -/
theorem fiberMultiplicity_equivariant
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (fineEquiv : Equiv X X) (coarseEquiv : Equiv Y Y)
    (block : X -> Y)
    (hintertwine : forall x, block (fineEquiv x) = coarseEquiv (block x))
    (y : Y) :
    fiberMultiplicity block (coarseEquiv y) = fiberMultiplicity block y := by
  classical
  let e : {x : X // block x = y} ≃ {x : X // block x = coarseEquiv y} :=
    { toFun := fun x => ⟨fineEquiv x, by
        rw [hintertwine x, x.property]⟩
      invFun := fun x => ⟨fineEquiv.symm x, by
        apply coarseEquiv.injective
        rw [← hintertwine (fineEquiv.symm x), fineEquiv.apply_symm_apply,
          x.property]⟩
      left_inv := by
        intro x
        apply Subtype.ext
        exact fineEquiv.symm_apply_apply x
      right_inv := by
        intro x
        apply Subtype.ext
        exact fineEquiv.apply_symm_apply x }
  change Fintype.card {x : X // block x = coarseEquiv y} =
    Fintype.card {x : X // block x = y}
  exact (Fintype.card_congr e).symm

/-- A general finite push-forward counting identity. Unlike the equal-fiber
formula, it retains the multiplicity of each coarse state. -/
theorem sum_pullback_eq_multiplicity_weighted
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (g : Y -> Real) :
    Finset.sum Finset.univ (fun x : X => g (block x)) =
      Finset.sum Finset.univ
        (fun y : Y => (fiberMultiplicity block y : Real) * g y) := by
  have hfiberwise :
      Finset.sum Finset.univ (fun y : Y =>
        Finset.sum Finset.univ (fun x : {x : X // block x = y} => g (block x.1))) =
      Finset.sum Finset.univ (fun x : X => g (block x)) := by
    exact Fintype.sum_fiberwise block (fun x => g (block x))
  have hinner (y : Y) :
      Finset.sum Finset.univ (fun x : {x : X // block x = y} => g (block x.1)) =
        (fiberMultiplicity block y : Real) * g y := by
    calc
      Finset.sum Finset.univ (fun x : {x : X // block x = y} => g (block x.1)) =
          Finset.sum Finset.univ (fun _ : {x : X // block x = y} => g y) := by
        apply Finset.sum_congr rfl
        intro x hx
        rw [x.property]
      _ = (Fintype.card {x : X // block x = y} : Real) * g y := by simp
      _ = (fiberMultiplicity block y : Real) * g y := by rfl
  calc
    Finset.sum Finset.univ (fun x : X => g (block x)) =
        Finset.sum Finset.univ (fun y : Y =>
          Finset.sum Finset.univ (fun x : {x : X // block x = y} => g (block x.1))) :=
      hfiberwise.symm
    _ = Finset.sum Finset.univ
        (fun y : Y => (fiberMultiplicity block y : Real) * g y) := by
      apply Finset.sum_congr rfl
      intro y hy
      exact hinner y

/-- Fine counting-measure partition sum of an action pulled back from coarse
states equals the multiplicity-weighted coarse partition sum. -/
noncomputable def finePartition
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (S : Y -> Real) : Real :=
  Finset.sum Finset.univ (fun x : X => Real.exp (-S (block x)))

noncomputable def weightedCoarsePartition
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (S : Y -> Real) : Real :=
  Finset.sum Finset.univ
    (fun y : Y => (fiberMultiplicity block y : Real) * Real.exp (-S y))

noncomputable def fineNumerator
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (S O : Y -> Real) : Real :=
  Finset.sum Finset.univ
    (fun x : X => Real.exp (-S (block x)) * O (block x))

noncomputable def weightedCoarseNumerator
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (S O : Y -> Real) : Real :=
  Finset.sum Finset.univ
    (fun y : Y => (fiberMultiplicity block y : Real) * (Real.exp (-S y) * O y))

noncomputable def fineGibbsExpectation
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (S O : Y -> Real) : Real :=
  fineNumerator block S O / finePartition block S

noncomputable def weightedCoarseGibbsExpectation
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (S O : Y -> Real) : Real :=
  weightedCoarseNumerator block S O / weightedCoarsePartition block S

theorem finePartition_eq_weightedCoarsePartition
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (S : Y -> Real) :
    finePartition block S = weightedCoarsePartition block S :=
  sum_pullback_eq_multiplicity_weighted block (fun y => Real.exp (-S y))

theorem fineNumerator_eq_weightedCoarseNumerator
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (S O : Y -> Real) :
    fineNumerator block S O = weightedCoarseNumerator block S O :=
  sum_pullback_eq_multiplicity_weighted block
    (fun y => Real.exp (-S y) * O y)

/-- The normalized fine Gibbs expectation equals the coarse expectation with
fiber multiplicities retained. The nonzero weighted coarse partition is
stated explicitly; by the previous identity it is also the fine partition. -/
theorem fine_gibbs_expectation_eq_weighted_coarse
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (S O : Y -> Real)
    (hZ : Ne (weightedCoarsePartition block S) 0) :
    Ne (finePartition block S) 0 /\
      fineGibbsExpectation block S O = weightedCoarseGibbsExpectation block S O := by
  have hZeq := finePartition_eq_weightedCoarsePartition block S
  have hNe : Ne (finePartition block S) 0 := by
    rw [hZeq]
    exact hZ
  constructor
  · exact hNe
  · unfold fineGibbsExpectation weightedCoarseGibbsExpectation
    rw [fineNumerator_eq_weightedCoarseNumerator block S O, hZeq]

/-- When all fibers have the same cardinality, the weighted counting identity
reduces to the common-multiplicity formula. -/
theorem equal_fiber_specialization
    {X Y : Type*} [Fintype X] [Fintype Y] [DecidableEq Y]
    (block : X -> Y) (d : Nat)
    (hfiber : forall y, Fintype.card {x : X // block x = y} = d)
    (g : Y -> Real) :
    Finset.sum Finset.univ (fun x : X => g (block x)) =
      (d : Real) * Finset.sum Finset.univ g := by
  calc
    Finset.sum Finset.univ (fun x : X => g (block x)) =
        Finset.sum Finset.univ
          (fun y : Y => (fiberMultiplicity block y : Real) * g y) :=
      sum_pullback_eq_multiplicity_weighted block g
    _ = Finset.sum Finset.univ (fun y : Y => (d : Real) * g y) := by
      apply Finset.sum_congr rfl
      intro y hy
      simp [fiberMultiplicity, hfiber y]
    _ = (d : Real) * Finset.sum Finset.univ g := by rw [Finset.mul_sum]



end TorusModel.FiniteCountingChangeOfVariables.Extension

namespace TorusModel.FiniteCountingChangeOfVariables.AlignedBlockGibbs

open TorusModel.FiniteCountingChangeOfVariables
open TorusModel.FiniteCountingChangeOfVariables.Extension

theorem twisted_coarse_observable_gibbs_expectation_invariant
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (b : Fin m) (j : Fin k)
    (S O : (Fin m -> G) -> Real)
    (hS : forall V, S (alignedCoarseBlockTwist z b V) = S V)
    (hZ : Ne (finePartition (alignedBlockMap (m := m) (k := k)) S) 0) :
    Ne (finePartition (alignedBlockMap (m := m) (k := k)) S) 0 /\
      fineGibbsExpectation (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (alignedCoarseBlockTwist z b V)) =
      fineGibbsExpectation (alignedBlockMap (m := m) (k := k)) S O := by
  classical
  let block : AlignedBlockConfig m k G -> Fin m -> G :=
    alignedBlockMap (m := m) (k := k)
  have hnum :
      fineNumerator block S (fun V => O (alignedCoarseBlockTwist z b V)) =
        fineNumerator block S O := by
    unfold fineNumerator
    calc
      Finset.sum Finset.univ
          (fun U : AlignedBlockConfig m k G =>
            Real.exp (-S (block U)) *
              O (alignedCoarseBlockTwist z b (block U))) =
        Finset.sum Finset.univ
          (fun U : AlignedBlockConfig m k G =>
            Real.exp (-S (alignedCoarseBlockTwist z b (block U))) *
              O (alignedCoarseBlockTwist z b (block U))) := by
          apply Finset.sum_congr rfl
          intro U hU
          rw [← hS (block U)]
      _ = Finset.sum Finset.univ
          (fun U : AlignedBlockConfig m k G =>
            Real.exp (-S (block U)) * O (block U)) := by
          exact finite_aligned_block_sum_invariant z hz b j
            (fun V => Real.exp (-S V) * O V)
  constructor
  case left =>
    exact hZ
  case right =>
    unfold fineGibbsExpectation
    rw [hnum]

end TorusModel.FiniteCountingChangeOfVariables.AlignedBlockGibbs





namespace TorusModel.FiniteCountingChangeOfVariables.AlignedBlockStack

open TorusModel.FiniteCountingChangeOfVariables
open TorusModel.FiniteCountingChangeOfVariables.Extension

abbrev Config (n : Nat) (G : Type*) := Fin n -> G
abbrev AlignedConfig (m k : Nat) (G : Type*) := Fin m -> Fin k -> G

def uniformStackEquiv {k : Nat} {G : Type*} [Group G]
    (z : G) (coords : List (Fin k)) : Equiv (Config k G) (Config k G) :=
  twistStackEquiv (coords.map fun j => (j, z))

theorem pathProduct_uniform_stack {k : Nat} {G : Type*} [Group G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (coords : List (Fin k)) (u : Config k G) :
    (pathWord (uniformStackEquiv z coords u)).prod =
      z ^ coords.length * (pathWord u).prod := by
  induction coords generalizing u with
  | nil =>
      simp [uniformStackEquiv, twistStackEquiv]
  | cons j rest ih =>
      change (pathWord (uniformStackEquiv z rest (twistCoordinate z j u))).prod =
        z ^ (j :: rest).length * (pathWord u).prod
      calc
        (pathWord (uniformStackEquiv z rest (twistCoordinate z j u))).prod =
            z ^ rest.length * (pathWord (twistCoordinate z j u)).prod :=
          ih (twistCoordinate z j u)
        _ = z ^ rest.length * (z * (pathWord u).prod) := by
          rw [pathProduct_coordinate_twist z hz j u]
        _ = z ^ (rest.length + 1) * (pathWord u).prod := by
          calc
            z ^ rest.length * (z * (pathWord u).prod) =
                (z ^ rest.length * z) * (pathWord u).prod :=
              (mul_assoc (z ^ rest.length) z (pathWord u).prod).symm
            _ = z ^ (rest.length + 1) * (pathWord u).prod := by rw [pow_succ]
        _ = z ^ (j :: rest).length * (pathWord u).prod := by simp

def alignedBlockMap {m k : Nat} {G : Type*} [Group G]
    (U : AlignedConfig m k G) : Fin m -> G :=
  fun b => (pathWord (U b)).prod

def alignedFineStackTwist {m k : Nat} {G : Type*} [Group G]
    (z : G) (b : Fin m) (coords : List (Fin k))
    (U : AlignedConfig m k G) : AlignedConfig m k G :=
  fun b' => if b' = b then uniformStackEquiv z coords (U b') else U b'

def alignedCoarseStackTwist {m : Nat} {G : Type*} [Group G]
    (z : G) (b : Fin m) (coords : List (Fin k))
    (V : Fin m -> G) : Fin m -> G :=
  twistCoordinate (z ^ coords.length) b V

theorem alignedBlockMap_intertwines_stack
    {m k : Nat} {G : Type*} [Group G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (b : Fin m) (coords : List (Fin k)) (U : AlignedConfig m k G) :
    alignedBlockMap (alignedFineStackTwist z b coords U) =
      alignedCoarseStackTwist z b coords (alignedBlockMap U) := by
  funext a
  by_cases h : a = b
  case pos =>
    subst a
    simpa [alignedBlockMap, alignedFineStackTwist,
      alignedCoarseStackTwist, twistCoordinate] using
      pathProduct_uniform_stack z hz coords (U b)
  case neg =>
    simp [alignedBlockMap, alignedFineStackTwist, alignedCoarseStackTwist,
      twistCoordinate, h]

def alignedFineStackTwistEquiv {m k : Nat} {G : Type*} [Group G]
    (b : Fin m) (e : Equiv (Config k G) (Config k G)) :
    Equiv (AlignedConfig m k G) (AlignedConfig m k G) where
  toFun U := fun b' => if b' = b then e (U b') else U b'
  invFun U := fun b' => if b' = b then e.symm (U b') else U b'
  left_inv := by
    intro U
    funext b'
    by_cases h : b' = b
    case pos =>
      subst b'
      simp only
      exact e.left_inv (U b)
    case neg =>
      simp [h]
  right_inv := by
    intro U
    funext b'
    by_cases h : b' = b
    case pos =>
      subst b'
      simp only
      exact e.right_inv (U b)
    case neg =>
      simp [h]

theorem finite_aligned_block_stack_sum_invariant
    {m k : Nat} {G R : Type*} [Group G] [Fintype G] [AddCommMonoid R]
    (z : G) (hz : forall x : G, x * z = z * x)
    (b : Fin m) (coords : List (Fin k))
    (F : (Fin m -> G) -> R) :
    (Finset.univ.sum fun U : AlignedConfig m k G =>
      F (alignedCoarseStackTwist z b coords (alignedBlockMap U))) =
      (Finset.univ.sum fun U : AlignedConfig m k G => F (alignedBlockMap U)) := by
  exact finite_block_sum_invariant_of_equivariant
    (alignedFineStackTwistEquiv b (uniformStackEquiv z coords))
    (twistCoordinateEquiv (z ^ coords.length) b)
    alignedBlockMap
    (fun U => alignedBlockMap_intertwines_stack z hz b coords U)
    F


/-- The coarse twist induced by a stack of central crossings, packaged as an equivalence. -/
noncomputable def stackTwistEquiv {m k : Nat} {G : Type*} [Group G]
    (z : G) (b : Fin m) (coords : List (Fin k)) :
    Equiv (Fin m -> G) (Fin m -> G) :=
  twistCoordinateEquiv (z ^ coords.length) b

/-- Pull an action back along the inverse coarse stack twist. -/
noncomputable def stackTransformedAction {m k : Nat} {G : Type*} [Group G]
    (z : G) (b : Fin m) (coords : List (Fin k))
    (S : (Fin m -> G) -> Real) : (Fin m -> G) -> Real :=
  fun V => S ((stackTwistEquiv z b coords).symm V)

/-- A simultaneous action pullback preserves the finite partition sum. -/
theorem stack_partition_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (b : Fin m) (coords : List (Fin k))
    (S : (Fin m -> G) -> Real) :
    finePartition (alignedBlockMap (m := m) (k := k)) S =
      finePartition (alignedBlockMap (m := m) (k := k))
        (stackTransformedAction z b coords S) := by
  classical
  let block : AlignedConfig m k G -> Fin m -> G :=
    alignedBlockMap (m := m) (k := k)
  let T := stackTwistEquiv z b coords
  calc
    finePartition block S =
        Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (T (block U)))) := by
      unfold finePartition
      apply Finset.sum_congr rfl
      intro U hU
      simp
    _ = Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (block U))) := by
      have h := finite_aligned_block_stack_sum_invariant
        z hz b coords (fun V => Real.exp (-S (T.symm V)))
      change (Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (T (block U))))) =
        (Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (block U)))) at h
      exact h
    _ = finePartition block (stackTransformedAction z b coords S) := by
      unfold finePartition stackTransformedAction
      rfl

/-- Twisting the observable and pulling back the action preserves the finite numerator. -/
theorem stack_numerator_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (b : Fin m) (coords : List (Fin k))
    (S O : (Fin m -> G) -> Real) :
    fineNumerator (alignedBlockMap (m := m) (k := k)) S
        (fun V => O ((stackTwistEquiv z b coords) V)) =
      fineNumerator (alignedBlockMap (m := m) (k := k))
        (stackTransformedAction z b coords S) O := by
  classical
  let block : AlignedConfig m k G -> Fin m -> G :=
    alignedBlockMap (m := m) (k := k)
  let T := stackTwistEquiv z b coords
  calc
    fineNumerator block S (fun V => O (T V)) =
        Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (T (block U)))) * O (T (block U)) := by
      unfold fineNumerator
      apply Finset.sum_congr rfl
      intro U hU
      simp
    _ = Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (block U))) * O (block U) := by
      have h := finite_aligned_block_stack_sum_invariant
        z hz b coords (fun V => Real.exp (-S (T.symm V)) * O V)
      change (Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (T (block U)))) * O (T (block U))) =
        (Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (block U))) * O (block U)) at h
      exact h
    _ = fineNumerator block (stackTransformedAction z b coords S) O := by
      unfold fineNumerator stackTransformedAction
      rfl

/-- Finite Gibbs covariance under a central crossing stack.  This theorem transforms
both the observable and the action; fixed-action invariance is the specialization below. -/
theorem stack_gibbs_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (b : Fin m) (coords : List (Fin k))
    (S O : (Fin m -> G) -> Real)
    (hZ : Ne (finePartition (alignedBlockMap (m := m) (k := k)) S) 0) :
    And
      (Ne (finePartition (alignedBlockMap (m := m) (k := k))
        (stackTransformedAction z b coords S)) 0)
      (fineGibbsExpectation (alignedBlockMap (m := m) (k := k)) S
        (fun V => O ((stackTwistEquiv z b coords) V)) =
       fineGibbsExpectation (alignedBlockMap (m := m) (k := k))
        (stackTransformedAction z b coords S) O) := by
  have hZeq := stack_partition_covariance z hz b coords S
  have hNe : Ne (finePartition (alignedBlockMap (m := m) (k := k))
      (stackTransformedAction z b coords S)) 0 := by
    rw [hZeq.symm]
    exact hZ
  constructor
  case left => exact hNe
  case right =>
    unfold fineGibbsExpectation
    rw [stack_numerator_covariance z hz b coords S O, hZeq]

/-- If the action is invariant under the coarse stack twist, the normalized finite
Gibbs expectation of a twisted observable equals the original expectation. -/
theorem twisted_stack_coarse_observable_gibbs_expectation_invariant
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (b : Fin m) (coords : List (Fin k))
    (S O : (Fin m -> G) -> Real)
    (hS : forall V, S (alignedCoarseStackTwist z b coords V) = S V)
    (hZ : Ne (finePartition (alignedBlockMap (m := m) (k := k)) S) 0) :
    And
      (Ne (finePartition (alignedBlockMap (m := m) (k := k)) S) 0)
      (fineGibbsExpectation (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (alignedCoarseStackTwist z b coords V)) =
       fineGibbsExpectation (alignedBlockMap (m := m) (k := k)) S O) := by
  let T := stackTwistEquiv z b coords
  have hAction : stackTransformedAction z b coords S = S := by
    funext V
    change S (T.symm V) = S V
    calc
      S (T.symm V) = S (alignedCoarseStackTwist z b coords (T.symm V)) :=
        (hS (T.symm V)).symm
      _ = S (T (T.symm V)) := by rfl
      _ = S V := by rw [T.apply_symm_apply]
  have hCov := stack_gibbs_covariance z hz b coords S O hZ
  rw [hAction] at hCov
  have hObs :
      (fun V => O (alignedCoarseStackTwist z b coords V)) =
      (fun V => O (T V)) := by
    rfl
  rw [hObs]
  exact hCov
/-- An ordered list of central crossing stacks, each attached to one coarse block. -/
abbrev CrossingBatch (m k : Nat) := List (Fin m × List (Fin k))

/-- Fine configuration equivalence obtained by applying an ordered crossing batch. -/
def alignedFineBatchEquiv {m k : Nat} {G : Type*} [Group G]
    (z : G) : CrossingBatch m k ->
      Equiv (AlignedConfig m k G) (AlignedConfig m k G)
  | [] => Equiv.refl _
  | (b, coords) :: rest =>
      (alignedFineStackTwistEquiv b (uniformStackEquiv z coords)).trans
        (alignedFineBatchEquiv z rest)

/-- Coarse configuration equivalence induced by the same ordered crossing batch. -/
def alignedCoarseBatchEquiv {m k : Nat} {G : Type*} [Group G]
    (z : G) (batch : CrossingBatch m k) :
    Equiv (Fin m -> G) (Fin m -> G) :=
  TorusModel.FiniteCountingChangeOfVariables.twistStackEquiv
    (batch.map fun step => (step.1, z ^ step.2.length))

/-- The block map intertwines every ordered multi-block central crossing batch. -/
theorem alignedBlockMap_intertwines_batch
    {m k : Nat} {G : Type*} [Group G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (batch : CrossingBatch m k) (U : AlignedConfig m k G) :
    alignedBlockMap (alignedFineBatchEquiv z batch U) =
      alignedCoarseBatchEquiv z batch (alignedBlockMap U) := by
  induction batch generalizing U with
  | nil => rfl
  | cons step rest ih =>
      rcases step with ⟨b, coords⟩
      change alignedBlockMap
          (alignedFineBatchEquiv z rest (alignedFineStackTwist z b coords U)) =
        alignedCoarseBatchEquiv z rest
          (alignedCoarseStackTwist z b coords (alignedBlockMap U))
      calc
        alignedBlockMap
            (alignedFineBatchEquiv z rest (alignedFineStackTwist z b coords U)) =
          alignedCoarseBatchEquiv z rest
            (alignedBlockMap (alignedFineStackTwist z b coords U)) :=
          ih (alignedFineStackTwist z b coords U)
        _ = alignedCoarseBatchEquiv z rest
            (alignedCoarseStackTwist z b coords (alignedBlockMap U)) := by
          rw [alignedBlockMap_intertwines_stack z hz b coords U]

/-- The counting-measure push-forward multiplicity is constant along every coarse batch orbit. -/
theorem batch_fiberMultiplicity_invariant
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (batch : CrossingBatch m k) (y : Fin m -> G) :
    fiberMultiplicity (alignedBlockMap (m := m) (k := k))
        (alignedCoarseBatchEquiv z batch y) =
      fiberMultiplicity (alignedBlockMap (m := m) (k := k)) y := by
  exact fiberMultiplicity_equivariant
    (alignedFineBatchEquiv z batch)
    (alignedCoarseBatchEquiv z batch)
    alignedBlockMap
    (fun U => alignedBlockMap_intertwines_batch z hz batch U)
    y
/-- Finite counting sums are invariant under any ordered multi-block central crossing batch. -/
theorem finite_aligned_block_batch_sum_invariant
    {m k : Nat} {G R : Type*} [Group G] [Fintype G] [AddCommMonoid R]
    (z : G) (hz : forall x : G, x * z = z * x)
    (batch : CrossingBatch m k) (F : (Fin m -> G) -> R) :
    (Finset.univ.sum fun U : AlignedConfig m k G =>
      F (alignedCoarseBatchEquiv z batch (alignedBlockMap U))) =
    (Finset.univ.sum fun U : AlignedConfig m k G => F (alignedBlockMap U)) := by
  exact TorusModel.FiniteCountingChangeOfVariables.finite_block_sum_invariant_of_equivariant
    (alignedFineBatchEquiv z batch)
    (alignedCoarseBatchEquiv z batch)
    alignedBlockMap
    (fun U => alignedBlockMap_intertwines_batch z hz batch U)
    F
/-- Pull an action back along the inverse of an ordered coarse crossing batch. -/
noncomputable def batchTransformedAction
    {m k : Nat} {G : Type*} [Group G]
    (z : G) (batch : CrossingBatch m k)
    (S : (Fin m -> G) -> Real) : (Fin m -> G) -> Real :=
  fun V => S ((alignedCoarseBatchEquiv z batch).symm V)

/-- Simultaneously transporting an action along a batch preserves the finite partition sum. -/
theorem batch_partition_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (batch : CrossingBatch m k) (S : (Fin m -> G) -> Real) :
    finePartition (alignedBlockMap (m := m) (k := k)) S =
      finePartition (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S) := by
  classical
  let block : AlignedConfig m k G -> Fin m -> G :=
    alignedBlockMap (m := m) (k := k)
  let T := alignedCoarseBatchEquiv z batch
  calc
    finePartition block S =
        Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (T (block U)))) := by
      unfold finePartition
      apply Finset.sum_congr rfl
      intro U hU
      simp
    _ = Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (block U))) := by
      have h := finite_aligned_block_batch_sum_invariant
        z hz batch (fun V => Real.exp (-S (T.symm V)))
      change (Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (T (block U))))) =
        (Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (block U)))) at h
      exact h
    _ = finePartition block (batchTransformedAction z batch S) := by
      unfold finePartition batchTransformedAction
      rfl

/-- Simultaneously transporting an observable and action along a batch preserves the numerator. -/
theorem batch_numerator_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (batch : CrossingBatch m k) (S O : (Fin m -> G) -> Real) :
    fineNumerator (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (alignedCoarseBatchEquiv z batch V)) =
      fineNumerator (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S) O := by
  classical
  let block : AlignedConfig m k G -> Fin m -> G :=
    alignedBlockMap (m := m) (k := k)
  let T := alignedCoarseBatchEquiv z batch
  calc
    fineNumerator block S (fun V => O (T V)) =
        Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (T (block U)))) * O (T (block U)) := by
      unfold fineNumerator
      apply Finset.sum_congr rfl
      intro U hU
      simp
    _ = Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (block U))) * O (block U) := by
      have h := finite_aligned_block_batch_sum_invariant
        z hz batch (fun V => Real.exp (-S (T.symm V)) * O V)
      change (Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (T (block U)))) * O (T (block U))) =
        (Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (block U))) * O (block U)) at h
      exact h
    _ = fineNumerator block (batchTransformedAction z batch S) O := by
      unfold fineNumerator batchTransformedAction
      rfl

/-- Finite Gibbs covariance under any ordered multi-block central crossing batch. -/
theorem batch_gibbs_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (batch : CrossingBatch m k) (S O : (Fin m -> G) -> Real)
    (hZ : Ne (finePartition (alignedBlockMap (m := m) (k := k)) S) 0) :
    And
      (Ne (finePartition (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S)) 0)
      (fineGibbsExpectation (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (alignedCoarseBatchEquiv z batch V)) =
       fineGibbsExpectation (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S) O) := by
  have hZeq := batch_partition_covariance z hz batch S
  have hNe : Ne (finePartition (alignedBlockMap (m := m) (k := k))
      (batchTransformedAction z batch S)) 0 := by
    rw [hZeq.symm]
    exact hZ
  constructor
  case left => exact hNe
  case right =>
    unfold fineGibbsExpectation
    rw [batch_numerator_covariance z hz batch S O, hZeq]

/-- For a batch-invariant action, the normalized finite Gibbs expectation is batch-invariant. -/
theorem twisted_batch_coarse_observable_gibbs_expectation_invariant
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (batch : CrossingBatch m k) (S O : (Fin m -> G) -> Real)
    (hS : forall V, S (alignedCoarseBatchEquiv z batch V) = S V)
    (hZ : Ne (finePartition (alignedBlockMap (m := m) (k := k)) S) 0) :
    And
      (Ne (finePartition (alignedBlockMap (m := m) (k := k)) S) 0)
      (fineGibbsExpectation (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (alignedCoarseBatchEquiv z batch V)) =
       fineGibbsExpectation (alignedBlockMap (m := m) (k := k)) S O) := by
  let T := alignedCoarseBatchEquiv z batch
  have hAction : batchTransformedAction z batch S = S := by
    funext V
    change S (T.symm V) = S V
    calc
      S (T.symm V) = S (T (T.symm V)) := (hS (T.symm V)).symm
      _ = S V := by rw [T.apply_symm_apply]
  have hCov := batch_gibbs_covariance z hz batch S O hZ
  rw [hAction] at hCov
  exact hCov
/-- An ordered batch whose crossings may use different central group elements. -/
abbrev MarkedCrossingBatch (m k : Nat) (G : Type*) :=
  List (Fin m × (G × List (Fin k)))

def markedFineBatchEquiv {m k : Nat} {G : Type*} [Group G]
    (batch : MarkedCrossingBatch m k G) :
    Equiv (AlignedConfig m k G) (AlignedConfig m k G) :=
  match batch with
  | [] => Equiv.refl _
  | step :: rest =>
      (alignedFineStackTwistEquiv step.1
        (uniformStackEquiv step.2.1 step.2.2)).trans
        (markedFineBatchEquiv rest)

def markedCoarseBatchEquiv {m k : Nat} {G : Type*} [Group G]
    (batch : MarkedCrossingBatch m k G) :
    Equiv (Fin m -> G) (Fin m -> G) :=
  TorusModel.FiniteCountingChangeOfVariables.twistStackEquiv
    (batch.map fun step => (step.1, step.2.1 ^ step.2.2.length))

def allCrossingsCentral {m k : Nat} {G : Type*} [Group G]
    (batch : MarkedCrossingBatch m k G) : Prop :=
  forall step, List.Mem step batch ->
    forall x : G, x * step.2.1 = step.2.1 * x

/-- The block map intertwines an ordered batch with a possibly different central element
at each crossing. -/
theorem alignedBlockMap_intertwines_marked_batch
    {m k : Nat} {G : Type*} [Group G]
    (batch : MarkedCrossingBatch m k G)
    (hcentral : allCrossingsCentral batch)
    (U : AlignedConfig m k G) :
    alignedBlockMap (markedFineBatchEquiv batch U) =
      markedCoarseBatchEquiv batch (alignedBlockMap U) := by
  induction batch generalizing U with
  | nil => rfl
  | cons step rest ih =>
      have hz : forall x : G, x * step.2.1 = step.2.1 * x :=
        hcentral step List.mem_cons_self
      change alignedBlockMap
          (markedFineBatchEquiv rest
            (alignedFineStackTwist step.2.1 step.1 step.2.2 U)) =
        markedCoarseBatchEquiv rest
          (alignedCoarseStackTwist step.2.1 step.1 step.2.2 (alignedBlockMap U))
      calc
        alignedBlockMap
            (markedFineBatchEquiv rest
              (alignedFineStackTwist step.2.1 step.1 step.2.2 U)) =
          markedCoarseBatchEquiv rest
            (alignedBlockMap (alignedFineStackTwist step.2.1 step.1 step.2.2 U)) :=
          ih (fun t ht x => hcentral t (List.mem_cons_of_mem _ ht) x) _
        _ = markedCoarseBatchEquiv rest
            (alignedCoarseStackTwist step.2.1 step.1 step.2.2 (alignedBlockMap U)) := by
          rw [alignedBlockMap_intertwines_stack step.2.1 hz step.1 step.2.2 U]

/-- Fiber multiplicity is constant along the orbit of a marked crossing batch. -/
theorem marked_batch_fiberMultiplicity_invariant
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (batch : MarkedCrossingBatch m k G)
    (hcentral : allCrossingsCentral batch) (y : Fin m -> G) :
    fiberMultiplicity (alignedBlockMap (m := m) (k := k))
        (markedCoarseBatchEquiv batch y) =
      fiberMultiplicity (alignedBlockMap (m := m) (k := k)) y := by
  exact fiberMultiplicity_equivariant
    (markedFineBatchEquiv batch) (markedCoarseBatchEquiv batch)
    alignedBlockMap
    (fun U => alignedBlockMap_intertwines_marked_batch batch hcentral U) y
/-- Finite counting sums are invariant under any ordered batch of central crossings,
including batches with different central elements. -/
theorem finite_aligned_block_marked_batch_sum_invariant
    {m k : Nat} {G R : Type*} [Group G] [Fintype G] [AddCommMonoid R]
    (batch : MarkedCrossingBatch m k G)
    (hcentral : allCrossingsCentral batch)
    (F : (Fin m -> G) -> R) :
    (Finset.univ.sum fun U : AlignedConfig m k G =>
      F (markedCoarseBatchEquiv batch (alignedBlockMap U))) =
    (Finset.univ.sum fun U : AlignedConfig m k G => F (alignedBlockMap U)) := by
  exact TorusModel.FiniteCountingChangeOfVariables.finite_block_sum_invariant_of_equivariant
    (markedFineBatchEquiv batch) (markedCoarseBatchEquiv batch) alignedBlockMap
    (fun U => alignedBlockMap_intertwines_marked_batch batch hcentral U) F
noncomputable def markedBatchTransformedAction
    {m k : Nat} {G : Type*} [Group G]
    (batch : MarkedCrossingBatch m k G)
    (S : (Fin m -> G) -> Real) : (Fin m -> G) -> Real :=
  fun V => S ((markedCoarseBatchEquiv batch).symm V)

theorem marked_batch_partition_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (batch : MarkedCrossingBatch m k G) (hcentral : allCrossingsCentral batch)
    (S : (Fin m -> G) -> Real) :
    finePartition (alignedBlockMap (m := m) (k := k)) S =
      finePartition (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S) := by
  classical
  let block : AlignedConfig m k G -> Fin m -> G :=
    alignedBlockMap (m := m) (k := k)
  let T := markedCoarseBatchEquiv batch
  calc
    finePartition block S =
        Finset.univ.sum fun U => Real.exp (-S (T.symm (T (block U)))) := by
      unfold finePartition
      apply Finset.sum_congr rfl
      intro U hU
      simp
    _ = Finset.univ.sum fun U => Real.exp (-S (T.symm (block U))) := by
      have h := finite_aligned_block_marked_batch_sum_invariant
        batch hcentral (fun V => Real.exp (-S (T.symm V)))
      change (Finset.univ.sum fun U => Real.exp (-S (T.symm (T (block U))))) =
        (Finset.univ.sum fun U => Real.exp (-S (T.symm (block U)))) at h
      exact h
    _ = finePartition block (markedBatchTransformedAction batch S) := by
      unfold finePartition markedBatchTransformedAction
      rfl

theorem marked_batch_numerator_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (batch : MarkedCrossingBatch m k G) (hcentral : allCrossingsCentral batch)
    (S O : (Fin m -> G) -> Real) :
    fineNumerator (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (markedCoarseBatchEquiv batch V)) =
      fineNumerator (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S) O := by
  classical
  let block : AlignedConfig m k G -> Fin m -> G :=
    alignedBlockMap (m := m) (k := k)
  let T := markedCoarseBatchEquiv batch
  calc
    fineNumerator block S (fun V => O (T V)) =
        Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (T (block U)))) * O (T (block U)) := by
      unfold fineNumerator
      apply Finset.sum_congr rfl
      intro U hU
      simp
    _ = Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (block U))) * O (block U) := by
      have h := finite_aligned_block_marked_batch_sum_invariant
        batch hcentral (fun V => Real.exp (-S (T.symm V)) * O V)
      change (Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (T (block U)))) * O (T (block U))) =
        (Finset.univ.sum fun U =>
          Real.exp (-S (T.symm (block U))) * O (block U)) at h
      exact h
    _ = fineNumerator block (markedBatchTransformedAction batch S) O := by
      unfold fineNumerator markedBatchTransformedAction
      rfl

theorem marked_batch_gibbs_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (batch : MarkedCrossingBatch m k G) (hcentral : allCrossingsCentral batch)
    (S O : (Fin m -> G) -> Real)
    (hZ : Ne (finePartition (alignedBlockMap (m := m) (k := k)) S) 0) :
    And
      (Ne (finePartition (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S)) 0)
      (fineGibbsExpectation (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (markedCoarseBatchEquiv batch V)) =
       fineGibbsExpectation (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S) O) := by
  have hZeq := marked_batch_partition_covariance batch hcentral S
  have hNe : Ne (finePartition (alignedBlockMap (m := m) (k := k))
      (markedBatchTransformedAction batch S)) 0 := by
    rw [hZeq.symm]
    exact hZ
  constructor
  case left => exact hNe
  case right =>
    unfold fineGibbsExpectation
    rw [marked_batch_numerator_covariance batch hcentral S O, hZeq]

theorem marked_batch_gibbs_invariant
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (batch : MarkedCrossingBatch m k G) (hcentral : allCrossingsCentral batch)
    (S O : (Fin m -> G) -> Real)
    (hS : forall V, S (markedCoarseBatchEquiv batch V) = S V)
    (hZ : Ne (finePartition (alignedBlockMap (m := m) (k := k)) S) 0) :
    And
      (Ne (finePartition (alignedBlockMap (m := m) (k := k)) S) 0)
      (fineGibbsExpectation (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (markedCoarseBatchEquiv batch V)) =
       fineGibbsExpectation (alignedBlockMap (m := m) (k := k)) S O) := by
  let T := markedCoarseBatchEquiv batch
  have hAction : markedBatchTransformedAction batch S = S := by
    funext V
    change S (T.symm V) = S V
    calc
      S (T.symm V) = S (T (T.symm V)) := (hS (T.symm V)).symm
      _ = S V := by rw [T.apply_symm_apply]
  have hCov := marked_batch_gibbs_covariance batch hcentral S O hZ
  rw [hAction] at hCov
  exact hCov
/-- The multiplicity-weighted coarse partition is covariant under a marked batch. -/
theorem weightedCoarsePartition_marked_batch_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (batch : MarkedCrossingBatch m k G) (hcentral : allCrossingsCentral batch)
    (S : (Fin m -> G) -> Real) :
    weightedCoarsePartition (alignedBlockMap (m := m) (k := k)) S =
      weightedCoarsePartition (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S) := by
  calc
    weightedCoarsePartition (alignedBlockMap (m := m) (k := k)) S =
        finePartition (alignedBlockMap (m := m) (k := k)) S :=
      (finePartition_eq_weightedCoarsePartition
        (alignedBlockMap (m := m) (k := k)) S).symm
    _ = finePartition (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S) :=
      marked_batch_partition_covariance batch hcentral S
    _ = weightedCoarsePartition (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S) :=
      finePartition_eq_weightedCoarsePartition
        (alignedBlockMap (m := m) (k := k)) (markedBatchTransformedAction batch S)

theorem weightedCoarseNumerator_marked_batch_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (batch : MarkedCrossingBatch m k G) (hcentral : allCrossingsCentral batch)
    (S O : (Fin m -> G) -> Real) :
    weightedCoarseNumerator (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (markedCoarseBatchEquiv batch V)) =
      weightedCoarseNumerator (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S) O := by
  calc
    weightedCoarseNumerator (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (markedCoarseBatchEquiv batch V)) =
      fineNumerator (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (markedCoarseBatchEquiv batch V)) :=
      (fineNumerator_eq_weightedCoarseNumerator
        (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (markedCoarseBatchEquiv batch V))).symm
    _ = fineNumerator (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S) O :=
      marked_batch_numerator_covariance batch hcentral S O
    _ = weightedCoarseNumerator (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S) O :=
      fineNumerator_eq_weightedCoarseNumerator
        (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S) O

theorem weightedCoarseGibbs_marked_batch_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (batch : MarkedCrossingBatch m k G) (hcentral : allCrossingsCentral batch)
    (S O : (Fin m -> G) -> Real) :
    weightedCoarseGibbsExpectation (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (markedCoarseBatchEquiv batch V)) =
      weightedCoarseGibbsExpectation (alignedBlockMap (m := m) (k := k))
        (markedBatchTransformedAction batch S) O := by
  unfold weightedCoarseGibbsExpectation
  rw [weightedCoarseNumerator_marked_batch_covariance batch hcentral S O,
    weightedCoarsePartition_marked_batch_covariance batch hcentral S]

theorem weightedCoarseGibbs_marked_batch_invariant
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (batch : MarkedCrossingBatch m k G) (hcentral : allCrossingsCentral batch)
    (S O : (Fin m -> G) -> Real)
    (hS : forall V, S (markedCoarseBatchEquiv batch V) = S V) :
    weightedCoarseGibbsExpectation (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (markedCoarseBatchEquiv batch V)) =
      weightedCoarseGibbsExpectation (alignedBlockMap (m := m) (k := k)) S O := by
  let T := markedCoarseBatchEquiv batch
  have hAction : markedBatchTransformedAction batch S = S := by
    funext V
    change S (T.symm V) = S V
    calc
      S (T.symm V) = S (T (T.symm V)) := (hS (T.symm V)).symm
      _ = S V := by rw [T.apply_symm_apply]
  have hCov := weightedCoarseGibbs_marked_batch_covariance batch hcentral S O
  rw [hAction] at hCov
  exact hCov
/-- The multiplicity-weighted coarse partition is covariant under an ordered batch. -/
theorem weightedCoarsePartition_batch_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (batch : CrossingBatch m k) (S : (Fin m -> G) -> Real) :
    weightedCoarsePartition (alignedBlockMap (m := m) (k := k)) S =
      weightedCoarsePartition (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S) := by
  calc
    weightedCoarsePartition (alignedBlockMap (m := m) (k := k)) S =
        finePartition (alignedBlockMap (m := m) (k := k)) S :=
      (finePartition_eq_weightedCoarsePartition
        (alignedBlockMap (m := m) (k := k)) S).symm
    _ = finePartition (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S) :=
      batch_partition_covariance z hz batch S
    _ = weightedCoarsePartition (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S) :=
      finePartition_eq_weightedCoarsePartition
        (alignedBlockMap (m := m) (k := k)) (batchTransformedAction z batch S)

/-- The multiplicity-weighted coarse numerator is covariant under an ordered batch. -/
theorem weightedCoarseNumerator_batch_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (batch : CrossingBatch m k) (S O : (Fin m -> G) -> Real) :
    weightedCoarseNumerator (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (alignedCoarseBatchEquiv z batch V)) =
      weightedCoarseNumerator (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S) O := by
  calc
    weightedCoarseNumerator (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (alignedCoarseBatchEquiv z batch V)) =
      fineNumerator (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (alignedCoarseBatchEquiv z batch V)) :=
      (fineNumerator_eq_weightedCoarseNumerator
        (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (alignedCoarseBatchEquiv z batch V))).symm
    _ = fineNumerator (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S) O :=
      batch_numerator_covariance z hz batch S O
    _ = weightedCoarseNumerator (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S) O :=
      fineNumerator_eq_weightedCoarseNumerator
        (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S) O

/-- The normalized multiplicity-weighted coarse expectation is covariant under a batch. -/
theorem weightedCoarseGibbs_batch_covariance
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (batch : CrossingBatch m k) (S O : (Fin m -> G) -> Real) :
    weightedCoarseGibbsExpectation (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (alignedCoarseBatchEquiv z batch V)) =
      weightedCoarseGibbsExpectation (alignedBlockMap (m := m) (k := k))
        (batchTransformedAction z batch S) O := by
  unfold weightedCoarseGibbsExpectation
  rw [weightedCoarseNumerator_batch_covariance z hz batch S O,
    weightedCoarsePartition_batch_covariance z hz batch S]

/-- For a batch-invariant action, the normalized weighted coarse expectation is invariant. -/
theorem weightedCoarseGibbs_batch_invariant
    {m k : Nat} {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (z : G) (hz : forall x : G, x * z = z * x)
    (batch : CrossingBatch m k) (S O : (Fin m -> G) -> Real)
    (hS : forall V, S (alignedCoarseBatchEquiv z batch V) = S V) :
    weightedCoarseGibbsExpectation (alignedBlockMap (m := m) (k := k)) S
        (fun V => O (alignedCoarseBatchEquiv z batch V)) =
      weightedCoarseGibbsExpectation (alignedBlockMap (m := m) (k := k)) S O := by
  let T := alignedCoarseBatchEquiv z batch
  have hAction : batchTransformedAction z batch S = S := by
    funext V
    change S (T.symm V) = S V
    calc
      S (T.symm V) = S (T (T.symm V)) := (hS (T.symm V)).symm
      _ = S V := by rw [T.apply_symm_apply]
  have hCov := weightedCoarseGibbs_batch_covariance z hz batch S O
  rw [hAction] at hCov
  exact hCov
end TorusModel.FiniteCountingChangeOfVariables.AlignedBlockStack