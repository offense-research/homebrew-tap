class Offense < Formula
  desc "Offense CLI and MCP server for GitHub App PR security reviews, local diff checks, and code graph"
  homepage "https://offense.sh"
  url "https://app.offense.sh/offense-cli-0.1.5.tgz"
  sha256 "4e9157687500fe13aaa2ae66372b9ac2c92949e464809eac94736372f7293c52"
  version "0.1.5"

  depends_on "node"

  resource "offense-mcp" do
    url "https://app.offense.sh/offense-mcp-0.2.9.tgz"
    sha256 "f17ef35d711a5be21b3fd216ac59c18d62d45641864f7bc133da4635608e027b"
  end

  def install
    ENV.prepend_path "PATH", Formula["node"].opt_bin
    (libexec/"cli").install Dir["*"]
    resource("offense-mcp").stage do
      (libexec/"mcp").install Dir["*"]
    end
    cd libexec/"mcp" do
      system Formula["node"].opt_bin/"npm", "install", "--omit=dev", "--no-audit", "--no-fund"
    end
    chmod 0755, libexec/"cli/src/index.mjs"
    chmod 0755, libexec/"mcp/src/index.mjs"
    (bin/"offense").write_env_script libexec/"cli/src/index.mjs", PATH: "#{Formula["node"].opt_bin}:/Users/i313/.gemini/antigravity-cli/bin:/Users/i313/.local/bin:/opt/homebrew/bin:/Users/i313/.local/bin:/usr/local/opt/curl/bin:/Users/i313/.bun/bin:/Users/i313/.antigravity/antigravity/bin:/Users/i313/.cartesia/bin:/Users/i313/fvm/default/bin:/Users/i313/.qlty/bin:/Users/i313/.rbenv/shims:/Users/i313/.codeium/windsurf/bin:/opt/homebrew/opt/openjdk/bin:/usr/local/opt/openjdk@17/bin:/opt/homebrew/bin:/Users/i313/bin:/Users/i313/.local/bin:/usr/local/bin:/Users/i313/.local/bin:/Users/i313/.local/share/solana/install/active_release/bin:/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin:/pkg/env/global/bin:/Library/Apple/usr/bin:/usr/local/go/bin:/opt/homebrew/bin:/Users/i313/.cargo/bin:/Users/i313/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS:/Users/i313/.foundry/bin:/opt/homebrew/opt/fzf/bin:/Users/i313/.pub-cache/bin:/Users/i313/.foundry/bin"
    (bin/"offense-mcp").write_env_script libexec/"mcp/src/index.mjs", PATH: "#{Formula["node"].opt_bin}:/Users/i313/.gemini/antigravity-cli/bin:/Users/i313/.local/bin:/opt/homebrew/bin:/Users/i313/.local/bin:/usr/local/opt/curl/bin:/Users/i313/.bun/bin:/Users/i313/.antigravity/antigravity/bin:/Users/i313/.cartesia/bin:/Users/i313/fvm/default/bin:/Users/i313/.qlty/bin:/Users/i313/.rbenv/shims:/Users/i313/.codeium/windsurf/bin:/opt/homebrew/opt/openjdk/bin:/usr/local/opt/openjdk@17/bin:/opt/homebrew/bin:/Users/i313/bin:/Users/i313/.local/bin:/usr/local/bin:/Users/i313/.local/bin:/Users/i313/.local/share/solana/install/active_release/bin:/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin:/pkg/env/global/bin:/Library/Apple/usr/bin:/usr/local/go/bin:/opt/homebrew/bin:/Users/i313/.cargo/bin:/Users/i313/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS:/Users/i313/.foundry/bin:/opt/homebrew/opt/fzf/bin:/Users/i313/.pub-cache/bin:/Users/i313/.foundry/bin"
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