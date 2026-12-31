RSpec.describe Validator do # rubocop:disable Metrics/BlockLength
  let(:validator) { Validator.new(input) }

  context '入力がない場合' do
    let(:input) { [] }

    it '例外を発生させること' do
      expect { validator.call }.to raise_error(ArgumentError)
    end
  end

  context '引数が１つの場合' do
    context '引数が整数以外の場合' do
      let(:input) { ['a'] }

      it '例外を発生させること' do
        expect { validator.call }.to raise_error(ArgumentError)
      end
    end

    context '引数が整数の場合' do
      let(:input) { ['1'] }

      it '整数が返ること' do
        result = validator.call
        expect(result).to eq(1)
      end
    end
  end

  context '引数が２つ以上の場合' do
    let(:input) { %w[1 2] }

    it '例外を発生させること' do
      expect { validator.call }.to raise_error(ArgumentError)
    end
  end
end
