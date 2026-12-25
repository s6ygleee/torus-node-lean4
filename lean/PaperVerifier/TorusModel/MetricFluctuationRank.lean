import Mathlib.Tactic

namespace TorusModel.MetricFluctuationRank

def covariance : Matrix (Fin 10) (Fin 10) Rat := ![
  ![20/81, 2/243, 2/243, 2/243, -16/243, 0, 0, -16/243, 0, -16/243],
  ![2/243, 229/1458, -13/2916, -13/2916, 2/243, -13/2916, -13/2916, 0, 1/1458, 0],
  ![2/243, -13/2916, 229/1458, -13/2916, 0, -13/2916, 1/1458, 2/243, -13/2916, 0],
  ![2/243, -13/2916, -13/2916, 229/1458, 0, 1/1458, -13/2916, 0, -13/2916, 2/243],
  ![-16/243, 2/243, 0, 0, 20/81, 2/243, 2/243, -16/243, 0, -16/243],
  ![0, -13/2916, -13/2916, 1/1458, 2/243, 229/1458, -13/2916, 2/243, -13/2916, 0],
  ![0, -13/2916, 1/1458, -13/2916, 2/243, -13/2916, 229/1458, 0, -13/2916, 2/243],
  ![-16/243, 0, 2/243, 0, -16/243, 2/243, 0, 20/81, 2/243, -16/243],
  ![0, 1/1458, -13/2916, -13/2916, 0, -13/2916, -13/2916, 2/243, 229/1458, 2/243],
  ![-16/243, 0, 0, 2/243, -16/243, 0, 2/243, -16/243, 2/243, 20/81]
]

def inverse : Matrix (Fin 10) (Fin 10) Rat := ![
  ![9963/1280, -459/640, -459/640, -459/640, 5859/1280, -351/640, -351/640, 5859/1280, -351/640, 5859/1280],
  ![-459/640, 2071/320, 17/64, 17/64, -459/640, 17/64, 17/64, -351/640, 19/320, -351/640],
  ![-459/640, 17/64, 2071/320, 17/64, -351/640, 17/64, 19/320, -459/640, 17/64, -351/640],
  ![-459/640, 17/64, 17/64, 2071/320, -351/640, 19/320, 17/64, -351/640, 17/64, -459/640],
  ![5859/1280, -459/640, -351/640, -351/640, 9963/1280, -459/640, -459/640, 5859/1280, -351/640, 5859/1280],
  ![-351/640, 17/64, 17/64, 19/320, -459/640, 2071/320, 17/64, -459/640, 17/64, -351/640],
  ![-351/640, 17/64, 19/320, 17/64, -459/640, 17/64, 2071/320, -351/640, 17/64, -459/640],
  ![5859/1280, -351/640, -459/640, -351/640, 5859/1280, -459/640, -351/640, 9963/1280, -459/640, 5859/1280],
  ![-351/640, 19/320, 17/64, 17/64, -351/640, 17/64, 17/64, -459/640, 2071/320, -459/640],
  ![5859/1280, -351/640, -351/640, -459/640, 5859/1280, -351/640, -459/640, 5859/1280, -459/640, 9963/1280]
]

theorem covariance_mul_inverse : covariance * inverse = 1 := by
  native_decide

theorem covariance_nonsingular : covariance.det ≠ 0 := by
  exact Matrix.det_ne_zero_of_right_inverse covariance_mul_inverse

theorem inverse_mul_covariance : inverse * covariance = 1 := by
  exact (mul_eq_one_comm.mp covariance_mul_inverse)

/-- The finite fluctuation covariance has no null direction.  This is the
    injectivity statement used by the rank-ten coframe certificate; it is a
    finite matrix result and does not assert a continuum metric theorem. -/
theorem covariance_mulVec_eq_zero_iff (x : Fin 10 -> Rat) :
    Iff (Matrix.mulVec covariance x = 0) (x = 0) := by
  constructor
  · intro hx
    have h := congrArg (fun M : Matrix (Fin 10) (Fin 10) Rat => Matrix.mulVec M x)
      inverse_mul_covariance
    rw [← Matrix.mulVec_mulVec, hx, Matrix.mulVec_zero, Matrix.one_mulVec] at h
    exact h.symm
  · intro hx
    simp [hx]

end TorusModel.MetricFluctuationRank

