# frozen_string_literal: true

def main(input)
  rotation = 50
  count = 0

  input.each do |instruction|
    direction = instruction[0]
    amount = instruction[1..].to_i
    step = direction == 'L' ? -1 : 1

    amount.times do
      rotation = (rotation + step) % 100
      count += 1 if rotation.zero?
    end

    puts "#{instruction}, #{rotation}"
  end

  puts "Count: #{count}"
end

use_input = %w[
  L68
  L30
  R48
  L5
  R60
  L55
  L1
  L99
  R14
  L82
]

use_input = File.readlines('02-input.txt', chomp: true) if ARGV.include?('--final-input')
main(use_input)
