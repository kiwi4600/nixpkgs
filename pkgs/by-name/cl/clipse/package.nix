{
  lib,
  buildGoModule,
  fetchFromGitHub,
  pkg-config,
  libXi,
  libXtst,
}:

buildGoModule (finalAttrs: {
  pname = "clipse";
  version = "1.2.1";

  src = fetchFromGitHub {
    owner = "savedra1";
    repo = "clipse";
    rev = "v${finalAttrs.version}";
    hash = "sha256-iDMHEhYuxspBYG54WivnVj2GfMxAc5dcrjNxtAMhsck=";
  };

  vendorHash = "sha256-LxwST4Zjxq6Fwc47VeOdv19J3g/DHZ7Fywp2ZvVR06I=";
  proxyVendor = true;
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    libXi
    libXtst
  ];

  meta = {
    description = "Useful clipboard manager TUI for Unix";
    homepage = "https://github.com/savedra1/clipse";
    license = lib.licenses.mit;
    mainProgram = "clipse";
    maintainers = [ lib.maintainers.savedra1 ];
  };
})
