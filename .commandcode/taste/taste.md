# Taste

- Expects external identifiers (upstream model/provider IDs, API names) to be verified against the real catalog or docs before being wired in — guessing an ID is treated as a bug and gets corrected with the resulting runtime error. Confidence: 0.55
- Judges a fix as done only when the real running/deployed service behaves correctly; green local tests and builds are not accepted as proof (reports back with the live runtime error instead). Confidence: 0.5
