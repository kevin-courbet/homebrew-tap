cask "key-remap" do
  version "1.0.0"
  sha256 "c64210a5118238f6228cbf7feebe2df2c3e255a304339529f4b6d6d72bb6d3c8"

  url "https://github.com/kevin-courbet/key-remap/releases/download/v#{version}/KeyRemap-#{version}-macOS-arm64.zip"
  name "KeyRemap"
  desc "Lightweight key remapper with modifier tap actions"
  homepage "https://github.com/kevin-courbet/key-remap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "KeyRemap.app"

  uninstall quit: "io.github.kevin-courbet.KeyRemap"

  zap trash: "~/Library/Application Support/KeyRemap"

  caveats <<~EOS
    KeyRemap uses an ad hoc signature and lacks Apple notarization.
    If Gatekeeper blocks the first launch, see:
      https://support.apple.com/en-us/102445
  EOS
end
