# Generated from signed release-manifest.json (v1.2.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-base-1.2.0-darwin-aarch64.tar.gz"
      sha256 "1f178454611e209d4d4c4f5df84668ae5b810fa7e4afedcc71938660e2764e3b"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-cli-1.2.0-darwin-aarch64.tar.gz"
        sha256 "7bf34d16c9468e8a80979b0aaebd633f45b2925a28131106d20519b5147cb173"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-mcp-1.2.0-darwin-aarch64.tar.gz"
        sha256 "f4a2cbe7f6b4f1537436c07435eaf8920b964ff7b1cfc6ec44957eec6ca46ad6"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-index-1.2.0-darwin-aarch64.tar.gz"
        sha256 "af4e2e6048ddbb806e13e4127624729d62040e0a51c998626bfed77453e81021"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-auth-1.2.0-darwin-aarch64.tar.gz"
        sha256 "22e50feaef5da9a5ca0cfe5328e091449326cc035bc2041ab4ae37d5da928973"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-base-1.2.0-linux-aarch64.tar.gz"
      sha256 "c8f00da44a09e1ebddc072148e1b48dec8494525db6ff9e7fd00afb88aeba53e"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-cli-1.2.0-linux-aarch64.tar.gz"
        sha256 "5491a59ef15dfe8ca3839dd636f314f59bf2bee6cbed3c8e0e7b10d69aa3fff5"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-mcp-1.2.0-linux-aarch64.tar.gz"
        sha256 "16af44a0c7168a7f5c694babd10c89ad1d0372b7fa4c9727e703085f253204d8"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-index-1.2.0-linux-aarch64.tar.gz"
        sha256 "ed43b8bd3da2f42d43f9369e24546679cc75f360ca6169094211781b95b8a17c"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-auth-1.2.0-linux-aarch64.tar.gz"
        sha256 "a0b8cdad7f0806459d4ba51a11ef095a9372368ebc03b07978251461b52e1320"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-base-1.2.0-linux-x86_64.tar.gz"
      sha256 "7dde65650f075e3baa51dfd93e8b3197e8e57d8f29863b00d0dad46b68a551be"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-cli-1.2.0-linux-x86_64.tar.gz"
        sha256 "8c64b018ea9409779b695d1105d51ef9e335a63b7e48a75fa1dccc4e3d894edf"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-mcp-1.2.0-linux-x86_64.tar.gz"
        sha256 "872229fbcee276b604636f157fbb6d2389c2abfdcd6623c5069a95095b3605e5"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-index-1.2.0-linux-x86_64.tar.gz"
        sha256 "98a41378833138d0d64f307d08d6f63820af6d30e29dc7a7791da82f6d5bc0ec"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.0/zeta4g-auth-1.2.0-linux-x86_64.tar.gz"
        sha256 "53cb92ed33609df2d34740bf77d46e77b658efa98fde214f745515445b1594b3"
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
