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

    context 'when using custom delimiters' do
      it 'supports custom single-character delimiter' do
        expect(Calculator.Add("//;\n1;2")).to eq(3)
      end

      it 'supports custom delimiter with multiple numbers' do
        expect(Calculator.Add("//;\n1;2;3;4")).to eq(10)
      end

      it 'supports custom delimiter with mixed newlines' do
        expect(Calculator.Add("//;\n1;2\n3")).to eq(6)
      end

      it 'supports hash as delimiter' do
        expect(Calculator.Add("//#\n1#2#3")).to eq(6)
      end
    end

    context 'when handling negative numbers' do
      it 'throws exception for a single negative number' do
        expect { Calculator.Add("-1,2") }.to raise_error(
          RuntimeError,
          "negatives not allowed: -1"
        )
      end

      it 'throws exception with all negative numbers in message' do
        expect { Calculator.Add("2,-4,-5,6,-1") }.to raise_error(
          RuntimeError,
          "negatives not allowed: -4, -5, -1"
        )
      end

      it 'throws exception with negative numbers when using custom delimiter' do
        expect { Calculator.Add("//;\n1;-2;-3;4") }.to raise_error(
          RuntimeError,
          "negatives not allowed: -2, -3"
        )
      end
    end

    context 'when handling numbers greater than 1000' do
      it 'ignores numbers greater than 1000' do
        expect(Calculator.Add("2,1001")).to eq(2)
      end

      it 'includes numbers equal to 1000' do
        expect(Calculator.Add("2,1000")).to eq(1002)
      end

      it 'ignores multiple numbers greater than 1000' do
        expect(Calculator.Add("2,1001,3,1002,4")).to eq(9)
      end

      it 'works with custom delimiters and numbers greater than 1000' do
        expect(Calculator.Add("//;\n2;1001;3;1000")).to eq(1005)
      end
    end

    context 'when using delimiters of any length' do
      it 'supports multi-character delimiters in square brackets' do
        expect(Calculator.Add("//[***]\n1***2***3")).to eq(6)
      end

      it 'supports longer delimiters' do
        expect(Calculator.Add("//[#####]\n1#####2#####3")).to eq(6)
      end

      it 'supports delimiter with special characters' do
        expect(Calculator.Add("//[@@##]\n1@@##2@@##3")).to eq(6)
      end
    end
  end
end                                                                                                                                                                             