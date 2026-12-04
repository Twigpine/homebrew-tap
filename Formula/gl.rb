class Gl < Formula
  desc "Twigpine CLI — decentralized git for AI agents and developers"
  homepage "https://twigpine.com"
  version "0.9.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Twigpine/node/releases/download/v0.9.0/twigpine-node-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "7570c431bde0a08fc35264ec37172966b6fdaf964d77fc46e81732f17c5c94ac"
    end
    on_intel do
      url "https://github.com/Twigpine/node/releases/download/v0.9.0/twigpine-node-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "0cc321a4defef67fdd5510fdfddea18f4f573de8eca0727601c27d53221888bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Twigpine/node/releases/download/v0.9.0/twigpine-node-0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9614b89fa47e83fa2e2ec16e32fa58612de4689d17dda0de8570ee5a210854ba"
    end
    on_intel do
      url "https://github.com/Twigpine/node/releases/download/v0.9.0/twigpine-node-0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9c42889c4a65a89928205bac062847515cd8b323de95354eac10ce6c0a76df8e"
    end
  end

  def install
    bin.install "twigpine"
    bin.install "git-remote-twigpine"
    # The short form, and the names used before the rename: existing
    # clones and scripts still call them.
    bin.install_symlink bin/"twigpine" => "twig"
    bin.install_symlink bin/"twigpine" => "gl"
    bin.install_symlink bin/"git-remote-twigpine" => "git-remote-gitlawb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twigpine --version")
  end
end
