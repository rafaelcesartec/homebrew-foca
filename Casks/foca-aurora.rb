cask "foca-aurora" do
  # A Aurora se atualiza sozinha a cada commit na main: o cask baixa sempre a última.
  version :latest
  sha256 :no_check

  url "https://github.com/rafaelcesartec/foca/releases/download/aurora-latest/FocaAurora.dmg"
  name "Foca (Aurora)"
  desc "Development builds of Foca, the screen recorder with automatic zoom"
  homepage "https://foca.rafaelcesar.com/download/?channel=aurora"

  depends_on macos: :sequoia

  app "Foca (Aurora).app"
  binary "#{appdir}/Foca (Aurora).app/Contents/MacOS/Foca", target: "foca-aurora"

  caveats <<~EOS
    Aurora gets new features first, straight from development, and may have bugs.
    It is a separate app: you can keep Foca installed next to it.
    Foca is not notarized yet. The first time, macOS blocks it:
    open System Settings › Privacy & Security and click Open Anyway.
  EOS
end
