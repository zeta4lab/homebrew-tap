# Generated from signed release-manifest.json (v1.3.3). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-base-1.3.3-darwin-aarch64.tar.gz"
      sha256 "7abee30407a03ec43860ce8df62ac24a72efbf13ebc9b4535cff6b74de24a814"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-cli-1.3.3-darwin-aarch64.tar.gz"
        sha256 "1fae459e46c2d68ced1ccb2d505a01ee9c529056da96a7534faf8f649dfa92e7"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-mcp-1.3.3-darwin-aarch64.tar.gz"
        sha256 "8f344eefd9cc7158d78fd631b58c2d9706a8bc99b96e33fd222e08f13e6e35ae"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-index-1.3.3-darwin-aarch64.tar.gz"
        sha256 "477ac728d43cfcca2c70423419cb4c24329e503cf6ce14a5df548fa0ce6d43f8"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-auth-1.3.3-darwin-aarch64.tar.gz"
        sha256 "ac490c5c522b8447f244dcb93f3e23acbad36b722fecc5880e10f180831f24b4"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-base-1.3.3-linux-aarch64.tar.gz"
      sha256 "4d31986b628b54921772415914fd42f68fc2e8e850ddaadb3485a8c17d4968d2"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-cli-1.3.3-linux-aarch64.tar.gz"
        sha256 "78a771fa6d6a7c89ee0af15ad665d5f2ef62bd812d2533f7194a08cb487fce54"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-mcp-1.3.3-linux-aarch64.tar.gz"
        sha256 "2b1463dd5a59afc2723de13e2a12ab90b693a74504d4f7d72b1c32d92554ae21"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-index-1.3.3-linux-aarch64.tar.gz"
        sha256 "a933d5e66f8a13f2beb671c531e98a8de8c1fb3084c5c2fbe1928d95b09b8bb6"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-auth-1.3.3-linux-aarch64.tar.gz"
        sha256 "06d4ba87e297f605a866e6eadf76386fb313a3ebd022c3af670034e8b6e2e598"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-base-1.3.3-linux-x86_64.tar.gz"
      sha256 "86cb4d0e83f9424a36d29c20198e0b134aed37ef47ac6cc5e0fff2abe6e8dd0d"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-cli-1.3.3-linux-x86_64.tar.gz"
        sha256 "425fe0df2469fb41b3368d0ca10b56d944ae66aeade8987b356146798e2ac0e4"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-mcp-1.3.3-linux-x86_64.tar.gz"
        sha256 "4f45eae9071955c5164f42c3bce0cf83ab639cde64aacef36dd18bed5cc62d26"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-index-1.3.3-linux-x86_64.tar.gz"
        sha256 "227a2e5a930040b937c5528896a5eafd299fc92baba572f928c672812331a3fb"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.3/zeta4g-auth-1.3.3-linux-x86_64.tar.gz"
        sha256 "95477fbcf72980aaeca95b96d766b4544fbf39d38e3c0cc5a1d8d4611b652776"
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
