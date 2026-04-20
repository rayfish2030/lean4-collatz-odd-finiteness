import Lake
open Lake DSL

package «Proof3k2» where
  leanOptions := #[⟨`pp.unicode.fun, true⟩, ⟨`maxHeartbeats, 800000⟩]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "v4.29.0"

lean_lib «Proof3k2» where
  globs := #[.submodules `Proof3k2]
