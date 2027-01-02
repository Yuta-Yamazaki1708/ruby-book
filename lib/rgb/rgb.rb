# RGB
class RGBHexConverter
  class << self
    # RGB色成分をカラーコードに変換する
    #
    # @param red   [Integer] 赤色成分 0~255
    # @param green [Integer] 緑色成分 0~255
    # @param blue  [Integer] 青色成分 0~255
    # @return [String] カラーコード '#000000' #に続く６桁の16進数文字列で、英字は小文字になる
    # @example
    #   RGBHexConverter.to_hex(0, 255, 255) # => '#00ffff'
    def to_hex(red, green, blue)
      arg = [red, green, blue]
      validate_to_hex(arg)

      format('#%<red>02x%<green>02x%<blue>02x', red:, green:, blue:)
    end

    # カラーコードを色成分３つの配列に変換する
    #
    # @param color_code [String] カラーコード '#000000' #に続く６桁の16進数文字列
    # @return [Array<Integer>] 赤、緑、青の順に並ぶ3つの整数
    # @example
    #   RGBHexConverter.to_ints('#00ff00') # => [0, 255, 0]
    def to_ints(color_code)
      match_data = validate_to_ints(color_code)
      match_data.captures.map { |capture| capture.to_i(16) }
    end

    private

    def validate_to_hex(arg)
      raise ArgumentError, '引数は3つとも0~255の整数で入力してください' unless arg.all? { |x| x.is_a?(Integer) && x.between?(0, 255) }
    end

    # color_codeを正規表現で検証し、MatchDataを返す
    def validate_to_ints(color_code)
      unless color_code.is_a?(String) && (match = color_code_match(color_code))
        raise ArgumentError, '# に続く6桁の16進数で入力してください（例: #00ff00）'
      end

      match
    end

    def color_code_match(color_code)
      pattarn = /\A#([0-9a-fA-F]{2})([0-9a-fA-F]{2})([0-9a-fA-F]{2})\z/
      pattarn.match(color_code)
    end
  end
end
