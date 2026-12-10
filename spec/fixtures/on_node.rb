# frozen_string_literal: true

require_relative '../../lib/lownode'

module Ruby
  class OnNode < LowNode
    on('/on') { |event| "Hello #{event.action}" }

    on('/nothing') { nil }
  end
end
