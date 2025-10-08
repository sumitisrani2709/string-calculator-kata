# frozen_string_literal: true

# StringCalculator is a utility to add numbers passed in a string format.
class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    delimiter = /,|\n/
    if numbers.start_with?('//')
      custom_delimiter, numbers = numbers.split("\n", 2)
      delimiter = custom_delimiter[2]
    end
    numbers.split(delimiter).map(&:to_i).sum
  end
end
