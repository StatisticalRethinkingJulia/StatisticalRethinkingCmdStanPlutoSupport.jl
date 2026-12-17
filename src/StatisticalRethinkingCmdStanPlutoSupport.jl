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

"""
    cmdstan_info()

The versions of StatisticalRethinking.jl, CmdStan.jl and this package, and the
CmdStan installation CmdStan.jl uses, as a NamedTuple; e.g. for a bug report.

`cmdstan_home` and `cmdstan_version` are `nothing` when no CmdStan installation
is set (see `cmdstan_home()` of CmdStan.jl).

```julia
julia> cmdstan_info()
(statisticalrethinking = v"6.0.0", cmdstan_jl = v"7.0.2", support = v"0.3.0",
 cmdstan_home = "/Users/me/cmdstan-2.40.0", cmdstan_version = v"2.40.0")
```
"""
function cmdstan_info()
    home = try cmdstan_home() catch; nothing end
    (statisticalrethinking = pkgversion(StatisticalRethinking),
     cmdstan_jl = pkgversion(CmdStan),
     support = pkgversion(@__MODULE__),
     cmdstan_home = home,
     cmdstan_version = isnothing(home) ? nothing : cmdstan_version(home))
end

export cmdstan_info

end # module
