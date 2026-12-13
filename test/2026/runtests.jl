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

    @testset "Day 2" begin
        sample1 = "obbvb"  # p1 == 16
        sample2 = "roygbv"  # p1 == 11
        sample3 = "vbgyor"  # p1 == 30
        sample4 = "vvvvvv"  # p1 == 35
        sample5 = "rybryb"  # p2 == 32
        sample6 = "vrvbvg"  # p2 == 33
        sample7 = "groovyyoyo"  # p2 == 55
        sample8 = "roygbvroygbvroygbv"  # p2 == 103

        @test AOC2026.day02(sample1)[1] == 16
        @test AOC2026.day02(sample2)[1] == 11
        @test AOC2026.day02(sample3)[1] == 30
        @test AOC2026.day02(sample4)[1] == 35
        @test AOC2026.day02(sample5)[2] == 32
        @test AOC2026.day02(sample6)[2] == 33
        @test AOC2026.day02(sample7)[2] == 55
        @test AOC2026.day02(sample8)[2] == 103

        @test AOC2026.day02() == [3485, 6013]
    end

    @testset "Day 3" begin
        @test AOC2026.day03() == [270, 821]
    end

    @testset "Day 4" begin
        @test AOC2026.day04("rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r")[2] == 16
        @test AOC2026.day04() == [8078, 1857]
    end

    @testset "Day 5" begin
        sample = """
            [9] [*9] [/2] [1->9] [oct] [bksp]
            """
        @test AOC2026.day05(sample) == [4268, 35332647]
        @test AOC2026.day05() == [29224, 38184659]
    end

    @testset "Day 6" begin
        sample = """
            7-8
            6-9,8
            1-4,6
            5-7,6,2
            9-2,4
            3-1
            8-3
            """
        @test AOC2026.Day06.day06(sample; targets = ([11, 20], [10, 22], [12, 20]), light = 7) == [6, "12,22"]
        @test AOC2026.day06() == [215, "37,52"]
    end
end
