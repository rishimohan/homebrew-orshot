class Orshot < Formula
  desc "Render Orshot image, PDF and video templates from the terminal or a coding agent"
  homepage "https://orshot.com/docs/cli"
  url "https://registry.npmjs.org/orshot-cli/-/orshot-cli-3.0.0.tgz"
  sha256 "b9149613886f513c9f0884635b3150db5d3edaa0ff14297437b1e382b2aa71c9"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orshot --version")
  end
end
