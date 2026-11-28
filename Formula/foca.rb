class Foca < Formula
  desc "Screen recorder for Mac with automatic zoom and a built-in editor"
  homepage "https://foca.rafaelcesar.com"
  # nounzip: o zip tem só o Foca.app e o Homebrew entraria nele; o ditto desfaz o zip do jeito que foi feito.
  url "https://github.com/rafaelcesartec/foca-releases/releases/download/v0.2.1/Foca.zip", using: :nounzip
  version "0.2.1"
  sha256 "dfe98d8d5a5d85468e7694115102092dfd735a7984d4bae3a2a8cca40c48b493"
  license :cannot_represent

  depends_on macos: :sequoia

  def install
    system "ditto", "-x", "-k", "Foca.zip", prefix
    (bin/"foca").write <<~SH
      #!/bin/sh
      exec "#{prefix}/Foca.app/Contents/MacOS/Foca" "$@"
    SH
  end

  def caveats
    <<~EOS
      To put Foca in Applications:
        ln -sf "$(brew --prefix)/opt/foca/Foca.app" /Applications/Foca.app
    EOS
  end

  test do
    assert_path_exists prefix/"Foca.app/Contents/MacOS/Foca"
  end
end
