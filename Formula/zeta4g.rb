# Generated from signed release-manifest.json (v1.9.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-base-1.9.0-darwin-aarch64.tar.gz"
      sha256 "2df15f0fb9324a1b3a59826c34db74a7b0f73ea968ee113ae8cfb0ff1916e43a"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-cli-1.9.0-darwin-aarch64.tar.gz"
        sha256 "a4a8f491cbb08396f5a817e0f63522d306a5aed0d36688d0f27ccee1e27c66c5"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-mcp-1.9.0-darwin-aarch64.tar.gz"
        sha256 "86449edbadb488be9498ae15fc0fe61937b2358f6cd4ae83d4bb6a8aa556b8e9"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-index-1.9.0-darwin-aarch64.tar.gz"
        sha256 "3bd3a478862911f311dcc678faa5189906a23362c49bc2b22fceb646ba4b1a95"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-auth-1.9.0-darwin-aarch64.tar.gz"
        sha256 "8611ec368315c151a2ee4f81e6b12c229a14cc7c6e467d516d3b565cf9855ca6"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-base-1.9.0-linux-aarch64.tar.gz"
      sha256 "cb7f02efb45d6084a457ca54ea5a0ec978372c98178e182f2d3e5a9127535f12"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-cli-1.9.0-linux-aarch64.tar.gz"
        sha256 "bdc055f9c58523ef6aa73136f0106bef12837ffdc9d6947a14a230eade3de32c"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-mcp-1.9.0-linux-aarch64.tar.gz"
        sha256 "e000733dcbac5412ec321071617f1d3bd09a89e2f26dcfc78c4ede7e6ffc58e4"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-index-1.9.0-linux-aarch64.tar.gz"
        sha256 "cc0d79d5b8bd68456514de2cb910265be1b4dbb65a925d289f711411e9a1b4f7"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-auth-1.9.0-linux-aarch64.tar.gz"
        sha256 "19d3ca7ac9da1f829a2b490c5e087088702a67e416ecb4327c123d31d8ff655f"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-base-1.9.0-linux-x86_64.tar.gz"
      sha256 "3f3bc730b7122129aadc26c7101c1f0cff30e4d239d6e446165696bbed2038ee"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-cli-1.9.0-linux-x86_64.tar.gz"
        sha256 "28ee6e1bff46d6b955df96a9c74d09f2de2bc7f707e14b31e731df30f28c0ecb"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-mcp-1.9.0-linux-x86_64.tar.gz"
        sha256 "169ca3768ebacbd867a2a2be88c665db3dc73855da6bbd728c699f0f970daab2"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-index-1.9.0-linux-x86_64.tar.gz"
        sha256 "76791344f919fbda9850257f5c1cda8ac7ab8d4e0fa2ec28c29f0e71fbff9988"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.0/zeta4g-auth-1.9.0-linux-x86_64.tar.gz"
        sha256 "51273f5c29d991efc1c94cf139fdbaccc0667c0610b21b49ad533c19c12ebfe0"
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
