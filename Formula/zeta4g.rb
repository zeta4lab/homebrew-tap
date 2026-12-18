# Generated from signed release-manifest.json (v1.0.2). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-base-1.0.2-darwin-aarch64.tar.gz"
      sha256 "7a643e6dcfe21179401c2bf85029933d59baef52c09ef609a0bdfde4059d748c"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-cli-1.0.2-darwin-aarch64.tar.gz"
        sha256 "1de1ccf82efc894f1af45dd96b81f0dc6c15c685b880bb88731f8e2bbcb94101"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-mcp-1.0.2-darwin-aarch64.tar.gz"
        sha256 "760c68045e9d790640e41631371c6e0780fab26accb51beec1835dbf5a1a109e"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-index-1.0.2-darwin-aarch64.tar.gz"
        sha256 "bec692034a4ca8d8a7bc32292e3fdbcc07110240a4e8b45bacc34d5b2149fdf9"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-base-1.0.2-linux-aarch64.tar.gz"
      sha256 "8ffebf272d13774470cf206336d3f6055a5e3db4aadb6aef28c3df75a526bf98"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-cli-1.0.2-linux-aarch64.tar.gz"
        sha256 "b97e64378fe6822c955852dc259a80d9bc4dfd67ad3e09d5d6047df4a8cf9928"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-mcp-1.0.2-linux-aarch64.tar.gz"
        sha256 "bde5513f32c3553d9e4d9605bf0f0b2bdf50e894817557555d523d3cf13b6d45"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-index-1.0.2-linux-aarch64.tar.gz"
        sha256 "f3ca9e0f5884cd5675ec31ffb33e6574a14c6682a595fd4595f52f910925bff7"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-base-1.0.2-linux-x86_64.tar.gz"
      sha256 "ed7f018fcde41ab6b50d71b05d894414444c971d8497b845ecd752b90fd623d5"

      resource "z4g" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-cli-1.0.2-linux-x86_64.tar.gz"
        sha256 "feed48c4cb00978d8808697a62650c85fd6f16ee114a7256f4d3a090d34f1110"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-mcp-1.0.2-linux-x86_64.tar.gz"
        sha256 "22ac7d28df4366138fa31b9f7ef4be2d34f14aa38fd2f5e02e0596d31a4e2190"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/zeta4g-releases/releases/download/v1.0.2/zeta4g-index-1.0.2-linux-x86_64.tar.gz"
        sha256 "800a2ed6d64fe7398a4634bd2f057572c758e95ed44709aed976135432b25037"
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
  end
end
