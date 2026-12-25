# Breathing scalar and the gauge stabilizer

The Lean declarations `TorusModel.pointwiseFixer_eq_univ_of_trivial` and `TorusModel.pointwiseFixer_ne_univ_of_moved` formalise the set-theoretic core of the breathing-mode argument. If the declared gauge transformation map acts trivially on the breathing coordinate, every transformation fixes its value. Conversely, if a transformation moves a proposed field value, that value cannot have the full stabilizer.

This does not derive the gauge action from the torus source and does not prove the representation assignments. Those remain premises of the paper's no-go argument.