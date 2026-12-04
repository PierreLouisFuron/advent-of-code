# frozen_string_literal: true
require 'pry'

test_parameter = ARGV.first
is_test_mode_enabled = ['-t', '--test'].include?(test_parameter)
filepath = "./2026/puzzle_inputs/day_2/full_input_day_2#{'_test' if is_test_mode_enabled}.txt"
puzzle_input = File.readlines(filepath, chomp: true).first.split('')

PATTERN = %w[r o y g b v].freeze

def find_distance_travelled(instruction_list:)
  starting_pos = PATTERN[0]
  current_pos = starting_pos
  total_distance = 0

  instruction_list.each do |target_pos|
    current_pos_index = PATTERN.find_index(current_pos)
    target_pos_index = PATTERN.find_index(target_pos)

    if current_pos_index < target_pos_index
      distance_to_travel = target_pos_index - current_pos_index
    else
      distance_to_travel = (current_pos_index - PATTERN.length).abs + target_pos_index
    end

    total_distance += distance_to_travel
    current_pos = target_pos
  end
  total_distance
end


part_1_distance = find_distance_travelled(instruction_list: puzzle_input)

p part_1_distance

# part 2

optimised_instruction_list = 
  puzzle_input.select { |target| target == 'r'  } + 
  puzzle_input.select { |target| target == 'v'  } +
  puzzle_input.select { |target| target == 'b'  } +
  puzzle_input.select { |target| target == 'g'  } +
  puzzle_input.select { |target| target == 'y'  } +
  puzzle_input.select { |target| target == 'o'  }

part_2_distance = find_distance_travelled(instruction_list: optimised_instruction_list)

p part_2_distance
