# frozen_string_literal: true
require 'pry'

test_parameter = ARGV.first
is_test_mode_enabled = ['-t', '--test'].include?(test_parameter)
filepath = "./2026/puzzle_inputs/day_2/full_input_day_2#{'_test' if is_test_mode_enabled}.txt"
puzzle_input = File.readlines(filepath, chomp: true)

pattern = %w[r o y g b v]
starting_pos = pattern[0]
total_distance = 0

puzzle_input.each do |line|
  current_pos = starting_pos
  line.split('').each do |target_pos|
    current_pos_index = pattern.find_index(current_pos)
    target_pos_index = pattern.find_index(target_pos)

    if current_pos_index < target_pos_index
      distance_to_travel = target_pos_index - current_pos_index
    else
      distance_to_travel = (current_pos_index - pattern.length).abs + target_pos_index
    end

    total_distance += distance_to_travel
    current_pos = target_pos
  end
end

p total_distance