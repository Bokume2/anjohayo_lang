##########################
# More Than Creates 2026 #
##########################
#   新年まで残り9日！    #
##########################

require_relative "scanner"
require_relative "parser"
require_relative "machine_context"

if __FILE__ == $0
  if ARGV.length < 1
    raise "ソースファイルがないホバねぇ"
  elsif ARGV.length > 1
    raise "余分なコマンドライン引数があるホバねぇ"
  end

  $stdout.binmode
  code = ARGF.read
  tokens = AnJohayoLang::Scanner::scan(code)
  nodes = AnJohayoLang::Parser::parse(tokens)
  AnJohayoLang::MachineContext.new(nodes).run
end
