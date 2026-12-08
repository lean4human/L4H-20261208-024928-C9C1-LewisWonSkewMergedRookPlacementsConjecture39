-- trureturing-ref: e06a13acafb2078b0f9de23b9d7aeb845b287ea0
import Target
import D5.S3.Combinatorics.CrosswordGrid.SkewMergedRook
import D5.S3.Combinatorics.CrosswordGrid.SkewMergedRookRegions

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn w
  exact (D5.S3.Combinatorics.CrosswordGrid.SkewMergedRookRegions.skew_iff_avoidance hn w).symm.trans
    (D5.S3.Combinatorics.CrosswordGrid.SkewMergedRook.result n hn w).symm
