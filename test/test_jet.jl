using JET
using NetLogo
using Test

@testset "JET static analysis" begin
    JET.test_package(NetLogo; target_modules = (NetLogo,), toplevel_logger = nothing)
end
