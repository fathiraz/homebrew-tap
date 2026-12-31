class Bloopsub < Formula
  desc "Google Pub/Sub emulator for local development"
  homepage "https://fathiraz.github.io/bloopsub/"

  if OS.mac?
    url "https://github.com/fathiraz/bloopsub/releases/download/v0.1.0/bloopsub-v0.1.0-macos-arm64", using: :nounzip
    sha256 "fea1bb1c002c261eb678d97d6eef09400b74090479a97b884b007a4321f5e709"
  else
    url "https://github.com/fathiraz/bloopsub/releases/download/v0.1.0/bloopsub-v0.1.0-linux-x86_64", using: :nounzip
    sha256 "8397a757ab72596c6cfcf64cc6ecb537a587ca7939a7acf3397574edd233a9d4"
  end

  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install File.basename(stable.url) => "bloopsub"
    (bin/"bloopsub").chmod 0755
  end

  test do
    output = shell_output("#{bin}/bloopsub env-init --host-port=127.0.0.1:18085")
    assert_equal "export PUBSUB_EMULATOR_HOST=127.0.0.1:18085\n", output
  end
end
