import Mathlib.Order.RelIso.Basic

namespace TorusModel.PoissonComparison

/- A finite graph-theoretic bridge used by the comparison-bond argument.  The
   probabilistic events must separately provide the three paths; this lemma
   only proves that their concatenation is a path in the same relation. -/
theorem endpoint_hub_corridor_concat
    {V : Type*} {R : V → V → Prop} {u x y v : V}
    (hux : Relation.ReflTransGen R u x)
    (hxy : Relation.ReflTransGen R x y)
    (hyv : Relation.ReflTransGen R y v) :
    Relation.ReflTransGen R u v := by
  exact (hux.trans hxy).trans hyv

theorem endpoint_hub_corridor_concat_of_edges
    {V : Type*} {R : V → V → Prop} {u x y v : V}
    (hux : Relation.TransGen R u x)
    (hxy : Relation.TransGen R x y)
    (hyv : Relation.TransGen R y v) :
    Relation.TransGen R u v := by
  exact (hux.trans hxy).trans hyv

end TorusModel.PoissonComparison

