class Calculator
  def self.Add(numbers)
    return 0 if numbers.empty?
    
    # Replace newlines with commas and split on commas
    numbers.gsub("\n", ",").split(",").map(&:to_i).sum
  end
end 