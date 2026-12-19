# Generated from signed release-manifest.json (v1.2.1). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-base-1.2.1-darwin-aarch64.tar.gz"
      sha256 "060cf43b12b110a0eb7e8063d4c543bae1a25337c9d83fe0fe3a96da861e1e79"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-cli-1.2.1-darwin-aarch64.tar.gz"
        sha256 "eb3b3e6fed98e5f7bab4bc3da98953fc0456289cea958a48ce940401c96c5e22"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-mcp-1.2.1-darwin-aarch64.tar.gz"
        sha256 "ab9ad8cc0570d2739e38b264a05e7c2ae0f2993318d21ad07f6fefd5f1bdc768"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-index-1.2.1-darwin-aarch64.tar.gz"
        sha256 "a4d9058526ffe6774632df9cc3764a6ca6ab27d26fd2ea44f2242a098b9b5ce8"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-auth-1.2.1-darwin-aarch64.tar.gz"
        sha256 "44f3663518fd52f5af5503c2e2ba3bd088a074c56baa6bfe680c9b7eff48638d"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-base-1.2.1-linux-aarch64.tar.gz"
      sha256 "5119e50e2655de7f6dca88a25d7f2c0dbdf8b28863d5e4ffd7b4db2c1200d616"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-cli-1.2.1-linux-aarch64.tar.gz"
        sha256 "331fafe8591cbad53b38b5e1833586db976e12dd9242cf9c2cbae6fdac4befca"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-mcp-1.2.1-linux-aarch64.tar.gz"
        sha256 "541615b10371d53868ecebd3c9cdf8b0b2cf580161de6cba7fef3d2e911a5dab"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-index-1.2.1-linux-aarch64.tar.gz"
        sha256 "3255ed4c1319e6e1c02291af1c2d4f3713e3b5f79b9d71a55ff1f86f74569702"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-auth-1.2.1-linux-aarch64.tar.gz"
        sha256 "7b4efb22a6fd1c2dadd856925a61a766ab8150816fae0643d0a27ac0b05ee479"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-base-1.2.1-linux-x86_64.tar.gz"
      sha256 "ba67557dcbf7094ee1098c5bc48effd1fe9b7fad88fbe78174c98c9ecd34794e"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-cli-1.2.1-linux-x86_64.tar.gz"
        sha256 "1a6cb44f76cdb38bfc50d91933fff5bfbf063fea50611dd2145834b3e0eecd0f"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-mcp-1.2.1-linux-x86_64.tar.gz"
        sha256 "02b60fa1d40866c52144deb94cd75e13a464b123ce5b186050455e0d67ef93c3"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-index-1.2.1-linux-x86_64.tar.gz"
        sha256 "6177ec1634d643d9ffdeb8e1256732124146a57cc889dceee77c873110526590"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.2.1/zeta4g-auth-1.2.1-linux-x86_64.tar.gz"
        sha256 "888a3febb28af03869f81ad57ed1f1b4f7506573d94f72bfdef1951d68fe75d9"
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
