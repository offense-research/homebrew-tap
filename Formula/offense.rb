class Offense < Formula
  desc "Offense CLI and MCP server for GitHub App PR security reviews, local diff checks, and code graph"
  homepage "https://offense.sh"
  url "https://app.offense.sh/offense-cli-0.1.4.tgz"
  sha256 "f2d4d764286f4099f4824769081c69619538e9590ff07689f180e5b004670ffa"
  version "0.1.4"

  depends_on "node"

  resource "offense-mcp" do
    url "https://app.offense.sh/offense-mcp-0.2.8.tgz"
    sha256 "5c0e577d94058d1ba278bf4391e389accfc472fa522530e9c160948f99060713"
  end

  def install
    system "npm", "install", *std_npm_args
    resource("offense-mcp").stage do
      system "npm", "install", "--prefix", libexec, "--omit=dev", "."
    end
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  def caveats
    <<~EOS
      Offense CLI and MCP server (offense-mcp) are installed!
      Next steps:
        1. offense login
        2. offense init         # Registers lean 16-tool offense-mcp, git hook & agent skills
        3. offense status       # Verify setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offense --version")
  end
end