# 入力ARGVの検証をする
# ARGV[0]を整数に変換してreturnする
class Validator
  def initialize(input)
    @input = input
  end

  def call
    raise_error!
    parser(@input[0])
  end

  private

  def parser(input)
    Integer(input, exception: false)
  end

  def raise_error!
    messages = []
    messages.push('引数は一つだけ必要') if @input.length != 1
    messages.push('引数は整数である必要') if parser(@input[0]).nil?

    return if messages.empty?

    raise ArgumentError, messages.join(',')
  end
end
