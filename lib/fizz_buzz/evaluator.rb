# Fizz Buzzの判定をする
class Evaluator
  RESULT = { 3 => 'fizz', 5 => 'buzz', 15 => 'fizz buzz' }.freeze

  def initialize(int)
    @int = int
  end

  def call
    evaluate
  end

  private

  def evaluate
    return RESULT[15] if (@int % 15).zero?

    return RESULT[3] if (@int % 3).zero?

    return RESULT[5] if (@int % 5).zero?

    @int
  end
end
