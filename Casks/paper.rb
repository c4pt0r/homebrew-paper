cask "paper" do
  version "0.3.0"
  sha256 "293e24b0bc0c8819ffed6f3cef810e137e2ad0a219abc980b199dcd3bdfba206"

  url "https://github.com/c4pt0r/paper/releases/download/v#{version}/Paper-#{version}-macOS.dmg"
  name "Paper"
  desc "Text editor as plain as a blank sheet of paper, with vim keys"
  homepage "https://github.com/c4pt0r/paper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Paper.app"
  binary "#{appdir}/Paper.app/Contents/Resources/bin/paper"

  zap trash: [
    "~/.paper",
    "~/Library/Caches/local.paper.editor",
    "~/Library/HTTPStorages/local.paper.editor",
    "~/Library/Preferences/local.paper.editor.plist",
    "~/Library/Saved Application State/local.paper.editor.savedState",
    "~/Library/WebKit/local.paper.editor",
  ]

  caveats <<~EOS
    Paper is not notarized. If macOS refuses to open it the first time,
    right-click Paper in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/Paper.app"
  EOS
end
