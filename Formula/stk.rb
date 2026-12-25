class Stk < Formula
  desc "ShiftStack CLI — wire up Claude Code with ShiftStack"
  homepage "https://shiftstack.ai"
  version "0.50.15-3-g518cebc"
  license "MIT"

  on_macos do
    on_intel do
      url "https://shiftstack.ai/dl/stk/v0.50.15-3-g518cebc/stk_darwin_amd64"
      sha256 "d64ccf5fd627ef70b05e4f28939ea197754641161ba401c58db4a1004bbd6dc6"
    end
    on_arm do
      url "https://shiftstack.ai/dl/stk/v0.50.15-3-g518cebc/stk_darwin_arm64"
      sha256 "ff44843c8aafa06c85d92c725559e455ec85af98445ba930a8b3c6583859d3fd"
    end
  end

  on_linux do
    on_intel do
      url "https://shiftstack.ai/dl/stk/v0.50.15-3-g518cebc/stk_linux_amd64"
      sha256 "11cea8e0631622b9adf9158fb51611690672b7043222e8d4121908c7c943cfd1"
    end
    on_arm do
      url "https://shiftstack.ai/dl/stk/v0.50.15-3-g518cebc/stk_linux_arm64"
      sha256 "4d92674c563174d38221f6862bc64c130a00a5fa77fa313641c4de911479a386"
    end
  end

  def install
    bin.install Dir["stk_*"].first || Dir["dl.*"].first || Dir["*"].reject { |f| File.directory?(f) }.first => "stk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stk version")
  end
end
