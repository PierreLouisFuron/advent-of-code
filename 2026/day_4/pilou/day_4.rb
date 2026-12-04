# frozen_string_literal: true

test_parameter = ARGV.first
is_test_mode_enabled = ['-t', '--test'].include?(test_parameter)
filepath = "./2026/puzzle_inputs/day_4/full_input_day_4#{'_test' if is_test_mode_enabled}.txt"
barcodes = File.readlines(filepath, chomp: true)

def match?(wrong_barcode, barcode)
  for i in (0...wrong_barcode.length)
    if wrong_barcode[i] != '?'
      return false if wrong_barcode[i] != barcode[i % barcode.length]
    end
  end
  return true
end

def extend_barcode(barcode, divider)
  until barcode.length % divider == 0 do
    barcode += '?'
  end
  barcode
end

def find_template(barcode, chunk_size)
  template = '?' * chunk_size
  extended_barcode = extend_barcode(barcode, chunk_size)
  extended_barcode.scan(/.{#{chunk_size}}/).each do |chunk|
    chunk.chars.each_with_index do |e, i|
      if e != '?'
        return false if template[i] != e && template[i] != '?'
        template[i] = e
      end
    end
  end
  template
end

def possible_combinations(base_instructions)
  base_instructions.permutation.map(&:join)
end

def guess_complete(fragmented_barcode)
  base_instructions = fragmented_barcode.chars.uniq
  base_instructions.delete('?')

  template = 'XXX'
  for i in ([1,base_instructions.length].max..fragmented_barcode.length)
    template = find_template(fragmented_barcode, i)
    break if template
  end

  # replacing all remaining ? by r
  template.gsub('?','r')
end

longest_barcode = ''
total_cost = 0

barcodes.each do |incomplete_barcode|
  longest_barcode += incomplete_barcode
  barcode = guess_complete(incomplete_barcode)
  total_cost += barcode.length
end

p total_cost
p guess_complete(longest_barcode).length