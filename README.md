# 안 좋아요 언어 (アンチョアヨ言語)
*λ ← 抽象化しすぎたｽﾋﾟｷ* [^mastodon1][^mastodon2]

[^mastodon1]: https://mastodon.compositecomputer.club/@0m1koshi_morganoshi/115840111981705345
[^mastodon2]: https://mastodon.compositecomputer.club/@Snow/115840131981807401

**ちょっとﾎﾊﾞｷﾞ植えとくﾁｮﾜね型言語「안 좋아요」**  
ラムダ計算ならぬλ(ｽﾋﾟｷ)計算を行う、ホバホバしい関数型プログラミング言語です。  
言語名は[Unlambda](http://www.madore.org/~david/programs/unlambda/)にインスピレーションを受け、言語仕様は[Grass](https://web.archive.org/web/20241214191045/http://www.blue.sky.or.jp/grass/doc_ja.html)言語を参考にしています。  

## Disclaimer
この作品は[『トリッカル・もちもちほっぺ大作戦』二次創作ガイドライン](https://trickcal.biligames.com/news/jp/?news_detail_id=181782100307091368#news_detail_id=181782100307091368)に則って公開された二次創作作品です。  
『トリッカル・もちもちほっぺ大作戦』公式、Epid Gamesおよびbilibiliとは一切関係ありません。  

## Requirements
実行にはRubyが必要です。  

動作確認済みのバージョン:
- ruby 4.0.10 [x86_64-linux]

## Usage
1. リポジトリ全体を`git clone`などで複製します。  
   ```bash
   # 例
   git clone https://github.com/Bokume2/anjohayo_lang.git
   ```
1. リポジトリのルートに移動します。  
   ```bash
   # 前手順の例の続き
   cd anjohayo_lang
   ```
1. ソースファイルのパスを渡してインタプリタを実行します。  
   ```bash
   ruby anjohayo.rb <SOURCE_FILE>
   ```
   依存gemはありませんが、お好みでbundleなどのツールを導入しても構いません。  

## Language Specification
Grass言語の仕様を一部改変した方言となります。  
[Grass公式サイト(Wayback Machine)](https://web.archive.org/web/20241214191045/http://www.blue.sky.or.jp/grass/doc_ja.html)などを参考にGrassの言語仕様を確認し、以下の通り読み替えてください。  
|項目|Grass|안 좋아요|
|:---:|:----|:----|
|数値関数|"W"のASCIIコード(87)を返す関数|"S"のASCIIコード(83)を返す関数|
|スタックの中身の指定|`W`や`w`の個数で相対参照|`ｽﾋﾟｷ`で始まり、`ﾃﾞﾙｼﾞ`を0、`ﾊﾞｾﾞﾖ`を1とした2進数で相対参照|
|関数定義の引数の数|先頭の`w`の個数|先頭の`ｳｱｱｱ`の個数|
|区切り文字|1つの関数定義は`v`まで|1つの関数定義は`!`または`！`まで|

より厳密な言語仕様は後日公開される可能性があります。  

## Samples
[samples](samples/)ディレクトリに안 좋아요のサンプルコードを置いています。(ファイル拡張子.ajayは仮のものです)  
- [s.ajay](samples/s.ajay)  
  안 좋아요の最も基本的なプログラムの1つです。実行すると`S`(改行なし)を出力します。  
- [seupiki.ajay](samples/seupiki.ajay)  
  実行すると`Seupiki`(改行なし)を出力します。  

## Special Thanks
λ(ｽﾋﾟｷ)計算のアイディアの原型となった[こちらの投稿](https://mastodon.compositecomputer.club/@0m1koshi_morganoshi/115840111981705345)および[こちらの投稿](https://mastodon.compositecomputer.club/@Snow/115840131981807401)と、投稿者のお2人に多大なる感謝を送ります。  

## License
このソフトウェアはMIT Licenseの下に配布されています。  
原則として、営利・非営利問わず、特段の許諾や表示なしに複製、改変を行って構いません。  
ただし、本作品が二次創作作品であることをよくご理解ください。『トリッカル・もちもちほっぺ大作戦』のリソースに関する部分が完全に削除されるような改変を行わない場合、[二次創作ガイドライン](https://trickcal.biligames.com/news/jp/?news_detail_id=181782100307091368#news_detail_id=181782100307091368)に違反するような利用については、MIT Licenseの内容に関わらず認めないものとします。良識ある利用を心掛けましょう。  
MIT Licenseについて、詳しくは[ライセンス表示](./LICENSE)や[https://www.tldrlegal.com/license/mit-license](https://www.tldrlegal.com/license/mit-license)などを参照して下さい。  

## About PoC Branch
本リポジトリの[poc-202612](https://github.com/Bokume2/anjohayo_lang/tree/poc-202612)ブランチで公開されているコードは、部活動内創作イベント「More Than Creates 2026」への提出のためのPoC(概念実証)です。  
短期間での開発を優先したため、同ブランチに掲載されたサンプルコードについてのみ動作を保証しています。エラー処理やエッジケースのテストが不十分であり、今後破壊的変更が追加される可能性があることを予めご了承ください。  

## Contact
不具合や機能提案など作者へのご連絡は[Twitter(現X)](https://x.com/boku_renraku)やその他までお気軽にお声掛けください。
