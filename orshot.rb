require "language/node"

class Orshot < Formula
  desc "CLI for Orshot - Automated Image Generation"
  homepage "https://orshot.com"
  url "https://registry.npmjs.org/orshot-cli/-/orshot-cli-2.0.0.tgz"
  sha256 "5575a5720f8f9c3b05cc546d6964ac7338aaf1378b4fae385bc592d940694eb2"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "Usage: orshot [options] [command]", shell_output("#{bin}/orshot --help")
  end
end
