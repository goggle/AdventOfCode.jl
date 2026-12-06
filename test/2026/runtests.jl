@testset "AOC2026" begin
    @testset "Day 1" begin
        sample = """
            57
            57
            55
            57
            76
            78
            57
            45
            43
            78
            43
            76
            43
            78
            57
            45
            57
            76
            43
            43
            76
        """
        @test AOC2026.day01(sample) == [186276, 193050]
        @test AOC2026.day01() == [20065374, 226130328]
    end
end
