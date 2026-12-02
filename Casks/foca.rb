cask "foca" do
  version "0.4.0"
  sha256 "09bee68cfa32e154a660495e4b1c770d54f059e46b8331d37168d0e4b6432890"

  url "https://github.com/rafaelcesartec/foca/releases/download/v#{version}/Foca.dmg"
  name "Foca"
  desc "Screen recorder and video editor with automatic zoom and captions"
  homepage "https://foca.rafaelcesar.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Foca.app"
  binary "#{appdir}/Foca.app/Contents/MacOS/Foca", target: "foca"

  caveats <<~EOS
    Foca is not notarized yet. The first time, macOS blocks it:
    open System Settings › Privacy & Security and click Open Anyway.
  EOS
end
