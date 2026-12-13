# StatisticalRethinkingCmdStanPlutoSupport.jl

[![CI](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/actions/workflows/CI.yml)

Support functions and datasets for the
[StatisticalRethinkingCmdStanPluto.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPluto.jl) notebooks,
which work through *Statistical Rethinking* (2nd edition) using Stan (through
[CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) v7) and Pluto.

Most functions come from
[StatisticalRethinking.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinking.jl) and
[RegressionAndOtherStories.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStories.jl).
Collecting only what the notebooks use in one package keeps their dependency tree small.

## Installation

```julia
julia> using Pkg
julia> Pkg.add("StatisticalRethinkingCmdStanPlutoSupport")
```

This package needs Julia 1.11 or later. Sampling also needs a CmdStan installation (≥ 2.40); see the CmdStan.jl README.

## Contents

Always available after `using StatisticalRethinkingCmdStanPlutoSupport`:

* Data: `sr_datadir` and the datasets the notebooks read
  (`Boxes.csv`, `Howell1.csv`, `Hurricanes.csv`, `Kline.csv`, `Kline2.csv`,
  `Lynx_Hare.csv`, `Moralizing_gods.csv`, `Panda_nuts.csv`, `Primates301.csv`,
  `Primates301_tree.csv`, `Trolley.csv`, `UCBadmit.csv`, `WaffleDivorce.csv`, `bangladesh.csv`,
  `cars.csv`, `cherry_blossoms.csv`, `chimpanzees.csv`, `islandsDistMatrix.csv`, `kl_dyads.csv`,
  `kl_households.csv`, `milk.csv`, `nettle.csv`, `reedfrogs.csv`, `rugged.csv`, `tulips.csv`).
* Summaries and intervals: `model_summary`, `hpdi`, `PI`, `estimparam`, `meanlowerupper`.
* Posterior helpers: `link`, `lin`, `simulate`, `logprob`, `lppd`, `psisloo`, `pk_qualify`, `waic`, `var2`, `scale!` / `scale_df_cols!`.
* Chapter 6 and 7 helpers: `sim_happiness`, `create_observation_matrix`, `sim_train_test`.
* `logistic` (from StatsFuns) and `default_figure_resolution`.
* `DAG("X -> Y; X <- U -> Y; U [unobserved]")`: a DAG written as for R's `dagitty`, without data. See the CausalInference functions below.
* DAG types returned by the CausalInference extension: `AbstractDAG`, `PCDAG`, `FCIDAG`, `GESDAG`.
* Shared notebook code on top of CmdStan.jl:

  | Function | Does | Replaces (Stan.jl v10) |
  |---|---|---|
  | `posterior_df(fit)` | draws as a DataFrame, one column per variable element, no `chain`/`draw`/`__` columns | `read_samples(m, :dataframe)` |
  | `posterior_df(q)` | the draws of a `quap` result | `sample(qm)` |
  | `fit_summary(fit, [:a, :b])` | `stansummary` rows for those variables (`:b` selects `b[1]`, `b[2]`, …) | `describe(m, [:a, :b])` |
  | `summary_value(ms, :a, :mean)` | one statistic for one parameter from a `fit_summary`/`model_summary` table | `ms[:a, :mean]` |
  | `distr(q)` | `Normal` (one parameter) or `MvNormal` from a `quap` result | `qm.distr` |
  | `notebook_layout(; left, right)` | the page-width `<style>` cell | the `html"<style>…"` cell |

* Re-exported: CmdStan.jl, CSV, DataFrames, Distributions, StatsBase, Statistics, Random, LinearAlgebra,
  NamedArrays, KernelDensity, LaTeXStrings and Graphs.

Through package extensions, once the other packages are loaded:

| Load | Adds |
|---|---|
| Makie (or CairoMakie) | `trankplot`, `plot_chains`, `pairplot`, `plot_model_coef`, `getellipsepoints` |
| Makie, with CmdStan.jl results | `plot_model_coef([fit1, fit2], [:a, :b])` for a vector of `StanResult`s |
| CausalInference | `adjustment_sets`, `implied_independencies`, `equivalent_dags` and `instrumental_variables`, as in R's `dagitty` |
| CausalInference | `create_pcalg_gauss_dag`, `create_pcalg_cmi_dag`, `create_fci_dag`, `create_ges_dag`, `all_paths`, `skeleton_graph`, `to_gv`, and `dsep` / `backdoor_criterion` / `is_collider` / `list_backdoor_adjustment` methods for the DAG types |
| GraphViz and CairoMakie | `gvplot`, `create_png_image` |

## Usage

```julia
using CairoMakie
using StatisticalRethinkingCmdStanPlutoSupport     # also loads CmdStan.jl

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

A DAG, as in chapter 6:

```julia
using CausalInference

dag_6_1 = DAG("dag{ U [unobserved]; X -> Y; X <- U <- A -> C -> Y; U -> B <- C }")
adjustment_sets(dag_6_1, :X, :Y)      # [[:A], [:C]]
```

## Issues, comments and questions

Please file issues, comments and questions
[here](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/issues).
Pull requests are also welcome.
