cask "muxflux-host" do
  version "0.2.1"
  sha256 "d1aaeb171bc0290095dbceb5113149d9950555b0919c12cf42652bc2b0f32ed0"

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
