cask "veloxdb" do
  version "0.5.0"

  on_arm do
    sha256 "4ce6eb22c81f524c218ed63eb9f3ff391f4889ae7a2b0d8b29a37ac4c2766ed5"

    url "https://github.com/veloxbase/veloxdb/releases/download/v#{version}/veloxdb_#{version}_aarch64.dmg"
  end

  name "VeloxDB"
  desc "Lightweight desktop database client"
  homepage "https://veloxdb.dev"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  app "veloxdb.app"

  postflight do
    system_command "xattr",
                   args: ["-cr", "#{appdir}/veloxdb.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.veloxdb.app",
    "~/Library/Caches/com.veloxdb.app",
    "~/Library/Saved Application State/com.veloxdb.app.savedState",
    "~/Library/WebKit/com.veloxdb.app",
  ]
end
