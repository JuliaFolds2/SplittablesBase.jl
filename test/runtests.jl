module TestSplittablesBase
using Test

@testset "$file" for file in sort([
    file for file in readdir(@__DIR__) if match(r"^test_.*\.jl$", file) !== nothing
])
    include(file)
end

@testset "extension" begin
    include("extension.jl")
end

end  # module
