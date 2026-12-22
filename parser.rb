module AnJohayoLang
  class Parser
    class << self
      def parse(tokens)
        nodes = []
        until tokens.empty?
          if tokens.first == 0
            nodes << parse_def(tokens)
          elsif tokens.first == 1
            nodes << parse_app(tokens)
          elsif tokens.first == 4
            ignore_exclamation(tokens)
          else
            raise "文法エラー: 定義でも適用でもない文があるホバねぇ"
          end
        end
        nodes
      end

      def parse_def(tokens)
        argc = 0
        while tokens.first == 0 || tokens.first == 4
          dropped = tokens.shift(1).first
          argc = argc + 1 if dropped == 0
        end
        apps = []
        until tokens.first == 0 || tokens.first == 4 || tokens.empty?
          apps << parse_app_raw(tokens)
        end
        ignore_exclamation(tokens)
        Defintion.new(argc, apps)
      end

      def parse_app(tokens)
        Application.new(parse_app_raw(tokens))
      end

      def parse_app_raw(tokens)
        func = parse_bin(tokens)
        ignore_exclamation(tokens)
        arg = parse_bin(tokens)
        [func, arg]
      end

      def parse_bin(tokens)
        raise "関数指定は`ｽﾋﾟｷ`から始めるｱﾖ #{tokens.first}" unless tokens.first == 1
        tokens.shift(1) while tokens.first == 1
        bits = []
        bits << tokens.shift(1).first while tokens.first == 2 || tokens.first == 3
        bits.map do |b|
          if b == 2
            "0"
          elsif b == 3
            "1"
          else
            raise "parse_bin internal error: b is #{b}"
          end
        end.join.to_i 2
      end

      def ignore_exclamation(tokens)
        tokens.shift(1) while tokens.first == 4
      end
    end
  end

  class Node
  end

  class Defintion < Node
    def initialize(argc, apps)
      @argc = argc
      @apps = apps
    end

    attr_reader :argc, :apps
  end

  class Application < Node
    def initialize(app)
      @app = app
    end

    attr_reader :app
  end
end
