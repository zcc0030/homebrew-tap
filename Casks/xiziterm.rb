cask "xiziterm" do
  arch arm: "arm64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "9b974e9c12be68dec35255a1024d343570dfc4515ec7939c0e5f99e56ad4a19a",
         intel: "8ef0deedebae1f38e4752311df6c3c22055153cfbb7e8da5247e2470826e1c63"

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
