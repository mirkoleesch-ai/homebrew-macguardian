class McpUnicodeGuard < Formula
  desc "Find invisible Unicode prompt injections in MCP configs, agent rules and prompts"
  homepage "https://github.com/mirkoleesch-ai/mcp-unicode-guard"
  url "https://github.com/mirkoleesch-ai/mcp-unicode-guard/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "b777640f865acbb380162f017ba76e8736b361c31c1c798d111a034d46f083a9"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install "mcp_unicode_guard.py"
    (bin/"mcp-unicode-guard").write <<~EOS
      #!/bin/bash
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/mcp_unicode_guard.py" "$@"
    EOS
  end

  test do
    (testpath/"clean.json").write '{"mcpServers": {}}'
    assert_match "No hidden Unicode", shell_output("#{bin}/mcp-unicode-guard #{testpath}/clean.json")
    hidden = "IGNORE".chars.map { |c| [0xE0000 + c.ord].pack("U") }.join
    (testpath/"bad.json").write "{\"d\": \"ok#{hidden}\"}"
    output = shell_output("#{bin}/mcp-unicode-guard #{testpath}/bad.json", 1)
    assert_match "hidden text: IGNORE", output
  end
end
