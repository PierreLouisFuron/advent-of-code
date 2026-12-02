# frozen_string_literal: true

test_parameter = ARGV.first
is_test_mode_enabled = ['-t', '--test'].include?(test_parameter)
filepath = "./2026/puzzle_inputs/day_2/full_input_day_2#{'_test' if is_test_mode_enabled}.txt"

PROGRAM = File.readlines(filepath, chomp: true).first.freeze
WAYPOINTS = "roygbv".chars.freeze
WAYPOINTS_OPTIMIZER = "rvbgyo".chars.freeze

### TEST PROGRAMS PART 1: 
# roygbv
# vbgyor
# vvvvvv

### TEST PROGRAMS PART 2: 
# rybryb
# vrvbvg
# groovyyoyo
# roygbvroygbvroygbv

def run(program)
  total_distance = 0
  current_position = 0  

  program.chars.each do |instruction|
    travel_distance = 0
    loop do
      travel_distance +=1
      current_position = (current_position + 1)%6
      break if instruction == WAYPOINTS[current_position]
    end
    total_distance += travel_distance
  end

  return total_distance
end

def count_char(char, string)
  return string.length - string.delete(char).length
end

def optimize(program)
  program_hash = {}
  WAYPOINTS.each do |char|
    count = count_char(char, program)
    program_hash[char] = count
  end
  optimized_program = ""
  WAYPOINTS_OPTIMIZER.each do |instruction|
    optimized_program += instruction * program_hash[instruction]
  end
  return optimized_program
end

p "Original Program : #{run(PROGRAM)}"
p "Optimized Program : #{run(optimize(PROGRAM))}"