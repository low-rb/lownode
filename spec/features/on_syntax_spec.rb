# frozen_string_literal: true

require 'antlers'

dirload(File.join(Dir.pwd, 'spec/fixtures'))

RSpec.describe 'On syntax' do
  def take_path(path)
    Ruby::OnNode.take(key: path, event: Low::Event.new(key: path, action: :render))
  end

  it 'responds with what the block returns' do
    response = take_path('/on').response

    expect([response.status, response.body.read]).to eq([200, 'Hello render'])
  end

  it 'responds to nothing when the block returns nil' do
    expect(take_path('/nothing')).to be_nil
  end
end
