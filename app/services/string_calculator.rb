class StringCalculator
  def self.Add(numbers)
    return 0 if numbers.empty?
    
    numbers.split(',').map(&:to_i).sum
  end
end 