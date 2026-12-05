cask "muxflux-host" do
  version "0.2.0"
  conflicts_with cask: "tabdesk-host"
  sha256 "59266f09f8f66ce7a0078e197d54a609dc38cb673558105fb9f5886d455b29f6"

  url "https://muxflux.worksentials.com/downloads/MuxFluxHost-#{version}.pkg"
  name "MuxFlux Host"
  desc "Browser remote desktop host agent"
  homepage "https://muxflux.worksentials.com/"

  pkg "MuxFluxHost-#{version}.pkg"

  uninstall pkgutil: "com.muxflux.host"

  caveats <<~EOS
    MuxFlux Host may request Screen Recording and Accessibility permission.
    The host runs as a menu-bar app and connects outbound to the MuxFlux
    signaling service. See https://muxflux.worksentials.com/docs.
  EOS
end
