import Teorema208Phase7Signed

namespace Teorema208Phase7SignedVerificado

open MILO.CierreFamilia_5a_17_661.Bloque1

/-- Puente directo al Teorema #208 de MILO (`phase7_signed`). -/
theorem teorema_208_phase7_signed (a : Nat) :
    gp h5_7 a = gp h5_7 (a % 2) ∨ gp h5_7 a = gn (gp h5_7 (a % 2)) :=
  phase7_signed a

/-- Motor 1: órbita completa de 4 elementos de h5_7 = (0, 1) en F_7[i]. -/
theorem motor1_orbita_completa_mod7 :
    gp h5_7 0 = (1, 0) ∧ gp h5_7 1 = (0, 1) ∧ gp h5_7 2 = (6, 0) ∧ gp h5_7 3 = (0, 6) ∧ gp h5_7 4 = (1, 0) := by
  decide

/-- Motor 2: clasificación explícita de signos según a % 4 (positivo en {0,1}, negativo en {2,3}). -/
theorem motor2_signo_explicito_mod4 (a : Nat) :
    (a % 4 < 2 → gp h5_7 a = gp h5_7 (a % 2)) ∧
    (2 ≤ a % 4 → gp h5_7 a = gn (gp h5_7 (a % 2))) := by
  constructor
  · intro hlt
    rw [phase7 a]
    have heq : a % 4 = a % 2 := by omega
    rw [heq]
  · intro hge
    rw [phase7 a]
    have heq : a % 4 = a % 2 + 2 := by omega
    rw [heq, gp_add, period7.1]
    apply Prod.ext <;> simp [gm, gn]

/-- Motor 3: necesidad del signo (en a = 2, gp h5_7 2 = (-1, 0) ≠ (1, 0) = gp h5_7 (2 % 2)). -/
theorem motor3_necesidad_del_signo :
    gp h5_7 2 ≠ gp h5_7 (2 % 2) ∧ gp h5_7 2 = gn (gp h5_7 (2 % 2)) := by
  decide

/-- Teorema Maestro #208. -/
theorem teorema_maestro_208 :
    (∀ a : Nat, gp h5_7 a = gp h5_7 (a % 2) ∨ gp h5_7 a = gn (gp h5_7 (a % 2))) ∧
    (gp h5_7 0 = (1, 0) ∧ gp h5_7 1 = (0, 1) ∧ gp h5_7 2 = (6, 0) ∧ gp h5_7 3 = (0, 6) ∧ gp h5_7 4 = (1, 0)) ∧
    (gp h5_7 2 ≠ gp h5_7 (2 % 2) ∧ gp h5_7 2 = gn (gp h5_7 (2 % 2))) :=
  ⟨teorema_208_phase7_signed, motor1_orbita_completa_mod7, motor3_necesidad_del_signo⟩

#print axioms teorema_208_phase7_signed
#print axioms motor1_orbita_completa_mod7
#print axioms motor2_signo_explicito_mod4
#print axioms motor3_necesidad_del_signo
#print axioms teorema_maestro_208

end Teorema208Phase7SignedVerificado
