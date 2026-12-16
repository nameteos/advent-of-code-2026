require_relative 'common'

class Day1
    def sortNumbers(input)
        numbersCounts = {}

        input.each do |line|
            if !numbersCounts.include?(line.to_i)
                numbersCounts[line.to_i] = 1
            else 
                numbersCounts[line.to_i] += 1
            end
        end

        return numbersCounts.sort_by { |key, value| value }    
    end

    def part1(sortedNumbers)
        answer = 1
        sortedNumbers.last(3).each do |number, count|
            answer *= number
        end

        return answer
    end

    def part2(sortedNumbers)
        answer = 1
        sortedNumbers.first(3).each do |number, count|
            answer *= number
        end

        return answer
    end
end

input = FileReader.new('files/day1.txt').asArray
sortedNumbers = Day1.new.sortNumbers(input)

print "Part 1: "
print Day1.new.part1(sortedNumbers)
print "\n"
print "Part 2: "
print Day1.new.part2(sortedNumbers)
print "\n"