import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

def subsetPrefix (seed : ℕ) : ℕ → ℕ → ℕ :=
  Nat.rec (motive := fun _ => ℕ → ℕ) (fun _ => 0) (fun n old i =>
    if i = n + 1 then
      if n + 1 ≤ seed then n + 1
      else ((Finset.range n).powerset.filter
        (fun s => (∑ j ∈ s, old (j + 1)) = n + 1)).card
    else old i)

def shentu (n : ℕ) : ℕ := subsetPrefix 3 n n

noncomputable def doubleLog (k : ℕ) : ℝ :=
  Real.log ((shentu (2 * k) : ℝ) / shentu k) / Real.log 2

def wishpool_target_prop : Prop :=
  (List.range 59).map (fun i => shentu (i + 1)) =
    [1,2,3,1,2,5,6,10,11,11,15,17,19,23,23,27,33,36,42,46,49,56,61,66,72,
     78,86,96,106,114,123,132,143,157,170,184,198,211,229,244,259,277,293,
     317,342,362,387,407,431,464,489,521,554,583,621,657,688,728,768] ∧
  (∀ k : ℕ, 8 ≤ k → k ≤ 20000 → k < shentu k) ∧
  (∀ k : ℕ, 1 ≤ k → k ≤ 20000 → (shentu k ≤ 20000 ↔ k ≤ 141)) ∧
  shentu 141 = 19941 ∧ shentu 142 = 20559 ∧
  (∀ k : ℕ, 1 ≤ k → k < 20000 → (shentu (k + 1) < shentu k ↔ k = 3)) ∧
  (∀ k : ℕ, 1 ≤ k → k < 20000 → (shentu (k + 1) = shentu k ↔ k = 9 ∨ k = 14)) ∧
  shentu 9 = 11 ∧ shentu 14 = 23 ∧ shentu 78 = 1972 ∧
  (∀ k : ℕ, 78 ≤ k → k < 20000 → 2 * shentu (k + 1) ^ 8 ≤ 3 * shentu k ^ 8) ∧
  |(shentu 79 : ℝ) / shentu 78 - 1044 / 1000| < 1 / 2000 ∧
  |(shentu 20000 : ℝ) / shentu 19999 - 10006 / 10000| < 1 / 20000 ∧
  |doubleLog 100 - 4296 / 1000| < 1 / 2000 ∧
  |doubleLog 1000 - 7682 / 1000| < 1 / 2000 ∧
  |doubleLog 10000 - 12086 / 1000| < 1 / 2000
