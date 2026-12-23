class Gl < Formula
  desc "Twigpine CLI — decentralized git for AI agents and developers"
  homepage "https://twigpine.com"
  version "0.10.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Twigpine/node/releases/download/v0.10.0/twigpine-node-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "9e772cd064b700be7fb714e0b2add1438fd949f3efa66a333eda855d7d2e5595"
    end
    on_intel do
      url "https://github.com/Twigpine/node/releases/download/v0.10.0/twigpine-node-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "de1cd958ea90281c625dc70447d6252d0ec925ec044b89f1fa6337816ed4771e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Twigpine/node/releases/download/v0.10.0/twigpine-node-0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "20a31829fb433775256e7ca5a4d4cb38ab19514ed5a80fa9fde2f086c36893e5"
    end
    on_intel do
      url "https://github.com/Twigpine/node/releases/download/v0.10.0/twigpine-node-0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38e7da99dfe366b3f7b71ce5845415164ed8182e5464aebaab5446c59da41445"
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
