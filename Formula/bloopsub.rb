class Bloopsub < Formula
  desc "Google Pub/Sub emulator for local development"
  homepage "https://fathiraz.github.io/bloopsub/"

  if OS.mac?
    url "https://github.com/fathiraz/bloopsub/releases/download/v0.1.1/bloopsub-v0.1.1-macos-arm64", using: :nounzip
    sha256 "5304be69d9e6a3b536d28b8381ae34e0707e2294b611331f5e46da546144ac7a"
  else
    url "https://github.com/fathiraz/bloopsub/releases/download/v0.1.1/bloopsub-v0.1.1-linux-x86_64", using: :nounzip
    sha256 "cb7b0059b91d40344d394aad6137f192f74f59ef088861d8bde9d2f6824294a8"
  end

  version "0.1.1"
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
