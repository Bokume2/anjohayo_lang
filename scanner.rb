module AnJohayoLang
  EUAANG  = "ｳｱｱｱ"
  SEUPIKI = "ｽﾋﾟｷ"
  NULEUJI = "ﾃﾞﾙｼﾞ"
  MASEYO  = "ﾊﾞｾﾞﾖ"
  EXCL_RE = /[!！]+/

  class Scanner
    class << self
      def scan(code)
        raise "code must be String" unless code.is_a?(String)

        tokens = []
        i = 0
        while i < code.length
          if code.index(EUAANG, i) == i
            tokens << 0
            i = i + EUAANG.length
            next
          end
          if code.index(SEUPIKI, i) == i
            tokens << 1
            i = i + SEUPIKI.length
            next
          end
          if code.index(NULEUJI, i) == i
            tokens << 2
            i = i + NULEUJI.length
            next
          end
          if code.index(MASEYO, i) == i
            tokens << 3
            i = i + MASEYO.length
            next
          end
          matches = EXCL_RE.match(code, i)
          if matches&.begin(0) == i
            tokens << 4
            i = i + matches.to_a.first.length
            next
          end
          i = i + 1
        end
        tokens
      end
    end
  end
end
