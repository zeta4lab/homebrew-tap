# Generated from signed release-manifest.json (v1.7.1). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-base-1.7.1-darwin-aarch64.tar.gz"
      sha256 "d550cfe769c1c3ad22a814e3b4eaa947c561f9de6bdbf59d63862b6128398042"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-cli-1.7.1-darwin-aarch64.tar.gz"
        sha256 "9adb6e957d08bf83c7f75aa5213b337e7ac93a32cc5249cb98a454565e3a85ab"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-mcp-1.7.1-darwin-aarch64.tar.gz"
        sha256 "113f751d92289acfa33e78cc95c78f38a2d2fca1f2e29757b3a8e0e0c8acd6b5"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-index-1.7.1-darwin-aarch64.tar.gz"
        sha256 "32460766993cfe45eeffa5a0a19b3cc90a15700bc4429094e04dbd8fb85d8d24"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-auth-1.7.1-darwin-aarch64.tar.gz"
        sha256 "cb58d581c6401da1008c30936aa1c86c1101dd1338ebf7363431809fdffa9171"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-base-1.7.1-linux-aarch64.tar.gz"
      sha256 "0c6c49ff2ad5057c6ee49bc20c5b203c56a20a9276a50e680fcc2256d99fd1b9"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-cli-1.7.1-linux-aarch64.tar.gz"
        sha256 "2f05057cfdebee79e278b4a2340f9ff50e5857bf136ab5750625b8f0955cebfd"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-mcp-1.7.1-linux-aarch64.tar.gz"
        sha256 "483e892df4fcc98c6c47e0874a6e8d1f8a134eca20989d437f442c4088dbbe43"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-index-1.7.1-linux-aarch64.tar.gz"
        sha256 "d3d750ff352b56fe776c059b3c4c4e41a03e9113ee5ef4dbda89d0d5b970030c"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-auth-1.7.1-linux-aarch64.tar.gz"
        sha256 "e5c9aa1aa90709fc61d3dfecd187714a6e5eb40bae8b84d1b26af93a5cbb2864"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-base-1.7.1-linux-x86_64.tar.gz"
      sha256 "b8e4d7b89a069094d8f0b13df0dd1ba3581f99adf7ab781ff53cf1fecbe5de38"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-cli-1.7.1-linux-x86_64.tar.gz"
        sha256 "8ea8bfa3c73acdc664e3511454aeeb3414504c0cd05c34b25b7992c9ec1b99ac"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-mcp-1.7.1-linux-x86_64.tar.gz"
        sha256 "a0d48776d10f059c599f5663df7c6f40410eacb502a328d47f288c84464ca063"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-index-1.7.1-linux-x86_64.tar.gz"
        sha256 "217c0919453da3703b915146f12ea2abaf0ea161a48ae5ce8e0c5d6f724f5068"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.7.1/zeta4g-auth-1.7.1-linux-x86_64.tar.gz"
        sha256 "00adf707efa19cc5b495898bf149ad6e092db7ad69a6cbdda7b4c906b7b9e141"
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
