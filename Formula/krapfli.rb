# typed: strict
# frozen_string_literal: true

# Generated for each release by packaging/build_packages.py in ymeadows/krapfli. Do not edit.
class Krapfli < Formula
  desc "Ultra-high-effort Brotli encoder that emits standard RFC 7932 streams"
  homepage "https://github.com/ymeadows/krapfli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ymeadows/krapfli/releases/download/v0.2.0/krapfli-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "877df601328d6710646b1562f5d86bc634fd7e268f6c320e75d90531ff2bd81f"
    end
    on_intel do
      url "https://github.com/ymeadows/krapfli/releases/download/v0.2.0/krapfli-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "cb15a9d3c1a19c8e4699ca8f11d6374e25972fd3830fcb944d8f5df816376001"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ymeadows/krapfli/releases/download/v0.2.0/krapfli-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "58859fb32f7c7db2c3ad397f93c1ec2328fdb0d2d105154a4598205fd32af4f6"
    end
    on_intel do
      url "https://github.com/ymeadows/krapfli/releases/download/v0.2.0/krapfli-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "89de14fca7b29c1054472d10c5cfcdb352abd16a5cc14916e2847079273d4e3f"
    end
  end

  def install
    bin.install "krapfli"
    man1.install "krapfli.1"
    generate_completions_from_executable(bin/"krapfli", "--completions")
  end

  test do
    (testpath/"in.txt").write("krapfli " * 1000)
    system bin/"krapfli", "--effort", "1", "in.txt"
    assert_operator (testpath/"in.txt.br").size, :<, 100
    assert_match version.to_s, shell_output("#{bin}/krapfli --version")
  end
end
