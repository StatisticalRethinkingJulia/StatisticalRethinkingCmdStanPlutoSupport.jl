using StatisticalRethinkingCmdStanPlutoSupport
using Test

@testset "StatisticalRethinkingCmdStanPlutoSupport" begin
    include(joinpath(@__DIR__, "test_cmdstan.jl"))

    @testset "cmdstan_info" begin
        info = cmdstan_info()
        @test info.statisticalrethinking >= v"6"
        @test info.cmdstan_jl >= v"7"
        @test info.support isa VersionNumber
        if haskey(ENV, "CMDSTAN")
            @test info.cmdstan_home == ENV["CMDSTAN"]
            @test info.cmdstan_version isa VersionNumber
        end
        # Without any CmdStan location set
        withenv("CMDSTAN" => nothing, "JULIA_CMDSTAN_HOME" => nothing, "CMDSTAN_HOME" => nothing) do
            if CmdStan._CMDSTAN_HOME[] == ""
                @test cmdstan_info().cmdstan_home === nothing
                @test cmdstan_info().cmdstan_version === nothing
            end
        end
    end
end
