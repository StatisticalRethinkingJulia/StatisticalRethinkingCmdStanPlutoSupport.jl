using StatisticalRethinkingPlutoSupport
using Test

@testset "StatisticalRethinkingPlutoSupport" begin
    include(joinpath(@__DIR__, "test_general.jl"))
    include(joinpath(@__DIR__, "test_rethinking.jl"))
    include(joinpath(@__DIR__, "test_makie.jl"))
    include(joinpath(@__DIR__, "test_PC_and_FCI.jl"))
    include(joinpath(@__DIR__, "test_dag.jl"))
    include(joinpath(@__DIR__, "test_cmdstanj.jl"))
end
