@testset "Re-exports" begin
    # StatisticalRethinking.jl, with its CmdStan extension active
    @test isdefined(@__MODULE__, :model_summary) && isdefined(@__MODULE__, :StanModel)
    @test Base.get_extension(StatisticalRethinking, :CmdStanExt) !== nothing
    @test sr_datadir() == StatisticalRethinking.sr_datadir()
    @test isfile(sr_datadir("Howell1.csv"))
    @test notebook_layout() isa HTML
end

@testset "CmdStan.jl results" begin
    if haskey(ENV, "CMDSTAN")
        m = StanModel("srsupport", "
        data { int N; vector[N] y; }
        parameters { real mu; real<lower=0> sigma; }
        model { mu ~ normal(0, 5); sigma ~ exponential(1); y ~ normal(mu, sigma); }")
        Random.seed!(1)
        data = (N = 50, y = randn(50) .+ 3)
        fit = stan(m, Sample(); data, seed = 1)
        post = posterior_df(fit)
        @test names(post) == ["mu", "sigma"]
        @test mean(post.mu) ≈ 3 atol = 0.5
        @test fit_summary(fit, [:mu]).name == ["mu"]
        q = quap(m; data, init = (mu = 3.0, sigma = 1.0), seed = 1)
        @test distr(q) isa MvNormal
    else
        @info "CMDSTAN not set: skipping the CmdStan.jl tests"
    end
end
