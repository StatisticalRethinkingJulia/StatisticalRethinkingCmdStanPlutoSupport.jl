@testset "sim_happiness" begin
    d = sim_happiness(; seed=1, n_years=4, n_births=10)
    @test size(d) == (40, 3)
    @test names(d) == ["age", "happiness", "married"]
    @test sort(unique(d.age)) == 1:4
    @test all(d.married .== 0)    # nobody reaches the age of marriage in 4 years
    d = sim_happiness(; seed=1977, n_years=1000)
    @test size(d) == (1300, 3)
    @test any(d.married .== 1)
end

@testset "create_observation_matrix" begin
    @test create_observation_matrix([1.0, 2.0], 3) == [1.0 1.0 1.0; 2.0 4.0 8.0]
    @test create_observation_matrix([1.0, 2.0], 1) == reshape([1.0, 2.0], 2, 1)
end

@testset "sim_train_test" begin
    Random.seed!(1)
    y, x_train, x_test = sim_train_test(; N=20, K=3, rho=[0.15, -0.4])
    @test length(y) == 20
    @test size(x_train) == (20, 3)
    @test size(x_test) == (20, 3)
end

@testset "lppd" begin
    df = DataFrame(:mu => [0.0, 1.0])
    @test lppd(df, (r, x) -> Normal(r.mu + x, 1.0), 0:3, 3:-1:0) ≈
        [-3.5331959794720684, -1.1380087295845114, -1.9106724357818656, -6.082335295491998]
end

@testset "sample rows of a DataFrame" begin
    df = DataFrame(a = 1:10, b = 11:20)
    s = sample(df, 25)
    @test s isa DataFrame
    @test nrow(s) == 25
    @test all(s.b .== s.a .+ 10)          # rows stay intact
    s = sample(Random.Xoshiro(1), df, 10; replace=false, ordered=true)
    @test s.a == 1:10
    @test sample(Random.Xoshiro(2), df, 5) == sample(Random.Xoshiro(2), df, 5)
end

@testset "logistic and summary_value" begin
    @test logistic(0.0) == 0.5
    ms = DataFrame(parameters = ["a", "b"], mean = [1.0, 2.0], std = [0.1, 0.2])
    @test summary_value(ms, :b, :mean) == 2.0
    @test summary_value(ms, "a", "std") == 0.1
    fs = DataFrame(name = ["a", "b[1]"], Mean = [1.0, 3.0])
    @test summary_value(fs, "b[1]", :Mean) == 3.0
    @test_throws ArgumentError summary_value(ms, :c, :mean)
end
