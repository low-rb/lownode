require_relative '../../lib/lownode'

module RBX
  class MaybeChildNode < LowNode
    def render(label:, locked:)
      <p>[{label}] [{locked}]</p>
    end
  end
end
