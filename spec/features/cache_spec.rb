# frozen_string_literal: true

require 'antlers'

dirload(File.join(Dir.pwd, 'spec/fixtures'))

RSpec.describe 'cache' do
  before do
    Antlers::ComponentCache.clear
    RBX::CachedChildNode.made = 0
  end

  it 'keeps the seconds a node is cached for' do
    expect([RBX::CachedChildNode.cache_seconds, RBX::CachedParentNode.cache_seconds]).to eq([60, nil])
  end

  it 'makes a cached component once for every page it renders in' do
    2.times { expect(RBX::CachedParentNode.render.response.body.read).to eq('<html><p>Cached</p></html>') }

    expect(RBX::CachedChildNode.made).to eq(1)
  end
end
