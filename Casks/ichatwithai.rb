cask "ichatwithai" do
  version "1.0.0"
  sha256 "b8ac75a15935fafe2a2a2aecc293d7d74649274858dd9d98320e315778f7ba7a"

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
