"""
    StatisticalRethinkingCmdStanPlutoSupport

The package the StatisticalRethinkingCmdStanPluto notebooks load (Statistical
Rethinking, 2nd edition, using Stan through CmdStan.jl and Pluto).

It re-exports StatisticalRethinking.jl (the datasets and the functions the
three notebook projects share) and CmdStan.jl. Loading CmdStan.jl activates
StatisticalRethinking.jl's CmdStan extension: `posterior_df`, `fit_summary`,
`distr` and `loglik` for `StanResult` and `QuapResult`, and `plot_model_coef`
for a vector of fits.
"""
module StatisticalRethinkingCmdStanPlutoSupport

using Reexport

@reexport using StatisticalRethinking
@reexport using CmdStan

end # module
