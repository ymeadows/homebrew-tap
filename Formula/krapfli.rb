# typed: strict
# frozen_string_literal: true

# Generated for each release by packaging/build_packages.py in ymeadows/krapfli. Do not edit.
class Krapfli < Formula
  desc "Ultra-high-effort Brotli encoder that emits standard RFC 7932 streams"
  homepage "https://github.com/ymeadows/krapfli"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ymeadows/krapfli/releases/download/v0.1.1/krapfli-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "bcd0757de49ee9088ebdf59ba7b73769a865893ed4d82e66512676ac9c049c8e"
    end
    on_intel do
      url "https://github.com/ymeadows/krapfli/releases/download/v0.1.1/krapfli-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "b3932092e34d87eaff808734ed56fc79ad4e97cf82c86ba12cbad616ca7952fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ymeadows/krapfli/releases/download/v0.1.1/krapfli-v0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "13a34c4b360bed06ac1febe3c8f0dc651e89ae57c67d1e9fd62218af71fddea5"
    end
    on_intel do
      url "https://github.com/ymeadows/krapfli/releases/download/v0.1.1/krapfli-v0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8e8896990c6cae52e6aa8bfe72120581d5de0502a6d6ccdcd29ab8d89ad87d91"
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
