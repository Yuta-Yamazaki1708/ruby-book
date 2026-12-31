RSpec.describe Evaluator do # rubocop:disable Metrics/BlockLength
  context '15の倍数の場合' do
    inputs = [-15, 0, 15]
    inputs.each do |i|
      it 'fizz buzzと評価されること' do
        result = Evaluator.new(i).call
        expect(result).to eq('fizz buzz')
      end
    end
  end

  context '15の倍数を除く3の倍数の場合' do
    inputs = [-3, 3, 6]
    inputs.each do |i|
      it 'fizz と評価されること' do
        result = Evaluator.new(i).call
        expect(result).to eq('fizz')
      end
    end
  end

  context '15の倍数を除く5の倍数の場合' do
    inputs = [-5, 5, 10]
    inputs.each do |i|
      it 'buzz と評価されること' do
        result = Evaluator.new(i).call
        expect(result).to eq('buzz')
      end
    end
  end

  context '3,5,15の倍数以外の場合' do
    inputs = [-1, 16]
    inputs.each do |i|
      it '入力がそのまま出力されること' do
        result = Evaluator.new(i).call
        expect(result).to eq(i)
      end
    end
  end
end
