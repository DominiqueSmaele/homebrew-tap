cask "vixen" do
  version "0.0.2"
  sha256 "c3d34079f376dcd1f3bdbc6d2c46d217ad4cf43a94afa9e93e6d4ed2c75b1a50"

  url "https://github.com/DominiqueSmaele/vixen/releases/download/v#{version}/Vixen_#{version}_aarch64.dmg"
  name "Vixen"
  desc "Coding agents in git worktrees, a mail catcher and local services"
  homepage "https://github.com/DominiqueSmaele/vixen"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Vixen.app"

  # Vixen isn't notarized yet, so Gatekeeper would refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vixen.app"]
  end

  # ~/.vixen/worktrees holds agents' unmerged work, so zap leaves it alone.
  zap trash: [
    "~/Library/Application Support/be.vulpo.vixen",
    "~/Library/Caches/be.vulpo.vixen",
    "~/Library/Saved Application State/be.vulpo.vixen.savedState",
    "~/Library/WebKit/be.vulpo.vixen",
  ]

  caveats <<~EOS
    Vixen is an alpha and isn't notarized by Apple yet. This cask removes the
    quarantine flag so macOS opens it without asking.
  EOS
end
