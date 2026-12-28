class Phylax < Formula
  desc "Credible Layer CLI"
  homepage "https://github.com/phylaxsystems/pcl"
  version "2.0.1"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/phylaxsystems/pcl/releases/download/#{version}/pcl-#{version}-macos-arm64.tar.gz"
    sha256 "40ce4585b940b1cc14472971d2ae88eb8bcf431d9527c9f8eeb3862ff675b064"
  end

  on_linux do
    on_intel do
      url "https://github.com/phylaxsystems/pcl/releases/download/#{version}/pcl-#{version}-linux-x86_64.tar.gz"
      sha256 "c274bd71ca9e33a1ecbcad379bf3bc857a621e4feba848bd14f59bd57375d4fe"
    end

    on_arm do
      url "https://github.com/phylaxsystems/pcl/releases/download/#{version}/pcl-#{version}-linux-arm64.tar.gz"
      sha256 "f701783fefd20f29ded535eedad2be5a69d7029993e7e3375e82173094094cc7"
    end
  end

  def install
    bin.install "pcl"
  end

  test do
    assert_match "pcl #{version}", shell_output("#{bin}/pcl --version")
  end
end
