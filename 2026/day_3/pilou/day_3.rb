# frozen_string_literal: true

test_parameter = ARGV.first
is_test_mode_enabled = ['-t', '--test'].include?(test_parameter)
if is_test_mode_enabled
  filepaths = [
    "./2026/puzzle_inputs/day_3/full_input_day_3_test_1.txt",
    "./2026/puzzle_inputs/day_3/full_input_day_3_test_2.txt",
    "./2026/puzzle_inputs/day_3/full_input_day_3_test_3.txt",
    "./2026/puzzle_inputs/day_3/full_input_day_3_test_4.txt",
    "./2026/puzzle_inputs/day_3/full_input_day_3_test_5.txt",
    "./2026/puzzle_inputs/day_3/full_input_day_3_test_6.txt"
  ]
else
  filepaths = ["./2026/puzzle_inputs/day_3/full_input_day_3.txt"]
end

def find_trees(map) 
  trees = []
  map.each_with_index do |line, y|
    line.each_with_index do |parcel, x|
      trees.append([x, y]) if parcel == '#'
    end
  end
  return trees
end

def count_squares_from_trees(trees, map)
  total_squares = 0
  trees.each_with_index do |main_tree, index|
    tmp_trees = trees[index+1..]
    tmp_trees.each do |second_tree|
      x1,y1 = main_tree
      x2,y2 = second_tree
      x3,y3 = [x1-(y2-y1), y1+(x2-x1)]
      x4,y4 = [x2-(y2-y1), y2+(x2-x1)]
      next unless (0...map[0].length).include?(x3) && (0...map.length).include?(y3) && (0...map[0].length).include?(x4) && (0...map.length).include?(y4)
      total_squares += 1 if tmp_trees.include?([x3,y3]) && tmp_trees.include?([x4,y4])
      # total_squares += 1 if map[y3][x3] == '#' && map[y4][x4] == '#' # that is faster but also count squares twice
    end
  end
  return total_squares
end

def count_squares_from_map(map)
  total_squares = 0
  map.each_with_index do |line, y|
    line.each_with_index do |parcel, x|
      if parcel == '#'
        for x2 in (x+1)...line.length
          if map[y][x2] == '#'
            distance = x2 - x
            if (y + distance) < map.length && map[y + distance][x] == '#' && map[y + distance][x2] == '#'
              total_squares += 1
            end
          end 
        end
      end
    end
  end
  return total_squares
end

filepaths.each do |filepath|
  puts filepath
  map = []
  trees = []
  puzzle_input = File.readlines(filepath, chomp: true)

  puzzle_input.each do |line|
    map.append(line.chars)
  end
  trees = find_trees(map)
  p count_squares_from_map(map)
  p count_squares_from_trees(trees, map)
end