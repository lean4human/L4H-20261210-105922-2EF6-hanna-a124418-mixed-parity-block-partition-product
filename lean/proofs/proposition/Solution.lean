-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Recurrence.Partitions.MixedParityBlockPartitionProduct

open D5.S1.Recurrence.Partitions.MixedParityBlockPartitionProduct

theorem wishpool_solution : wishpool_target_prop := by
  intro n k hk
  change Tfin n k =
    Nat.factorial k * A049020 (n / 2) k * A049020 ((n + 1) / 2) k
  exact (T_eq_Tfin n k).symm.trans (hanna_a124418 n k hk)
