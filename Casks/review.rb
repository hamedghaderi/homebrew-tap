cask "review" do
  arch arm: "arm64", intel: "x64"

  version "0.17.0"
  sha256 arm:   "a755b5ae814ff97581b711d18726fc32637e797b8637fd1ad9817118703a5295",
         intel: "0aafa9fc8fa5d2bf425f6cc61e0920bf4ab0730fafcdd56f4ec1aa0e0f6d8e85"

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
