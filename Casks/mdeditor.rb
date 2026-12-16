cask "mdeditor" do
  version "1.4.1"
  sha256 "666a80961585da33d899a164b30a4cba7594601a8a0e3cdb3fc5acf0cc3f2879"

  url "https://github.com/JYe16/mdeditor/releases/download/v#{version}/MDEditor-#{version}.dmg"
  name "MDEditor"
  desc "Markdown editor with live preview"
  homepage "https://github.com/JYe16/mdeditor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MDEditor.app"

  # The app is ad-hoc signed but not notarized: clear the download quarantine flag so it opens normally.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "MDEditor.app"], base: :appdir, chdir: "."
  end

  zap trash: [
    "~/Library/Preferences/com.jackieye.MDEditor.plist",
    "~/Library/Saved Application State/com.jackieye.MDEditor.savedState",
  ]
end
