class Tangent < Formula
  desc "Rust TUI for working with multiple agents in channels"
  homepage "https://github.com/janaknat/tangent"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/janaknat/tangent/releases/download/v0.2.0/tangent-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "71625b755873dbb64cd4ebab25e4bfb1f55bfe99c3e3e9b900e8a655610d11b4"
    end
    on_intel do
      url "https://github.com/janaknat/tangent/releases/download/v0.2.0/tangent-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "561e4116f91b20b77b5301fccf4884888201bdee3f2c1968f09fe53ce69c8e60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/janaknat/tangent/releases/download/v0.2.0/tangent-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0eb23b1132f7c5869a826a746a03849ec8201559eda528375fe600089416bc0"
    end
    on_intel do
      url "https://github.com/janaknat/tangent/releases/download/v0.2.0/tangent-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a3b1bd521a56e7cd3884ab3d8888f30119935280fdb7c0db6dc4f0002747fe16"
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
