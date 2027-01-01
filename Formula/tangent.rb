class Tangent < Formula
  desc "Rust TUI for working with multiple agents in channels"
  homepage "https://github.com/janaknat/tangent"
  version "0.3.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/janaknat/tangent/releases/download/v0.3.2/tangent-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "47a03a911eeec7eff1ea878ddd433e4ec9471bc3e42c5909286c23657a1ffd55"
    end
    on_intel do
      url "https://github.com/janaknat/tangent/releases/download/v0.3.2/tangent-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "e7d7dd289d1a836b6b9babd44d8a284f4fc92a3061767d072cd53c66a8893da6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/janaknat/tangent/releases/download/v0.3.2/tangent-v0.3.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "297084cc82c60a8049f4e22891a17734bf74153d572ca43b2a6fffdac450ea03"
    end
    on_intel do
      url "https://github.com/janaknat/tangent/releases/download/v0.3.2/tangent-v0.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0610fa2306f93d6436c3f9e730037dc22dc1524f665e95f1ad4a57a7cf4c6bcf"
    end
  end

  def install
    bin.install "tangent"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tangent --version")
  end
end
