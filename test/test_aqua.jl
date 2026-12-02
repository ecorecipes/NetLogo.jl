using Aqua
using NetLogo
using Test

@testset "Aqua.jl" begin
    Aqua.test_all(NetLogo)
end
