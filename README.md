# StatisticalRethinkingCmdStanPlutoSupport.jl

[![CI](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/actions/workflows/CI.yml)
[![Coverage](https://codecov.io/gh/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl)

The package the
[StatisticalRethinkingCmdStanPluto.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPluto.jl) notebooks
load. They work through *Statistical Rethinking* (2nd edition) using Stan (through
[CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7) and Pluto.

Since v0.3 this is a thin wrapper: it re-exports
[StatisticalRethinking.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinking.jl) v6,
which holds the datasets and the functions the three notebook projects share, and CmdStan.jl.
One `using StatisticalRethinkingCmdStanPlutoSupport` gives a notebook both, with compatible versions.

## Installation

```julia
julia> using Pkg
julia> Pkg.add("StatisticalRethinkingCmdStanPlutoSupport")
```

This package needs Julia 1.11 or later. Sampling also needs a CmdStan installation (≥ 2.40); see the CmdStan.jl README.

## Contents

* Everything StatisticalRethinking.jl exports: `sr_datadir` and the datasets, `model_summary`,
  `hpdi`, `PI`, `link`, `simulate`, `compare_models`, `psisloo`, `waic`, the DAG functions, …
  (see its README).
* CmdStan.jl: `StanModel`, `stan`, `Sample`, `quap`, ….
* Because CmdStan.jl is loaded, StatisticalRethinking.jl's CmdStan extension is active:

  | Function | Does | Replaces (Stan.jl v10) |
  |---|---|---|
  | `posterior_df(fit)` | draws as a DataFrame, one column per variable element, no `chain`/`draw`/`__` columns | `read_samples(m, :dataframe)` |
  | `posterior_df(q)` | the draws of a `quap` result | `sample(qm)` |
  | `fit_summary(fit, [:a, :b])` | `stansummary` rows for those variables (`:b` selects `b[1]`, `b[2]`, …) | `describe(m, [:a, :b])` |
  | `distr(q)` | `Normal` (one parameter) or `MvNormal` from a `quap` result | `qm.distr` |
  | `loglik(fit)` | the `log_lik` columns, for `compare_models` | |
  | `plot_model_coef([fit1, fit2], [:a, :b])` | coefficient plot for several fits (with Makie) | |

The plotting and causal-graph functions become available once Makie (or CairoMakie),
CausalInference with MetaGraphs, or GraphViz is loaded, as described in the
StatisticalRethinking.jl README.

## Usage

```julia
using CairoMakie
using StatisticalRethinkingCmdStanPlutoSupport     # StatisticalRethinking.jl and CmdStan.jl

howell = CSV.read(sr_datadir("Howell1.csv"), DataFrame)
adults = howell[howell.age .>= 18, :]

m4_1 = StanModel("m4_1", "
data { int N; vector[N] height; }
parameters { real mu; real<lower=0, upper=50> sigma; }
model {
    mu ~ normal(178, 20);
    height ~ normal(mu, sigma);
}")

fit = stan(m4_1, Sample(); data = (N = nrow(adults), height = adults.height))
fit_summary(fit, [:mu, :sigma])

post = posterior_df(fit)
hpdi(post.mu)
trankplot(post, "mu")
```

## Issues, comments and questions

Please file issues, comments and questions
[here](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/issues).
Pull requests are also welcome.
