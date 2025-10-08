# frozen_string_literal: true

require 'string_calculator'

RSpec.describe StringCalculator do
  describe '.add' do
    it 'returns 0 for an empty string' do
      expect(StringCalculator.add('')).to eq(0)
    end

    it 'returns the number itself when a single number is passed' do
      expect(StringCalculator.add('1')).to eq(1)
    end

    it 'returns the sum of two comma-separated numbers' do
      expect(StringCalculator.add('1,2')).to eq(3)
    end

    it 'returns the sum of multiple comma-separated numbers' do
      expect(StringCalculator.add('1,2,3,4,5')).to eq(15)
    end

    it 'returns the sum when numbers are separated by commas and newlines' do
      expect(StringCalculator.add("1\n2,3")).to eq(6)
    end

    it 'supports custom single-character delimiter specified in the format //<delimiter>\\n' do
      expect(StringCalculator.add("//;\n1;2")).to eq(3)
    end

    it 'raises an exception when a negative number is passed' do
      expect { StringCalculator.add('1,-2,3') }.to raise_error('negative numbers not allowed: -2')
    end

    it 'raises an exception listing all negative numbers if multiple are passed' do
      expect { StringCalculator.add('1,-2,-4,5') }.to raise_error('negative numbers not allowed: -2, -4')
    end

    it 'ignores numbers greater than 1000' do
      expect(StringCalculator.add('2,1001')).to eq(2)
      expect(StringCalculator.add('1000,1')).to eq(1001)
      expect(StringCalculator.add('1000,1001,1,2,3')).to eq(1006)
    end

    it 'supports custom single-character delimiters of any length like //[***]\\n1***2***3' do
      expect(StringCalculator.add("//[***]\n1***2***3")).to eq(6)
    end

    it 'supports multiple single-character delimiters like //[*][%]\\n1*2%3' do
      expect(StringCalculator.add("//[*][%]\n1*2%3")).to eq(6)
    end

    it 'supports multiple multi-character delimiters like //[***][%%]\\n1***2%%3' do
      expect(StringCalculator.add("//[***][%%]\n1***2%%3")).to eq(6)
    end
  end
end
