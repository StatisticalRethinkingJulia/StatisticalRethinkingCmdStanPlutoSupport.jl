using StatisticalRethinkingCmdStanPlutoSupport
using Test

@testset "StatisticalRethinkingCmdStanPlutoSupport" begin
    include(joinpath(@__DIR__, "test_cmdstan.jl"))
end
