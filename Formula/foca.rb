class Foca < Formula
  desc "Screen recorder for Mac with automatic zoom and a built-in editor"
  homepage "https://foca.rafaelcesar.com"
  # nounzip: o zip tem só o Foca.app e o Homebrew entraria nele; o ditto desfaz o zip do jeito que foi feito.
  url "https://github.com/rafaelcesartec/foca-releases/releases/download/v1.0.0/Foca.zip", using: :nounzip
  version "1.0.0"
  sha256 "1ae1821f7cc78d1e0f7896ae9a9e9d683555b0cb14bb1bca6029f8b9ddca5161"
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
