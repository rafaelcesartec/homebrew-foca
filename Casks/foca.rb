cask "foca" do
  # O Foca se atualiza sozinho: o cask baixa sempre a última versão e não precisa mudar a cada lançamento.
  version :latest
  sha256 :no_check

  url "https://github.com/rafaelcesartec/foca/releases/latest/download/Foca.dmg"
  name "Foca"
  desc "Screen recorder and video editor with automatic zoom and captions"
  homepage "https://foca.rafaelcesar.com/"

  auto_updates true
  depends_on macos: :sequoia

  app "Foca.app"
  binary "#{appdir}/Foca.app/Contents/MacOS/Foca", target: "foca"

  caveats <<~EOS
    Foca is not notarized yet. The first time, macOS blocks it:
    open System Settings › Privacy & Security and click Open Anyway.
  EOS
end
