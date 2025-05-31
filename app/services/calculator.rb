class Calculator
  def self.Add(numbers)
    return 0 if numbers.empty?
    
    # Check for custom delimiter
    if numbers.start_with?('//')
      # Extract delimiter and numbers
      delimiter = numbers[2]
      numbers = numbers.split("\n", 2)[1]
      # Replace custom delimiter with comma
      numbers = numbers.gsub(delimiter, ',')
    end
    
    # Replace newlines with commas and split on commas
    numbers_array = numbers.gsub("\n", ",").split(",").map(&:to_i)
    
    # Check for negative numbers
    negative_numbers = numbers_array.select { |n| n < 0 }
    if negative_numbers.any?
      raise "negatives not allowed: #{negative_numbers.join(', ')}"
    end
    
    # Filter out numbers greater than 1000
    numbers_array.select { |n| n <= 1000 }.sum
  end
end 