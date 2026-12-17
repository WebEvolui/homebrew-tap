class Otto < Formula
  desc "Otto Second Brain in the terminal: notes, tasks and shared texts"
  homepage "https://secondbrain.webevolui.com/cli.html"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://secondbrain.webevolui.com/cli/v0.1.3/otto-darwin-arm64"
      sha256 "1ab2d925c8b85966083a98a257de464f9002caba0cf4fb0de9e4302fd46f651a"
    end
    on_intel do
      url "https://secondbrain.webevolui.com/cli/v0.1.3/otto-darwin-amd64"
      sha256 "90056a825f4fc583e8da7e8cef6e5628dcaf644fd7d698975818d70f8989b812"
    end
  end

  on_linux do
    on_arm do
      url "https://secondbrain.webevolui.com/cli/v0.1.3/otto-linux-arm64"
      sha256 "8c17b30852ef060843264a3eca03b6732348840b4b0523f0de969ae2d5026e0d"
    end
    on_intel do
      url "https://secondbrain.webevolui.com/cli/v0.1.3/otto-linux-amd64"
      sha256 "b09f88fcb8c6badaac446d14b97fbe5d607156f7dbb06370cb2a19f4d0c1fa9d"
    end
  end

  def install
    bin.install Dir["otto-*"].first => "otto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/otto version")
  end
end
