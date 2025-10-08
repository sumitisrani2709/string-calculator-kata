# frozen_string_literal: true

# StringCalculator is a utility to add numbers passed in a string format.
# Supports commas, newlines, custom delimiters, and throws exception on negative numbers.
class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    delimiter = /,|\n/ # default delimeter

    if numbers.start_with?('//')
      custom_delimiter, numbers = numbers.split("\n", 2)

      # Match one or more [delimiter] groups
      delimiter_matches = custom_delimiter.scan(/\[(.+?)\]/)
      delimiter = if delimiter_matches.any?
                    delimiter_matches.flatten
                                     .map { |d| Regexp.escape(d) }
                                     .join('|')
                  else
                    custom_delimiter[2]
                  end
    end

    number_list = numbers.split(/#{delimiter}/).map(&:to_i)

    negative_numbers = number_list.select(&:negative?)

    raise "negative numbers not allowed: #{negative_numbers.join(', ')}" unless negative_numbers.empty?

    number_list.reject { |n| n > 1000 }.sum
  end
end
