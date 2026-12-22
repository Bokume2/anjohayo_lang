module AnJohayoLang
  class Closure
    def initialize(func, argc, stack)
      @func = func
      @argc = argc
      @stack = stack
    end

    def apply(arg)
      stack = @stack.clone
      stack.push(arg)
      if @argc == 1
        @func.call(stack)
      else
        Closure.new(@func, @argc - 1, stack)
      end
    end

    def self.from_def(df, stack)
      Closure.new(proc do |stack|
        df.apps.each do |app|
          stack.push(stack[-app[0]].apply(stack[-app[1]]))
        end
        stack.pop
      end, df.argc, stack)
    end

    attr_reader :func, :argc
  end
end
