class Otto < Formula
  desc "Otto Second Brain in the terminal: notes, tasks and shared texts"
  homepage "https://secondbrain.webevolui.com/cli.html"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://secondbrain.webevolui.com/cli/v0.1.2/otto-darwin-arm64"
      sha256 "1c9151f77b9d106e8dd8399d3f51260d49d9a0eb440ddd1cc764560d0aa0525b"
    end
    on_intel do
      url "https://secondbrain.webevolui.com/cli/v0.1.2/otto-darwin-amd64"
      sha256 "1c74445db77811c58f9df617ce104242861c38f701fd840ed56a36487d571adf"
    end
  end

  on_linux do
    on_arm do
      url "https://secondbrain.webevolui.com/cli/v0.1.2/otto-linux-arm64"
      sha256 "c67eab3eb15055c2594266f54cd07ea871e86ee64a836b3b58158a93b2ae7f76"
    end
    on_intel do
      url "https://secondbrain.webevolui.com/cli/v0.1.2/otto-linux-amd64"
      sha256 "8cd06d1821bbdd5de57b25faa60b62965f0605603a8002b33015dcd9c21af6a0"
    end
  end

  def install
    bin.install Dir["otto-*"].first => "otto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/otto version")
  end
end
