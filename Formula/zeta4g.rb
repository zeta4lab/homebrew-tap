# Generated from signed release-manifest.json (v0.38.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-base-0.38.0-darwin-aarch64.tar.gz"
      sha256 "ddaba5b72cda7250cda8e6101b0da8d1e6b9e4d1cfac7bc7822a73d10d1395f7"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-cli-0.38.0-darwin-aarch64.tar.gz"
        sha256 "eb556d4e5571c0de8b2975a3daf183c9ccafbdd10a0046dd5e39a29b3a995b04"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-mcp-0.38.0-darwin-aarch64.tar.gz"
        sha256 "61a6171094b6b6c7cd07adec8e04c238b925b3100a0fa093168781b182e5e216"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-index-0.38.0-darwin-aarch64.tar.gz"
        sha256 "fe2b2806076f1172ff23d2ce53165fb74e7865289e61eaefaeb9ab99e2621983"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-base-0.38.0-linux-aarch64.tar.gz"
      sha256 "3b01b4c2f6871859ba62890f2bddc196fa1448ff0231282994e8397def164589"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-cli-0.38.0-linux-aarch64.tar.gz"
        sha256 "9dbbcdf2c18444387b2810fca93005573995019479bec4079678043b7b6a3fee"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-mcp-0.38.0-linux-aarch64.tar.gz"
        sha256 "b3e57945352d6587dcf0eab59c9d30927e200a54cdda7c3083b24391bec1d048"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-index-0.38.0-linux-aarch64.tar.gz"
        sha256 "ed3aba51d034bf765b3d3f323613fb14bc10133e0420c5fb1ab9ff08223a513b"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-base-0.38.0-linux-x86_64.tar.gz"
      sha256 "457fd726273d9747bb3f5bfc4aaca336067445edc4b41ea1c3d0be737c102181"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-cli-0.38.0-linux-x86_64.tar.gz"
        sha256 "113212279df95483868ea7635ebb1dc08de7b13f58607cbd8a8666dc39539a48"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-mcp-0.38.0-linux-x86_64.tar.gz"
        sha256 "3a69ed4c4940fa1098fbe230a9f33ef111d6608c35154af4fe3a83fbeea87f65"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v0.38.0/zeta4g-index-0.38.0-linux-x86_64.tar.gz"
        sha256 "48dd1638c0ec97b85030494383fdfd01e4cf88be1f1aada1f3d0ff36ff026c4d"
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
