require 'open3'

RSpec.describe 'main.rb' do
  let(:file_path) { File.expand_path('../../lib/fizz_buzz/main.rb', __dir__) }
  context '正常系の場合' do
    it 'プログラムが正常終了すること' do
      stdout, _stderr, status = *Open3.capture3("ruby #{file_path} 3")
      expect(stdout.chomp).to eq('fizz')
      expect(status).to be_success
    end
  end

  context '異常系の場合' do
    it 'exit 1で終了すること' do
      stdout, _stderr, status = *Open3.capture3("ruby #{file_path} abc")
      expect(stdout.chomp).to eq('引数は整数である必要')
      expect(status.exitstatus).to eq(1)
    end
  end
end
