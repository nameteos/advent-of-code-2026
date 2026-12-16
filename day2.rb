require_relative 'common'

class Day2
    def initialize
        @pattern = 'roygbv'
    end

    def distanceEngine(previous, current)
        if previous == nil
            return @pattern.index(current)
        end

        steps = (@pattern.index(current) - @pattern.index(previous))
        if steps < 0
            steps = steps.abs + @pattern.length
        end

        return steps
    end

    def part1(input)
        steps = 0
        previous = nil
        input.each do |char|
            steps += distanceEngine(previous, char)
            previous = char
        end

        return steps
    end

end

input = FileReader.new('files/day2.txt').asColumnArray

print "Part 1: "
print Day2.new.part1(input[0])
print "\n"
# print "Part 2: "
# print Day2.new.part2(sortedNumbers)
# print "\n"