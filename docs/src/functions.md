```@meta
CurrentModule = StatisticalRethinkingCmdStanPlutoSupport
```

# Functions

The functions this package adds; everything StatisticalRethinking.jl exports is documented on its
[Functions](https://statisticalrethinkingjulia.github.io/StatisticalRethinking.jl/dev/functions/) page.

```@docs
StatisticalRethinkingCmdStanPlutoSupport
```

## Information

```@docs
cmdstan_info
```

## From StatisticalRethinking.jl's CmdStan extension

Loading this package loads CmdStan.jl, which activates these methods of
StatisticalRethinking.jl (see its [Functions](https://statisticalrethinkingjulia.github.io/StatisticalRethinking.jl/dev/functions/) page for the rest):

```@docs
posterior_df(::CmdStan.StanResult)
distr(::CmdStan.QuapResult)
plot_model_coef(::Vector{<:CmdStan.StanResult}, ::Vector{Symbol})
```

`fit_summary(fit, [:a, :b])` returns the `stan_summary` rows of those variables, and
`loglik(fit)` the `log_lik` columns of the draws, for `compare_models`.
