# Contents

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
