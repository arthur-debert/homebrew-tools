# Generated on every release by dodot's scripts/release/render-formula
# from scripts/release/homebrew-formula.rb.tmpl. DO NOT EDIT by hand — your
# changes will be overwritten by the next release.

class Dodot < Formula
  desc "Dotfiles manager that uses symlinks for live editing"
  homepage "https://github.com/arthur-debert/dodot"
  version "5.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthur-debert/dodot/releases/download/v5.10.1/dodot-aarch64-apple-darwin.tar.gz"
      sha256 "0016c48b7544bee62eb96281e9778ceae0874bef1b802b7317b66f0bdcacfd8d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arthur-debert/dodot/releases/download/v5.10.1/dodot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "298407dbfb69d3d69f4744906bfa4c48ec99246a2d6da8bb50c85aa441c2d8e2"
    end
    on_arm do
      url "https://github.com/arthur-debert/dodot/releases/download/v5.10.1/dodot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "957113f7610eb3f17058253e90038524f66b5800a2bcc275032d3cde61b2d6d0"
    end
  end

  def install
    # Canonical tarball layout is <bin_name>/<bin_name> (subdir). Older
    # tarballs may be flat-at-root; the Dir glob covers both shapes so
    # consumers can migrate without breaking installs in flight.
    executable = Dir["*/dodot"].find { |path| File.file?(path) } ||
                 (File.exist?("dodot") ? "dodot" : nil)
    raise "Could not find dodot in extracted archive" unless executable

    bin.install executable
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dodot --version")
  end
end
