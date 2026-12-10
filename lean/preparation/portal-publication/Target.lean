import Mathlib.Order.Partition.Finpartition
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Perm
import Mathlib.Algebra.Ring.Parity

open Finset

/-- Set partitions of a labelled set with r elements. -/
abbrev HannaA124418.SetPartition (r : ℕ) := Finpartition (univ : Finset (Fin r))

/-- Stirling numbers of the second kind count partitions with exactly i blocks. -/
def HannaA124418.stirling2 (r i : ℕ) : ℕ :=
  Fintype.card {P : HannaA124418.SetPartition r // P.parts.card = i}

/-- The Stirling-binomial sum from OEIS A049020. -/
def HannaA124418.A049020 (r k : ℕ) : ℕ :=
  ∑ i ∈ range (r + 1), HannaA124418.stirling2 r i * i.choose k

/-- An index x in Fin n represents the integer x.val + 1. -/
def HannaA124418.IsMixedBlockFin {n : ℕ} (b : Finset (Fin n)) : Prop :=
  (∃ x ∈ b, Odd (x.val + 1)) ∧ (∃ x ∈ b, Even (x.val + 1))

/-- Count set partitions with exactly k blocks containing both parities. -/
noncomputable def HannaA124418.Tfin (n k : ℕ) : ℕ := by
  classical
  exact Fintype.card {P : Finpartition (univ : Finset (Fin n)) //
    (P.parts.filter HannaA124418.IsMixedBlockFin).card = k}

def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, k ≤ n / 2 →
    HannaA124418.Tfin n k = Nat.factorial k * HannaA124418.A049020 (n / 2) k *
      HannaA124418.A049020 ((n + 1) / 2) k
