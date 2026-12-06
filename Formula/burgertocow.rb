# Generated on every release by burgertocow's scripts/release/render-formula
# from scripts/release/homebrew-formula.rb.tmpl. DO NOT EDIT by hand — your
# changes will be overwritten by the next release.

class Burgertocow < Formula
  desc "CLI for burgertocow: reverse-engineers diffs on rendered minijinja templates"
  homepage "https://github.com/arthur-debert/burgertocow"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthur-debert/burgertocow/releases/download/v0.4.2/burgertocow-aarch64-apple-darwin.tar.gz"
      sha256 "f2204ab1b6d235acacdd4376a5b550452b64a8f17d735ff31ad74294d38ad2e9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arthur-debert/burgertocow/releases/download/v0.4.2/burgertocow-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c64b821a87d8708e829528c50fcf5c390fdc3442c3e75861b2c151af7a8aeb72"
    end
    on_arm do
      url "https://github.com/arthur-debert/burgertocow/releases/download/v0.4.2/burgertocow-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b14153294c9d62bd0a722438b945a1070f51ee69f7832a6bbe3facb884289945"
    end
  end

  def install
    # Canonical tarball layout is <bin_name>/<bin_name> (subdir). Older
    # tarballs may be flat-at-root; the Dir glob covers both shapes so
    # consumers can migrate without breaking installs in flight.
    executable = Dir["*/burgertocow"].find { |path| File.file?(path) } ||
                 (File.exist?("burgertocow") ? "burgertocow" : nil)
    raise "Could not find burgertocow in extracted archive" unless executable

    bin.install executable
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/burgertocow --version")
  end
end
