# Example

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
