# StatisticalRethinkingCmdStanPlutoSupport.jl

[![CI](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/actions/workflows/CI.yml)
[![Coverage](https://codecov.io/gh/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl)

The support package of the [StatisticalRethinkingCmdStanPluto.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPluto.jl) notebooks, which work through *Statistical Rethinking* (2nd edition) with Stan, through [CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7, and [Pluto](https://plutojl.org). It re-exports [StatisticalRethinking.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinking.jl) v6, the shared base of the three notebook projects (datasets via `sr_datadir`, summaries, intervals, model comparison, plotting and causal-graph extensions), and CmdStan.jl. It is a thin wrapper: one `using StatisticalRethinkingCmdStanPlutoSupport` gives a notebook both, with compatible versions.

## Usage

To work through the book, you don't install this package yourself: use the [StatisticalRethinkingCmdStanPluto.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPluto.jl) notebooks. Their project depends on this package, so installing the notebook project (`Pkg.instantiate()`) installs it, together with StatisticalRethinking.jl, and each notebook loads it with one `using` line. [Running the notebooks](https://statisticalrethinkingjulia.github.io/StatisticalRethinking.jl/dev/#Running-the-notebooks) shows the steps.

The [StatisticalRethinking.jl documentation](https://statisticalrethinkingjulia.github.io/StatisticalRethinking.jl/dev/) describes the three notebook projects and how the packages fit together.

## Installation (for updates or maintenance)

Add the package yourself only to work on it, or to use its functions outside the notebooks:

```julia
julia> using Pkg
julia> Pkg.add("StatisticalRethinkingCmdStanPlutoSupport")
```

Julia 1.11 or later. Sampling also needs a [CmdStan](https://mc-stan.org/docs/cmdstan-guide/installation.html) installation (≥ 2.40), with the environment variable `CMDSTAN` set to its folder.

## Contents

* Everything StatisticalRethinking.jl exports: `sr_datadir` and the datasets, `model_summary`,
  `hpdi`, `PI`, `link`, `simulate`, `compare_models`, `psisloo`, `waic`, the DAG functions, …
  (see its [Functions](https://statisticalrethinkingjulia.github.io/StatisticalRethinking.jl/dev/functions/) page).
* CmdStan.jl: `StanModel`, `stan`, `Sample`, `quap`, ….
* `cmdstan_info()`: the versions of StatisticalRethinking.jl, CmdStan.jl and this package, and the CmdStan installation in use (path and version), e.g. for a bug report.
* Because CmdStan.jl is loaded, StatisticalRethinking.jl's CmdStan extension is active:

  | Function | Does | Replaces (Stan.jl v10) |
  |---|---|---|
  | `posterior_df(fit)` | draws as a DataFrame, one column per variable element, no `chain`/`draw`/`__` columns | `read_samples(m, :dataframe)` |
  | `posterior_df(q)` | the draws of a `quap` result | `sample(qm)` |
  | `fit_summary(fit, [:a, :b])` | `stansummary` rows for those variables (`:b` selects `b[1]`, `b[2]`, …) | `describe(m, [:a, :b])` |
  | `distr(q)` | `Normal` (one parameter) or `MvNormal` from a `quap` result | `qm.distr` |
  | `loglik(fit)` | the `log_lik` columns, for `compare_models` | |
  | `plot_model_coef([fit1, fit2], [:a, :b])` | coefficient plot for several fits (with Makie) | |

## Example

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

## License

The code in this package is released under the [MIT License](LICENSE.md). The datasets come with StatisticalRethinking.jl and remain under the terms of their original sources.

## Questions and issues

Please open an [issue](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/issues) for problems or questions. Pull requests are welcome.
