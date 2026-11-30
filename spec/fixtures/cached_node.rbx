require_relative '../../lib/lownode'

module RBX
  # A component kept for a minute, counting how often it's made.
  class CachedChildNode < LowNode
    cache 60

    class << self
      attr_accessor :made
    end

    def initialize
      self.class.made = self.class.made.to_i + 1
    end

    def render
      <p>{"Cached"}</p>
    end
  end

  class CachedParentNode < LowNode
    def render
      <html><{ CachedChildNode }></html>
    end
  end
end
