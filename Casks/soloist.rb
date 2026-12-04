# Spotify serves every build at one URL and replaces the file for each
# release, so the cask has no version or checksum. Builds stop working 90 days
# after their build date. To get the current build, run:
#   brew upgrade --cask --greedy soloist
cask "soloist" do
  version :latest
  sha256 :no_check

  url "https://soloist-builds.spotifycdn.com/soloist_release_osx_arm64.tar.gz"
  name "Spotify Soloist"
  desc "Headless Spotify Connect client"
  homepage "https://developer.spotify.com/documentation/soloist"

  depends_on arch: :arm64
  depends_on macos: :ventura

  binary "soloist"

  zap trash: [
    "~/Library/Application Support/soloist",
    "~/Library/Caches/soloist",
  ]
end
