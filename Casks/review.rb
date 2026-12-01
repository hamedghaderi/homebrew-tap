cask "review" do
  arch arm: "arm64", intel: "x64"

  version "0.19.0"
  sha256 arm:   "213e5d6dfa01bd7a2118792ce5e5a55c0501bda6cbc9395d1c7f8c9c39e68d59",
         intel: "120f8ba4c7ebfb2ead6fd8f218cdbd465e1417722a146672d245588e7fe9276a"

  url "https://github.com/hamedghaderi/review/releases/download/v#{version}/Review-mac-#{arch}.dmg"
  name "Review"
  desc "Local desktop code review for Git branches"
  homepage "https://github.com/hamedghaderi/review"

  depends_on macos: :ventura

  app "Review.app"

  zap trash: [
    "~/Library/Application Support/Review",
    "~/Library/Preferences/com.hamedghaderi.review.plist",
  ]

  caveats <<~EOS
    Review is not notarized by Apple yet, so macOS blocks the first open with
    "Apple could not verify Review is free of malware". To allow it, run:

      xattr -dr com.apple.quarantine #{appdir}/Review.app

    Or try to open it once, then go to System Settings > Privacy & Security
    and click "Open Anyway" next to "Review was blocked". Only the first open
    needs this.
  EOS
end
