require_relative "primitives"
require_relative "parser"
require_relative "closure"

module AnJohayoLang
  class MachineContext
    def initialize(nodes)
      @stack = [IN, S, SUCC, OUT]
      @nodes = nodes
      @pc = 0
    end

    def run
      step while @pc < @nodes.length
      @stack[-1].apply(@stack[-1])
    end

    def current_node
      @nodes[@pc]
    end

    def step
      node = current_node
      raise "can run node only" unless node.is_a?(Node)
      if node.is_a?(Defintion)
        @stack.push(Closure::from_def(node, @stack.clone))
      elsif node.is_a?(Application)
        app = node.app
        result = @stack[-app[0]].apply(@stack[-app[1]])
        @stack.push(result)
      else
        raise "invalid node is run"
      end
      @pc = @pc + 1
    end
  end
end
