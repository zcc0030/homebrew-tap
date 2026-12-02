cask "xiziterm" do
  arch arm: "arm64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "4f386ab2b0b1980eac4d5ee89acc691c836458d04a1a7de949f3816973067c8f",
         intel: "cea24fcb6d7b361b237cdd25827a6f042e90a860e81a841c048f06db9113798f"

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