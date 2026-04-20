# A Lean 4 Formalization of the Finiteness of Odd Trajectories in (3k+1)/2 Iteration

**Author:** Xinping X. Wang
**Affiliation:** Independent Researcher
**ORCID:** [0009-0009-0731-5922](https://orcid.org/0009-0009-0731-5922)

---

## Abstract

This repository contains a machine-checked proof, written in
[Lean 4](https://leanprover.github.io/lean4/doc/setup.html) with
[Mathlib](https://github.com/leanprover-community/mathlib4), establishing
the following result:

> **Theorem** (`odd_seq_eventually_even`).
> For any odd natural number *k*, the sequence defined by iterating the map
> *k* ↦ (*3k* + 1) / 2 cannot produce odd numbers indefinitely.
> That is, there always exists some iterate that is even.

The proof proceeds by contradiction using the **2-adic valuation**
(`padicValNat 2`). Under the assumption that every iterate remains odd,
each iterate must satisfy *k* ≡ 3 (mod 4), which forces the 2-adic
valuation of (*k* + 1) to strictly decrease at every step. Since a
strictly decreasing sequence of natural numbers cannot be infinite, we
obtain a contradiction.

## File Structure

```
.
├── lakefile.lean           # Lake build configuration (Mathlib from git)
├── lean-toolchain          # Lean version: v4.29.0
├── LICENSE                 # Apache 2.0
├── README.md               # This file
└── Proof3k2/
    └── OddSeq.lean         # Complete formal proof
```

### Key Definitions and Lemmas (`Proof3k2/OddSeq.lean`)

| Name | Description |
|------|-------------|
| `collatzStep` | The map *k* ↦ (*3k* + 1) / 2 |
| `collatzStep_even_of_mod4_eq_1` | If *k* ≡ 1 (mod 4), the image is even |
| `collatzStep_odd_of_mod4_eq_3` | If *k* ≡ 3 (mod 4), the image is odd |
| `collatzStep_padic_val_decrease` | 2-adic valuation drops by 1 when *k* ≡ 3 (mod 4) |
| **`odd_seq_eventually_even`** | **Main theorem**: odd iterates are always finite |

## Build & Verify

### Prerequisites

- [Lean 4](https://leanprover.github.io/lean4/doc/setup.html) (installed via `elan`)
- Git

### Steps

```bash
# 1. Clone this repository
git clone https://github.com/rayfish2030/lean4-collatz-odd-finiteness.git
cd lean4-collatz-odd-finiteness

# 2. Download pre-built Mathlib cache (avoids hours of compilation)
lake exe cache get

# 3. Build and verify the proof
lake build
```

If `lake build` completes with **no errors**, the proof is verified.

> **Note:** Step 2 (`lake exe cache get`) downloads ~5 GB of pre-compiled
> Mathlib artifacts. Without it, building Mathlib from source may take
> 3–6 hours depending on your machine.

## License

This project is licensed under the Apache License 2.0 — see [LICENSE](LICENSE) for details.

## Citation

If you reference this work, please cite:

```bibtex
@misc{wang2026collatz_odd_finiteness,
  author       = {Wang, Xinping X.},
  title        = {A {Lean} 4 Formalization of the Finiteness of Odd
                  Trajectories in $(3k+1)/2$ Iteration},
  year         = {2026},
  url          = {https://github.com/rayfish2030/lean4-collatz-odd-finiteness},
  note         = {Machine-checked proof in Lean 4 with Mathlib}
}
```
