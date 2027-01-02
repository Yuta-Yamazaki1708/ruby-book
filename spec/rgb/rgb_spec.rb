RSpec.describe RGBHexConverter do
  context 'RGBHexconverter.to_hex' do
    it '引数のいずれかが整数でない場合、ArgumentErrorを発生させること' do
      red = 0
      green = 0
      blue = 'a'
      expect { RGBHexConverter.to_hex(red, green, blue) }.to raise_error(ArgumentError) { |e| puts e.message }
    end

    it '引数のいずれかが、整数だが0未満の場合、ArgumentErrorを発生させること' do
      red = 0
      green = 0
      blue = -1
      expect { RGBHexConverter.to_hex(red, green, blue) }.to raise_error(ArgumentError) { |e| puts e.message }
    end

    it '引数のいずれかが、整数だが255より大きい場合、ArgumentErrorを発生させること' do
      red = 0
      green = 0
      blue = 256
      expect { RGBHexConverter.to_hex(red, green, blue) }.to raise_error(ArgumentError) { |e| puts e.message }
    end

    it 'カラーコードの形式に変換できること' do
      red = 0
      green = 100
      blue = 255
      converted = RGBHexConverter.to_hex(red, green, blue)
      expect(converted).to eq('#0064ff')
    end
  end

  context 'RGBHexConverter.to_ints' do
    it '引数が文字列以外の場合、ArgumentErrorが発生すること' do
      color_code = []
      expect { RGBHexConverter.to_ints(color_code) }.to raise_error(ArgumentError) { |e| puts e.message }
    end

    context '引数が文字列だがカラーコードのフォーマットではない場合' do
      it '先頭1文字が # でない場合、ArgumentErrorを発生させること' do
        color_code = 'a00ff00'
        expect { RGBHexConverter.to_ints(color_code) }.to raise_error(ArgumentError) { |e| puts e.message }
      end

      it '先頭2文字と3文字が00~ff以外の場合、ArgumentErrorを発生させること' do
        color_code = '#xxff00'
        expect { RGBHexConverter.to_ints(color_code) }.to raise_error(ArgumentError) { |e| puts e.message }
      end

      it '先頭4文字と5文字が00~ff以外の場合、ArgumentErrorを発生させること' do
        color_code = '#00xx00'
        expect { RGBHexConverter.to_ints(color_code) }.to raise_error(ArgumentError) { |e| puts e.message }
      end

      it '先頭6文字と7文字が00~ff以外の場合、ArgumentErrorを発生させること' do
        color_code = '#00ffxx'
        expect { RGBHexConverter.to_ints(color_code) }.to raise_error(ArgumentError) { |e| puts e.message }
      end

      it '文字列の長さが7文字未満の場合、ArgumentErrorを発生させること' do
        color_code = '#00ff0'
        expect { RGBHexConverter.to_ints(color_code) }.to raise_error(ArgumentError) { |e| puts e.message }
      end

      it '文字列の長さが7文字より多い場合、ArgumentErrorを発生させること' do
        color_code = '#00ff001'
        expect { RGBHexConverter.to_ints(color_code) }.to raise_error(ArgumentError) { |e| puts e.message }
      end
    end

    it '各色成分を赤・緑・青の順に整数へ変換すること' do
      color_code = '#0064ff'
      rgb = RGBHexConverter.to_ints(color_code)
      expect(rgb).to eq([0, 100, 255])
    end

    it '大文字の英字が含まれる場合、各色成分を赤・緑・青の順に整数へ変換すること' do
      color_code = '#0064FF'
      rgb = RGBHexConverter.to_ints(color_code)
      expect(rgb).to eq([0, 100, 255])
    end
  end
end
