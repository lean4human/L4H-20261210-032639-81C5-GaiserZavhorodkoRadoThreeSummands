-- trureturing-ref: d3d64fcabef9ec7557ee5adaadd879db909158e6
import Target
import D5.S3.Combinatorics.ArithmeticRamsey.GaiserZavhorodkoThree

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk
  simpa only [GaiserZavhorodkoArityThree.Forces, GaiserZavhorodko.ForcesThree,
    GaiserZavhorodkoArityThree.HasRed, GaiserZavhorodko.HasRed,
    GaiserZavhorodkoArityThree.HasBlue, GaiserZavhorodko.HasBlueThree,
    GaiserZavhorodkoArityThree.InColour, GaiserZavhorodko.InColour]
    using GaiserZavhorodko.exactEndpointThree hk
