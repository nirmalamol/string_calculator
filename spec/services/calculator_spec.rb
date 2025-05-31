require 'rails_helper'
require_relative '../../app/services/calculator'

RSpec.describe Calculator do
  describe '.Add' do
    it 'returns 0 for empty string' do
      expect(Calculator.Add('')).to eq(0)
    end

    it 'returns the number for a single number' do
      expect(Calculator.Add('1')).to eq(1)
    end

    it 'returns the sum of two numbers' do
      expect(Calculator.Add('1,2')).to eq(3)
    end
  end
end                                                                                                                                                                             