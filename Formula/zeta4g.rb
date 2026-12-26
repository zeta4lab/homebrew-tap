# Generated from signed release-manifest.json (v1.6.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-base-1.6.0-darwin-aarch64.tar.gz"
      sha256 "10a16c439a3d96b7493443509ad5631f401527d5ec1db73933c9ccad19de6ca9"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-cli-1.6.0-darwin-aarch64.tar.gz"
        sha256 "501d6fc5bbb95e216b4fbd054377a2fd0fe96ba28cc72f56d5c639140c516618"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-mcp-1.6.0-darwin-aarch64.tar.gz"
        sha256 "1a526b117fb7280d8218060ef899793c8937ca5daf04822194d6fa37024f8df6"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-index-1.6.0-darwin-aarch64.tar.gz"
        sha256 "35ae2d4290777a123eb6f0fcb65524e945c21d5d3525f391aa2235bcad535157"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-auth-1.6.0-darwin-aarch64.tar.gz"
        sha256 "46899601118d0031e1c8217742ed5bb3a1baa1a893ed6565b33a87c884b6deed"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-base-1.6.0-linux-aarch64.tar.gz"
      sha256 "a75dadf03a3d189c3dbb51139d3dbc222add6d2bf9200e0d39277aea4b2cbb4c"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-cli-1.6.0-linux-aarch64.tar.gz"
        sha256 "b70987470871a0ceb91dba317df1e7ca27e19b54c26c9008882e8c9fb528bf99"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-mcp-1.6.0-linux-aarch64.tar.gz"
        sha256 "e7200e809ed3de889663a989d11650ad650249be37957d312d36efb21d507d43"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-index-1.6.0-linux-aarch64.tar.gz"
        sha256 "97681da0f40e24f9f15ae55d9592c83ea66f69a3bec70a2242f938bab75f9ac9"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-auth-1.6.0-linux-aarch64.tar.gz"
        sha256 "17f68cfeaeae42feeecba6a5acd7c2502b6b3ddcbdbf2ee9bb6478ef4fe580b9"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-base-1.6.0-linux-x86_64.tar.gz"
      sha256 "7fd47e522bbaa6677dfa3b5622668e07b4aa89376e4d21db0b5e3bbaf75ff0cb"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-cli-1.6.0-linux-x86_64.tar.gz"
        sha256 "f7cc794bd0ecdbd9fe75560e4a0ea4d19d59ac88fe79210bc956e12b6f3ec7f5"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-mcp-1.6.0-linux-x86_64.tar.gz"
        sha256 "5f60d00b77f9c04df2727a33d56ba96292d75b57eca17d1b738d4a0f889529ec"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-index-1.6.0-linux-x86_64.tar.gz"
        sha256 "17fd72043918a1df5de650574869c90a5b1c29bc6908286ea4f82213def0ef4a"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.6.0/zeta4g-auth-1.6.0-linux-x86_64.tar.gz"
        sha256 "38cc0574162ae7158e5dcc45272ccc484e36ff463adb08e37590395b01bd423d"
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
