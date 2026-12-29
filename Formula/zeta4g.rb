# Generated from signed release-manifest.json (v1.8.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-base-1.8.0-darwin-aarch64.tar.gz"
      sha256 "88b55697fc6f4d89794c397daa8be5ba13928f16686a52010c5f75075d48c153"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-cli-1.8.0-darwin-aarch64.tar.gz"
        sha256 "58daad59efb1aeedf76b40f60d75d4d8da6ef2133ab4ea0071fb9fa04761fa63"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-mcp-1.8.0-darwin-aarch64.tar.gz"
        sha256 "2313203ecbedd9d7684f54ef9b3ed04a8fdf0d795487d48b1481397ef438f16a"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-index-1.8.0-darwin-aarch64.tar.gz"
        sha256 "8ad98973a82f3ed0b9da0920612a687d5c183c33f57e0d863c4c101cacfd2e33"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-auth-1.8.0-darwin-aarch64.tar.gz"
        sha256 "066fbc7261d5b0183100e8899e6045253d714efe2571b7c198961a172eb733d6"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-base-1.8.0-linux-aarch64.tar.gz"
      sha256 "965738244d6e51a2c931e0aad639cf6eee103b6726303deafd5c2ad73f9e438e"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-cli-1.8.0-linux-aarch64.tar.gz"
        sha256 "a60be6bc5258a80c2b84922e01ebd1fb9ad22878e89a0e42e5ea6a2fdbbd1494"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-mcp-1.8.0-linux-aarch64.tar.gz"
        sha256 "9306f88680e079e15d4116f822820b75364a4a38f381d4ba3307a3778e26f8eb"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-index-1.8.0-linux-aarch64.tar.gz"
        sha256 "7a09b25809aee20e0e25c6c5bc48c13d3f591938b92554dfb034521a77a1def7"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-auth-1.8.0-linux-aarch64.tar.gz"
        sha256 "2fee960f0b96b2899d0b2f9c659a649457821833df377b5a83da034570330b30"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-base-1.8.0-linux-x86_64.tar.gz"
      sha256 "83bb205a312f703f0dc0cfeee00a3e2bbccc5192956518731330ab383049b3f1"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-cli-1.8.0-linux-x86_64.tar.gz"
        sha256 "d8f7c8bbdc6d34f57e07cc4ef0cbb62ab347cea590418fd9652ce767eaf1d9df"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-mcp-1.8.0-linux-x86_64.tar.gz"
        sha256 "2c41b06826ffb80c13c4209f812d2fbf8be1e16ec9fd3a0c6f7a5ddeeea1e64b"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-index-1.8.0-linux-x86_64.tar.gz"
        sha256 "ce891b05560d7f7937176ee9af0b52f782d7addb3af5f2e72ce5fe180fb8d09a"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.8.0/zeta4g-auth-1.8.0-linux-x86_64.tar.gz"
        sha256 "763106c55f567d1390914b34485edc92966f272123d794855dc8255f801fa1ef"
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
