# frozen_string_literal: true

def main(input)
  rotation = 50
  count = 0

  input.each do |r|
    dir = r[0] == 'L' ? -1 : 1
    val = r[1..].to_i

    rotation = (rotation + dir * val) % 100
    puts "#{r}, #{rotation}"
    rotation.zero? && count += 1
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

use_input = File.readlines('01-input.txt', chomp: true) if ARGV.include?('--final-input')

main(use_input)
