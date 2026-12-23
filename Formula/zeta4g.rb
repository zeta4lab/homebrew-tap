# Generated from signed release-manifest.json (v1.3.1). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-base-1.3.1-darwin-aarch64.tar.gz"
      sha256 "549246cb2d392797b6d5452e0625194051562779f5b700f0381500d0ae15a011"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-cli-1.3.1-darwin-aarch64.tar.gz"
        sha256 "0b7dd9828894d1da2c54b2ff9dc0c0c6862c6c11d4eebc4e8ad211fad8dd7e15"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-mcp-1.3.1-darwin-aarch64.tar.gz"
        sha256 "6135ca681ae158f8ff91dd0be1bde1081f0f1d605a9a60f2fb476a4e84aa1216"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-index-1.3.1-darwin-aarch64.tar.gz"
        sha256 "51938a26a8c7526414513cb4da48264d53baeba54a9ee88372286e7478a5bf37"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-auth-1.3.1-darwin-aarch64.tar.gz"
        sha256 "d9ef7996639233f3464a9b4bdb0838529ce9e6f4646e21eb43ea8adc44a281a7"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-base-1.3.1-linux-aarch64.tar.gz"
      sha256 "8a5cb62fb5147e1689c6f58c80b3bcd00c156ba420da30601a63dd99a200b346"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-cli-1.3.1-linux-aarch64.tar.gz"
        sha256 "8ea797307d04c0406be77392d249b38ed68579bbf2c508f1d13309b036075420"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-mcp-1.3.1-linux-aarch64.tar.gz"
        sha256 "5d239e04d94d0ec6339d1d47a0f1ca30545f405563b098b73eb06ef455e7a818"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-index-1.3.1-linux-aarch64.tar.gz"
        sha256 "917974c9fb1e07bed1144f6532628abf137fcc1c3ac9a8f62417f76db481083f"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-auth-1.3.1-linux-aarch64.tar.gz"
        sha256 "03f6836456e7e1a0b56d3a2bc64989b73887bdea6f36d88418d2842c30f37ca6"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-base-1.3.1-linux-x86_64.tar.gz"
      sha256 "cce0e20967ccecd271397524e53005c08a258e328f5b5b23975400078aef8a08"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-cli-1.3.1-linux-x86_64.tar.gz"
        sha256 "d18a0a349954b8b8d508109ed5e50406337bf0f2e119b5971e8c55832307047d"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-mcp-1.3.1-linux-x86_64.tar.gz"
        sha256 "9aecc2c7c085203bde0edc4f71f69de91cd14eb7d321079c1cc377cd8c996a30"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-index-1.3.1-linux-x86_64.tar.gz"
        sha256 "d058c3ab365b4ee4e332e0b49f11169bebfcd3f76274e7dfe071332ed0cf8979"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.1/zeta4g-auth-1.3.1-linux-x86_64.tar.gz"
        sha256 "72a15a8181bc1b1e1298380ba85a97103caf9152769ffe269cc3b6af402de176"
      end
    end
  end

  def install
    (libexec/"zeta4g-brew-home").write "1"
    bin.install "bin/zeta4gd"
    doc.install Dir["docs/*"]
    doc.install "README.md" if File.exist?("README.md")

    resource("z4g").stage do
      bin.install "bin/z4g"
      (doc/"cli").install Dir["docs/*"]
    end

    resource("zeta4g-mcp").stage do
      bin.install "bin/zeta4g-mcp"
      (doc/"mcp").install Dir["docs/*"]
    end

    resource("zeta4g-index").stage do
      bin.install "bin/zeta4g-index"
      (doc/"index").install Dir["docs/*"]
    end

    resource("zeta4g-auth").stage do
      bin.install "bin/zeta4g-auth"
      (doc/"auth").install Dir["docs/*"]
    end
  end

  post_install_steps do
    mkdir_p "zeta4g", base: :var
    mkdir_p "log/zeta4g", base: :var
    set_permissions "zeta4g", "0700", base: :var, recursive: false
    set_permissions "log/zeta4g", "0700", base: :var, recursive: false
  end

  service do
    run [
      opt_bin/"zeta4gd",
      "--config-dir",
      var/"zeta4g/config",
      "--data-dir",
      var/"zeta4g/databases",
      "--log-dir",
      var/"log/zeta4g",
    ]
    environment_variables ZETA4G_HOME: var/"zeta4g"
    keep_alive true
    working_dir var/"zeta4g"
    log_path var/"log/zeta4g/stdout.log"
    error_log_path var/"log/zeta4g/stderr.log"
  end

  def caveats
    <<~EOS
      Base v2 enrollment requires email verification. The server renews automatically.
      Keep existing internal v1 registrations in place.

      Local development quick start (preserves existing data):
        ZETA4G_HOME=#{var}/zeta4g z4g server init --edition base
        ZETA4G_HOME=#{var}/zeta4g z4g setup
        ZETA4G_HOME=#{var}/zeta4g z4g setup --status
        ZETA4G_HOME=#{var}/zeta4g zeta4gd --profile local-test --no-auth

      Background service (after configuring #{var}/zeta4g/config/server.toml):
        brew services start zeta4g

      MCP stdio bridge (local-test; spawned on demand by Claude Code / Codex / Antigravity):
        command: #{opt_bin}/zeta4g-mcp
        args:    ["--server-url", "http://127.0.0.1:9044", "--edition", "base", "--profile", "local-test", "--no-auth"]

      GraphRAG indexer (local corpus ingestion & query embedding):
        #{opt_bin}/zeta4g-index dir ./docs --pattern '*.md' --database zeta4g --index knowledge --mode graphrag
        #{opt_bin}/zeta4g-index reindex ./docs --strategy incremental --dry-run
        #{opt_bin}/zeta4g-index embed "search query" --json

      Review the server LICENSE included with this version.
      Registration is for your own use. Obtain separate written permission
      before offering third-party SaaS, hosting, managed or cloud services.
      The tap's Apache-2.0 license applies to the formula definitions.

      License and third-party notices are installed under:
        #{doc}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zeta4gd --version")
    assert_match version.to_s, shell_output("#{bin}/z4g --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-mcp --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-index --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-auth --version")
  end
end
