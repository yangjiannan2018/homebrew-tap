cask "ichatwithai" do
  version "1.1.0"
  sha256 "db0a63a9ee0e0ac37c7243560a0bb3aab984cabfa5129f66f790973996d1a57e"

  url "https://github.com/yangjiannan2018/ichatwithai-releases/releases/download/v#{version}/iChatWithAI-#{version}.zip"
  name "iChatWithAI"
  desc "Menu bar AI chat and quick launcher"
  homepage "https://studynotessai.com/ichatwithai/marketing.html"

  depends_on macos: :sonoma

  app "iChatWithAI.app"

  uninstall quit: "com.ichatwithai.macos"

  zap trash: [
    "~/Library/Application Support/IChatWithAI",
    "~/Library/Preferences/com.ichatwithai.macos.plist",
  ]
end
