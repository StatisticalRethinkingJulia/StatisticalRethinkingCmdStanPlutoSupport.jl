# StatisticalRethinkingPlutoSupport.jl

Support functions and datasets for the StatisticalRethinkingPluto notebooks,
which work through *Statistical Rethinking* (2nd edition) using Stan (through
CmdstanJ) and Pluto. It replaces SR2StanPlutoSupport, which served the
SR2StanPluto notebooks with Stan.jl v10.

The functions come from
[StatisticalRethinking.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinking.jl) and
[RegressionAndOtherStories.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStories.jl).
Collecting only what the notebooks use in one package keeps their dependency tree small.

## Contents

Always available after `using StatisticalRethinkingPlutoSupport`:

* Data: `sr_datadir` and the datasets the notebooks read
  (`Howell1.csv`, `WaffleDivorce.csv`, `cars.csv`, `cherry_blossoms.csv`, `milk.csv`, `rugged.csv`).
* Summaries and intervals: `model_summary`, `hpdi`, `PI`, `estimparam`, `meanlowerupper`.
* Posterior helpers: `link`, `lin`, `simulate`, `logprob`, `lppd`, `scale!` / `scale_df_cols!`.
* Chapter 6 and 7 helpers: `sim_happiness`, `create_observation_matrix`, `sim_train_test`.
* `default_figure_resolution`.
* Shared notebook code on top of CmdstanJ:

  | Function | Does | Replaces (v10) |
  |---|---|---|
  | `posterior_df(fit)` | draws as a DataFrame, one column per variable element, no `chain`/`draw`/`__` columns | `read_samples(m, :dataframe)` |
  | `posterior_df(q)` | the draws of a `quap` result | `sample(qm)` |
  | `fit_summary(fit, [:a, :b])` | `stansummary` rows for those variables (`:b` selects `b[1]`, `b[2]`, …) | `describe(m, [:a, :b])` |
  | `distr(q)` | `Normal` (one parameter) or `MvNormal` from a `quap` result | `qm.distr` |
  | `notebook_layout(; left, right)` | the page-width `<style>` cell | the `html"<style>…"` cell |

* Re-exported: CmdstanJ, CSV, DataFrames, Distributions, StatsBase, Statistics, Random, LinearAlgebra,
  NamedArrays, KernelDensity, LaTeXStrings and Graphs.

Through package extensions, once the other packages are loaded:

| Load | Adds |
|---|---|
| Makie (or CairoMakie) | `trankplot`, `plot_chains`, `pairplot`, `plot_model_coef` |
| Makie, with CmdstanJ results | `plot_model_coef([fit1, fit2], [:a, :b])` for a vector of `StanResult`s |
| CausalInference | `create_pcalg_gauss_dag`, `create_pcalg_cmi_dag`, `create_fci_dag`, `create_ges_dag`, `all_paths`, `skeleton_graph`, `to_gv`, and `dsep` / `backdoor_criterion` / `is_collider` / `list_backdoor_adjustment` methods for the DAG types |
| GraphViz and CairoMakie | `gvplot`, `create_png_image` |

## Usage

```julia
using CairoMakie
using StatisticalRethinkingPlutoSupport     # also loads CmdstanJ

df = CSV.read(sr_datadir("Howell1.csv"), DataFrame)
```
