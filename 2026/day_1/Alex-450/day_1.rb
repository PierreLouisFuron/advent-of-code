# frozen_string_literal: true

test_parameter = ARGV.first
is_test_mode_enabled = ['-t', '--test'].include?(test_parameter)
filepath = "./2026/puzzle_inputs/day_1/full_input_day_1#{'_test' if is_test_mode_enabled}.txt"
puzzle_input = File.readlines(filepath, chomp: true)

# part 1 

numbers = []

puzzle_input.each do |line|
  numbers << line
end

unique_numbers = numbers.uniq

numbers_array = []

unique_numbers.each do |n|
  numbers_array << [n, 0]
end

number_counts = numbers_array.to_h

puzzle_input.each do |line|
  number_counts[line] += 1
end

sorted_numbers = number_counts.sort_by { |number, count| count }

part_1_answer = sorted_numbers.map { |n| n[0].to_i }.last(3).reduce(:*)

p part_1_answer

# part 2

part_2_answer = sorted_numbers.map { |n| n[0].to_i }.first(3).reduce(:*)

p part_2_answer


