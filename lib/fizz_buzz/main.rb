# rspecでrequireした際に、rspecプロセスが終了しないように別ファイルから実行されたら即終了する
return if $PROGRAM_NAME != __FILE__

require_relative './validator'
require_relative './evaluator'

def error_handle(validator)
  validator.call
rescue ArgumentError => e
  puts e.message
  exit 1
end

input = ARGV

fizz_buzz_validator = Validator.new(input)
valid = error_handle(fizz_buzz_validator)

fizz_buzz_evaluator = Evaluator.new(valid)
puts fizz_buzz_evaluator.call
