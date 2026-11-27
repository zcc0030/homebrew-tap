cask "xiziterm" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "accfdf570239403493f761f0639560050dad7171097bc520d58ee67693f9eaf9",
         intel: "92f257e1ed9bfeaf8a79af7ebaf9e553501a6c12d488b3175f4ce053174fec81"

  url "https://github.com/zcc0030/XiZiTerm/releases/download/v#{version}/XiZiTerm-#{version}-#{arch}.dmg"
  name "XiZiTerm"
  desc "Self-hosted Zero-Knowledge E2EE cross-platform SSH terminal and SFTP manager"
  homepage "https://github.com/zcc0030/XiZiTerm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "XiZiTerm.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/XiZiTerm.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/XiZiTerm",
    "~/Library/Caches/io.github.zcc0030.xiziterm",
    "~/Library/Preferences/io.github.zcc0030.xiziterm.plist",
    "~/Library/Saved Application State/io.github.zcc0030.xiziterm.savedState",
    "~/Library/WebKit/io.github.zcc0030.xiziterm",
  ]
end