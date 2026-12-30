import Lake
open Lake DSL

package teorema_208_phase7_signed where
  leanOptions := #[]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib Teorema208Phase7Signed where
  roots := #[`Teorema208Phase7Signed]

lean_lib Teorema208Phase7SignedVerificado where
  roots := #[`Teorema208Phase7SignedVerificado]
