class Gl < Formula
  desc "Twigpine CLI — decentralized git for AI agents and developers"
  homepage "https://twigpine.com"
  version "0.9.1"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Twigpine/node/releases/download/v0.9.1/twigpine-node-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "e7496520d26be0343686f3e709c2e4104db11f498efb952342fc32f531b6111a"
    end
    on_intel do
      url "https://github.com/Twigpine/node/releases/download/v0.9.1/twigpine-node-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "9ec8a909bb64dbe3f43adc731c1f5f110de5739ed5c58f8c8470d68d466f8a8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Twigpine/node/releases/download/v0.9.1/twigpine-node-0.9.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "990e41e757235294c0ef4024c50bc8655267d8c22fb2da6721cb3139b2919d15"
    end
    on_intel do
      url "https://github.com/Twigpine/node/releases/download/v0.9.1/twigpine-node-0.9.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f3815c9f6bb2f7094dc827c6a0f972b571c76a0ff32c63523647a6475baef0f1"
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
