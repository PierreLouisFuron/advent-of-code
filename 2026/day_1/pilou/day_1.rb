# frozen_string_literal: true

test_parameter = ARGV.first
is_test_mode_enabled = ['-t', '--test'].include?(test_parameter)
filepath = "./2026/puzzle_inputs/day_1/full_input_day_1#{'_test' if is_test_mode_enabled}.txt"
puzzle_input = File.readlines(filepath, chomp: true)

ids = {}

puzzle_input.each do |line|
  # ids[line] = ids.key?(line) ? ids[line] + 1 : 1
  ids[line] = ids.fetch(line, 0) + 1 # works the same way as the line above
end
ids = ids.sort_by {|_, value| value}

p ids[0][0].to_i * ids[1][0].to_i * ids[2][0].to_i

ids = ids.reverse

p ids[0][0].to_i * ids[1][0].to_i * ids[2][0].to_i

