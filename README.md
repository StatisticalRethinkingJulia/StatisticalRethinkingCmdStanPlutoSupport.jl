# StatisticalRethinkingPlutoSupport.jl

Support functions and datasets for the StatisticalRethinkingPluto notebooks,
which work through *Statistical Rethinking* (2nd edition) using Stan (through
CmdStan.jl) and Pluto.

The functions come from
[StatisticalRethinking.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinking.jl) and
[RegressionAndOtherStories.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStories.jl).
Collecting only what the notebooks use in one package keeps their dependency tree small.

## Installation

StatisticalRethinkingPlutoSupport and CmdStan.jl 7 are not registered yet.
`Project.toml` finds CmdStan.jl through `[sources]` at `../CmdStan`, so clone
both packages side by side, e.g. in `~/.julia/dev`:

```
$ cd ~/.julia/dev
$ git clone https://github.com/StanJulia/CmdStan.jl.git CmdStan
$ git clone https://github.com/StatisticalRethinkingPluto/StatisticalRethinkingPlutoSupport.git
```

and add them to your environment:

```julia
julia> using Pkg
julia> Pkg.develop(path = expanduser("~/.julia/dev/CmdStan"))
julia> Pkg.develop(path = expanduser("~/.julia/dev/StatisticalRethinkingPlutoSupport"))
```

Sampling needs a CmdStan installation (≥ 2.40); see the CmdStan.jl README.

## Contents

Always available after `using StatisticalRethinkingPlutoSupport`:

* Data: `sr_datadir` and the datasets the notebooks read
  (`Boxes.csv`, `Howell1.csv`, `Hurricanes.csv`, `Kline.csv`, `Kline2.csv`,
  `Lynx_Hare.csv`, `Moralizing_gods.csv`, `Panda_nuts.csv`, `Primates301.csv`,
  `Primates301_tree.csv`, `Trolley.csv`, `UCBadmit.csv`, `WaffleDivorce.csv`, `bangladesh.csv`,
  `cars.csv`, `cherry_blossoms.csv`, `chimpanzees.csv`, `islandsDistMatrix.csv`, `kl_dyads.csv`,
  `kl_households.csv`, `milk.csv`, `nettle.csv`, `reedfrogs.csv`, `rugged.csv`, `tulips.csv`).
* Summaries and intervals: `model_summary`, `hpdi`, `PI`, `estimparam`, `meanlowerupper`.
* Posterior helpers: `link`, `lin`, `simulate`, `logprob`, `lppd`, `psisloo`, `pk_qualify`, `waic`, `scale!` / `scale_df_cols!`.
* Chapter 6 and 7 helpers: `sim_happiness`, `create_observation_matrix`, `sim_train_test`.
* `logistic` (from StatsFuns) and `default_figure_resolution`.
* `DAG("X -> Y; X <- U -> Y; U [unobserved]")`: a DAG written as for R's `dagitty`, without data.
* DAG types returned by the CausalInference extension: `AbstractDAG`, `PCDAG`, `FCIDAG`, `GESDAG`.
* Shared notebook code on top of CmdStan.jl:

  | Function | Does | Replaces (v10) |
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
using StatisticalRethinkingPlutoSupport     # also loads CmdStan.jl

df = CSV.read(sr_datadir("Howell1.csv"), DataFrame)
```
