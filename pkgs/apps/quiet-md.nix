{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  cmake,
  makeWrapper,
  fontconfig,
  freetype,
  libxkbcommon,
  openssl,
  vulkan-loader,
  wayland,
  zlib,
}:

let
  runtimeLibs = [
    fontconfig
    freetype
    libxkbcommon
    vulkan-loader
    wayland
  ];
in
rustPlatform.buildRustPackage rec {
  pname = "quiet-md";
  version = "unstable-2026-11-29";

  src = fetchFromGitHub {
    owner = "s1dashu";
    repo = "quiet-md";
    rev = "main"; # Pin to a release tag or commit SHA
    hash = "sha256-Pg9Dz8CfaSUNwsKwa5FiI+GoVKLPbDmrlXYsWpXUqxE=";
  };

  # Use cargoLock if Cargo.lock is tracked in the repo; otherwise replace with:
  # cargoHash = lib.fakeHash;
  cargoLock = {
    lockFile = "${src}/Cargo.lock";
  };

  nativeBuildInputs = [
    pkg-config
    cmake
    makeWrapper
  ];

  buildInputs = runtimeLibs ++ [
    openssl
    zlib
  ];

  # GPUI/Blade resolves Wayland and Vulkan via dlopen at runtime
  postFixup = ''
    wrapProgram $out/bin/quiet-md \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
  '';

  meta = {
    description = "Markdown editor built with GPUI";
    homepage = "https://github.com/s1dashu/quiet-md";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    mainProgram = "quiet-md";
  };
}
