# Generated from signed release-manifest.json (v0.40.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-base-0.40.0-darwin-aarch64.tar.gz"
      sha256 "28ab0d10276917308b8598c488b4a392cdea36d034e0dccadb743e42b7ca9b6c"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-cli-0.40.0-darwin-aarch64.tar.gz"
        sha256 "668287454c0e151310d27b4a3d068ea49520b3f5d6e2d65f472262884c8527a3"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-mcp-0.40.0-darwin-aarch64.tar.gz"
        sha256 "bf220da3607a09c3ea3b84ec54861943c8b2745deaa5c5d30e6386f4bb6d6a01"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-index-0.40.0-darwin-aarch64.tar.gz"
        sha256 "ae1f4157f75cec0db31528bcc55d6936bfab261bf7894d9ccb5f93e97e0b65c7"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-base-0.40.0-linux-aarch64.tar.gz"
      sha256 "a1dd0e8532f64be5f9bb474ca2b6820b2cb6c6edc6a487d84dac257fb3d011c1"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-cli-0.40.0-linux-aarch64.tar.gz"
        sha256 "b9de4227acdcffd6716ace62fb7f1131972585a2d5ef501c0c0a1fcfb6d68660"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-mcp-0.40.0-linux-aarch64.tar.gz"
        sha256 "036ef291145d7c33a3a892c6b9075e740e97986e9117d766eaa4300a0fc476ee"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-index-0.40.0-linux-aarch64.tar.gz"
        sha256 "424043599c72f631aca6611ba40a6ec2a31189a6a70e5b51cf2babddea387871"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-base-0.40.0-linux-x86_64.tar.gz"
      sha256 "b1d58a38ec1b8004adef42800f414f470567b20daca5fa37e421bb5873c1e77e"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-cli-0.40.0-linux-x86_64.tar.gz"
        sha256 "0644631faeb87b512d70d43a62d9aea39e19779f5e1d2a04c0f59e84dce8241f"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-mcp-0.40.0-linux-x86_64.tar.gz"
        sha256 "5765561e7f30583abe1b1d93e6e4480619319c934b7c066194c5e5228c5af4d5"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.40.0/zeta4g-index-0.40.0-linux-x86_64.tar.gz"
        sha256 "7229b18000a5ce48e23b2ee8d21ca70bd8609ae532b3d52a5dea42017ddb166f"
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

      License and third-party notices are installed under:
        #{doc}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zeta4gd --version")
    assert_match version.to_s, shell_output("#{bin}/z4g --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-mcp --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-index --version")
  end
end
