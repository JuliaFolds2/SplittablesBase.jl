module TestExtension

using Test
import SplittablesBase
import SplittablesTesting

@test Base.get_extension(SplittablesBase, :SplittablesTestingExt) !== nothing

@testset "SplittablesBase.Testing" begin
    SplittablesBase.Testing.test_ordered(Any[1:3])
    SplittablesBase.Testing.test_unordered(Any[Set(1:3)])
end

@testset "SplittablesTesting" begin
    SplittablesTesting.test_ordered(Any[1:3])
    SplittablesTesting.test_unordered(Any[Set(1:3)])
end

# Downstream methods added to the public `test_recursive_halving` must be
# called by the extension. This runs last so it can't affect other tests.
@testset "test_recursive_halving specialization" begin
    called = Ref(0)
    SplittablesBase.Testing.test_recursive_halving(::Tuple{Int,StepRange{Int8,Int8}}) =
        called[] += 1
    SplittablesBase.Testing.test_ordered(Any[Int8(1):Int8(1):Int8(3)])
    SplittablesBase.Testing.test_unordered(Any[Int8(1):Int8(1):Int8(3)])
    @test called[] == 2
end

end  # module
