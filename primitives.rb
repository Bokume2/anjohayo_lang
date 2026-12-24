require_relative "closure"

module AnJohayoLang
  class Constant < Closure
    def initialize(value)
      super(proc do |stack|
        if stack[-1].is_a?(Constant) && stack[-1].value == value
          Closure.new(proc do |stack|
            stack.pop
          end, 2, [])
        else
          Closure.new(proc do |stack|
            stack.pop
            stack.pop
          end, 2, [])
        end
      end, 1, [])
      @value = value
    end

    attr_reader :value
  end
  
  IN = Closure.new(proc do |stack|
    input = $stdio.read(1)
    next stack.pop if input.nil?
    value = input.ord
    Constant.new(value)
  end, 1, [])

  S = Constant.new(83)

  SUCC = Closure.new(proc do |stack|
    value = (stack[-1].value + 1) % 256
    Constant.new(value)
  end, 1, [])

  OUT = Closure.new(proc do |stack|
    raise "文字以外を出力しようとするのはｱﾝﾁｮﾜﾖ" unless stack[-1].is_a?(Constant)
    $stdout.write([stack[-1].value].pack("C*"))
    stack.pop
  end, 1, [])
end
