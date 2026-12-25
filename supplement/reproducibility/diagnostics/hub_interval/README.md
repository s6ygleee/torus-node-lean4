# Certified one-hub failure bound

The script bounds the expected number of bad unordered pairs in the specified
four-dimensional Poisson hub event by outward interval arithmetic. The stored
binary64 upper endpoint is 0.018431004276852795. The probability of a bad hub
is at most this expectation.

Reproduce with CPython 3.12.10, NumPy 2.5.4 and python-flint 0.9.0 (Arb at
192-bit precision):

    python verify_hub_interval.py --radial 60 --angle 90 --slices 240 --output hub_failure_bound.json

The saved result records the grid, arithmetic environment and the script
checksum. This one-hub calculation does not certify the corridor/tube failure
probability, disjoint support of adaptive bond events, inclusion in the Rips
event or supercriticality of the full source graph.