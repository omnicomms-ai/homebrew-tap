# The Homebrew package: `brew install omnicomms-ai/tap/omnicommsai-agent && omnicommsai-agent setup`.
#
# What: on a Mac, the signed OmniCommsAI Agent app with its command-line program linked into the
#       PATH; on Linux, the same two programs the install script downloads. Both come from
#       downloads.omnicomms.ai; nothing is built on the person's computer.
# Why one cask for both and no formula: the command is the same everywhere. With a formula and a
#       cask of one name Homebrew picks the formula, and a Mac would get programs that are not
#       inside the app: no permissions of their own and no drive in Finder.
# This is the original. The copy people install from is Casks/omnicommsai-agent.rb in the public
#       repository omnicomms-ai/homebrew-tap; a release changes the version and checksums here
#       first, then there.
#       The two versions are apart because the systems are released apart.
cask "omnicommsai-agent" do
  on_macos do
    version "0.1.1"
    sha256 "95f9bc0e88941eb8135ccc9623ca66a0307cdd9d3cc99607b2fed6b1d4631d88"

    url "https://downloads.omnicomms.ai/agent/mac/OmniCommsAI-Agent-#{version}.dmg"

    # The app updates itself; `brew upgrade` leaves it to that unless asked with --greedy.
    auto_updates true
    depends_on arch: :arm64
    depends_on macos: :tahoe

    app "OmniCommsAI Agent.app"
    binary "#{appdir}/OmniCommsAI Agent.app/Contents/Helpers/omnicommsai-agent"

    uninstall quit: "ai.omnicomms.agent"

    caveats <<~EOS
      Open OmniCommsAI Agent from Applications once, so that macOS can ask for its permissions
      and show the Shared AI Drive in Finder.
    EOS
  end
  on_linux do
    version "0.1.2"
    sha256 "8e4f4f126cd28975d7773f77d2a38f0bb786b87c35dc0dd385d43d9909bf3244"

    url "https://downloads.omnicomms.ai/agent/linux/omnicommsai-agent-#{version}-linux-x64.tar.gz"

    depends_on arch: :x86_64

    binary "omnicommsai-agent"
    binary "ocai-drive"

    caveats <<~EOS
      Mounting the Shared AI Drive needs your system's fuse3 package, for example:
        sudo apt-get install fuse3
      Connect this machine and mount the drive:
        omnicommsai-agent setup --mount
      After an upgrade, start using the new version:
        omnicommsai-agent restart
      Before uninstalling, disconnect this machine:
        omnicommsai-agent uninstall
    EOS
  end

  name "OmniCommsAI Agent"
  desc "Connects a computer to OmniCommsAI and mounts the Shared AI Drive"
  homepage "https://omnicomms.ai/"

  zap trash: "~/.omnicommsai"
end
