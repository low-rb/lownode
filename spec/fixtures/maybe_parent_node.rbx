require_relative '../../lib/lownode'

module RBX
  class MaybeParentNode < LowNode
    def render
      <html><{ MaybeChildNode label=@none locked=false }></html>
    end
  end
end
