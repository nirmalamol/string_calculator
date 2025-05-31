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

    it 'returns the sum of unknown amount of numbers' do
      expect(Calculator.Add('1,2,3,4,5')).to eq(15)
    end

    context 'when handling newlines between numbers' do
      it 'treats newline as a valid delimiter' do
        expect(Calculator.Add("1\n2,3")).to eq(6)
      end

      it 'handles mixed newlines and commas' do
        expect(Calculator.Add("1\n2\n3,4")).to eq(10)
      end
    end
  end
end                                                                                                                                                                             