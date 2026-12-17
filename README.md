# StatisticalRethinkingCmdStanPlutoSupport.jl

[![CI](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/actions/workflows/CI.yml)
[![Docs](https://img.shields.io/badge/docs-dev-blue.svg)](https://statisticalrethinkingjulia.github.io/StatisticalRethinkingCmdStanPlutoSupport.jl/dev/)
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

## Documentation

The [documentation](https://statisticalrethinkingjulia.github.io/StatisticalRethinkingCmdStanPlutoSupport.jl/dev/) has:

* [Contents](https://statisticalrethinkingjulia.github.io/StatisticalRethinkingCmdStanPlutoSupport.jl/dev/contents/): what the package gives a notebook: StatisticalRethinking.jl, CmdStan.jl and the CmdStan extension's methods;
* [Example](https://statisticalrethinkingjulia.github.io/StatisticalRethinkingCmdStanPlutoSupport.jl/dev/example/): the first model of chapter 4 with CmdStan.jl;
* [Functions](https://statisticalrethinkingjulia.github.io/StatisticalRethinkingCmdStanPlutoSupport.jl/dev/functions/): `cmdstan_info` and the CmdStan extension's functions.

## License

The code in this package is released under the [MIT License](LICENSE.md). The datasets come with StatisticalRethinking.jl and remain under the terms of their original sources.

## Questions and issues

Please open an [issue](https://github.com/StatisticalRethinkingJulia/StatisticalRethinkingCmdStanPlutoSupport.jl/issues) for problems or questions. Pull requests are welcome.
