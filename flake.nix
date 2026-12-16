{
  description = "latest release (or pre-release) pinned zed editor builds for binary cache";

  inputs = {
    zed.url = "github:zed-industries/zed/v1.34.0-pre";
  };

  outputs =
    { zed, ... }:
    let
      cargoLock = builtins.fromTOML (builtins.readFile "${zed.outPath}/Cargo.lock");
      gitSourceKeys = builtins.attrNames (
        builtins.listToAttrs (
          builtins.map
            (source: {
              name = source;
              value = null;
            })
            (
              builtins.filter (source: source != null && builtins.match "git\\+.*" source != null) (
                builtins.map (package: package.source or null) cargoLock.package
              )
            )
        )
      );

      knownOutputHashes = {
        "git+https://github.com/RustAudio/rodio?rev=3ee9745862279ce1d18db593155016e7ce024aeb#3ee9745862279ce1d18db593155016e7ce024aeb" = "sha256-M4Z21I9kZiE89GHXErzU7fB5avWfpLymMNociDlQR9k=";
        "git+https://github.com/camdencheek/tree-sitter-go-mod?rev=2e886870578eeba1927a2dc4bd2e2b3f598c5f9a#2e886870578eeba1927a2dc4bd2e2b3f598c5f9a" = "sha256-OfhV3lxdyIhA3XZYbafEtdOsQsTCSSCBrN3WbzSVg0g=";
        "git+https://github.com/microsoft/python-environment-tools.git?rev=ecd5ad65a8bc397fcb9181036eb800fbfc9d6a7f#ecd5ad65a8bc397fcb9181036eb800fbfc9d6a7f" = "sha256-9T7EvMoc3RaWhc3TIcO0h2CXL3dTGiXYmosR+tx3VBk=";
        "git+https://github.com/rust-minidump/minidump-writer?rev=911b04e09b79b736cc15cbe712e83e2d3f348bb9#911b04e09b79b736cc15cbe712e83e2d3f348bb9" = "sha256-+5qQKTct90e/DessTN2atpsHU9hA5nILFGTR2b19AbQ=";
        "git+https://github.com/tree-sitter/tree-sitter-cpp?rev=5cb9b693cfd7bfacab1d9ff4acac1a4150700609#5cb9b693cfd7bfacab1d9ff4acac1a4150700609" = "sha256-s9/n09EruafAMF3g6xOkfu6L+WXUx83PpcVKn1Tnmg8=";
        "git+https://github.com/tree-sitter/tree-sitter?rev=80e2aa24464f4388d5436f9f13cd02bb46f0ff9c#80e2aa24464f4388d5436f9f13cd02bb46f0ff9c" = "sha256-zDahkod8WK6rxeWrFJ87h5L+DqvqiHrjFo02ldw5/DU=";
        "git+https://github.com/zed-industries/alacritty?rev=4c129667ce56611becdc82de6e28218c80e2e88f#4c129667ce56611becdc82de6e28218c80e2e88f" = "sha256-fhd6tMhgkuoCTzJLyYa2iL7wjNMWeztfAf2qjsGyQAM=";
        "git+https://github.com/zed-industries/async-pipe-rs?rev=82d00a04211cf4e1236029aa03e6b6ce2a74c553#82d00a04211cf4e1236029aa03e6b6ce2a74c553" = "sha256-g120X88HGT8P6GNCrzpS5SutALx5H+45Sf4iSSxzctE=";
        "git+https://github.com/zed-industries/async-process.git?rev=38a7dba2fd347920788adf3d7b69e87b393af757#38a7dba2fd347920788adf3d7b69e87b393af757" = "sha256-xTYoQwuINFRzq/gTvUZh9upN+8ACg/DJNgNlmOjjn/4=";
        "git+https://github.com/zed-industries/calloop?rev=3759371fee14c40066d64777e2a36b6ffcc22590#3759371fee14c40066d64777e2a36b6ffcc22590" = "sha256-5lWGGm6Wehf3RNFnhll0hMlUCXeVFHeoyHN4pbMS9zQ=";
        "git+https://github.com/zed-industries/dap-types?rev=1b461b310481d01e02b2603c16d7144b926339f8#1b461b310481d01e02b2603c16d7144b926339f8" = "sha256-H8QwXMcq5CH8qjzNw1eXQhNhPet+662kmn5LomIBzGo=";
        "git+https://github.com/zed-industries/font-kit?rev=94b0f28166665e8fd2f53ff6d268a14955c82269#94b0f28166665e8fd2f53ff6d268a14955c82269" = "sha256-KXygi0olNQi5yM8eaJVykNDtbPMDjT+cWPBF8UrtXR4=";
        "git+https://github.com/zed-industries/gh-workflow?rev=37f3c0575d379c218a9c455ee67585184e40d43f#37f3c0575d379c218a9c455ee67585184e40d43f" = "sha256-5V/PYw6vyL+retNyHbwyCoNe0PG5rjR1I4XTnkjLmwg=";
        "git+https://github.com/zed-industries/gpui?rev=ae352876787d0f3ec39592b7ba8fc6186eb4700e#ae352876787d0f3ec39592b7ba8fc6186eb4700e" = "sha256-5zRpa7MdeFxwDaGclUTapL7G//3rwyglmeD4cBE36yo=";
        "git+https://github.com/zed-industries/khronos-egl?rev=42214b36347b108fd9630ca6254b96dde59e04fe#42214b36347b108fd9630ca6254b96dde59e04fe" = "sha256-VeDtEMFI7C9b5INaIIVI3AO9akPxXiE11TiM3Gw/knU=";
        "git+https://github.com/zed-industries/livekit-rust-sdks?rev=fbda05eb278b4a7c5be8fc9b2a92e9b62e732236#fbda05eb278b4a7c5be8fc9b2a92e9b62e732236" = "sha256-igmhPEM7zvj91Q03qp6Vs+4KcbWfQPie2HQZWtX+EIY=";
        "git+https://github.com/zed-industries/lsp-types?rev=82d7fc66ebdfabcfeb26ba16bbed9f3d26211fc3#82d7fc66ebdfabcfeb26ba16bbed9f3d26211fc3" = "sha256-G6xhjqrFkQcagwfIbLqAC7rgF7oxNKDVAYe68M7vsq4=";
        "git+https://github.com/zed-industries/notify?rev=d842f16b2716bd60f09caf3ae3a894237ab38f54#d842f16b2716bd60f09caf3ae3a894237ab38f54" = "sha256-Wr9CgQGda4NDVy2apmkXlpHYmKgCXmPWI9cfCXINU6w=";
        "git+https://github.com/zed-industries/reqwest.git?rev=33bc764aa15ff7b200bf7c93bd96e24878d53e14#33bc764aa15ff7b200bf7c93bd96e24878d53e14" = "sha256-mO7cT3c5a3s3D3yv8B7E961ffuqHxnhn9+Y+CGk9Rxo=";
        "git+https://github.com/zed-industries/scap?rev=b5c86ec58dd4b6b7732bf6ac8be03d6b1f190a82#b5c86ec58dd4b6b7732bf6ac8be03d6b1f190a82" = "sha256-WVcjceVESUhPKL9z/1y+l/vmtHRJS4EecaMOaVN686o=";
        "git+https://github.com/zed-industries/trash-rs?rev=41c6c800d884a89351f3b8856d12894cccee261d#41c6c800d884a89351f3b8856d12894cccee261d" = "sha256-jLEttaISqOns3AZO6yI9Nk/szsOsU4HnP389gOsP3A8=";
        "git+https://github.com/zed-industries/tree-sitter-git-commit?rev=88309716a69dd13ab83443721ba6e0b491d37ee9#88309716a69dd13ab83443721ba6e0b491d37ee9" = "sha256-Z1BDWFXve4lRa6cTQyVHAfVo2ZFhcxKdRYpyWqbU4lY=";
        "git+https://github.com/zed-industries/tree-sitter-go-work?rev=acb0617bf7f4fda02c6217676cc64acb89536dc7#acb0617bf7f4fda02c6217676cc64acb89536dc7" = "sha256-WRMgGjOlJ+bT/YnSBeSLRTLlltA5WwTvV0Ow/949+BE=";
        "git+https://github.com/zed-industries/tree-sitter-go?rev=6862a49e3c5a7567a6c576420e9a8f944e198a85#6862a49e3c5a7567a6c576420e9a8f944e198a85" = "sha256-PlnQiB321wLWaxCBbQ0fRxOQIu1elCjCO+cNkhAVRM4=";
        "git+https://github.com/zed-industries/tree-sitter-markdown?rev=b596e737286780d7bfa9fcddceaeeb754574b352#b596e737286780d7bfa9fcddceaeeb754574b352" = "sha256-ctCRhpNv5ltaAD1s3KY88TFrHvKd3yqqFXh4Nuxrfew=";
        "git+https://github.com/zed-industries/tree-sitter-typescript?rev=e2c53597d6a5d9cf7bbe8dccde576fe1e46c5899#e2c53597d6a5d9cf7bbe8dccde576fe1e46c5899" = "sha256-Hjtr5QpetJrrs1EL2QH24uc1erJLUHQGQfDUbjkmF9M=";
        "git+https://github.com/zed-industries/windows-capture.git?rev=f0d6c1b6691db75461b732f6d5ff56eed002eeb9#f0d6c1b6691db75461b732f6d5ff56eed002eeb9" = "sha256-k07Jpk4mcDo1JsZDF7AZMHRqlqFKHt60G2X3BUjMhBc=";
        "git+https://github.com/zed-industries/wprcontrol?rev=cd811f7#cd811f7d744f65291e13131b1d907fda63ed91a1" = "sha256-giOIdpZmu/o/OV1tBdGr3FdG7FkyR5CZTbv6yZCf+y0=";
        "git+https://github.com/zed-industries/xim-rs.git?rev=16f35a2c881b815a2b6cdfd6687988e84f8447d8#16f35a2c881b815a2b6cdfd6687988e84f8447d8" = "sha256-pRT4Sz1JU9ros47/7pmIW9kosWOGMOItcnNd+VrvnpE=";
      };
      effectiveOutputHashes = knownOutputHashes;
      missingOutputHashKeys = builtins.filter (
        key: !(builtins.hasAttr key effectiveOutputHashes)
      ) gitSourceKeys;
      extraOutputHashKeys = builtins.filter (key: !(builtins.elem key gitSourceKeys)) (
        builtins.attrNames effectiveOutputHashes
      );

      overrideVendorGitCheckout =
        crates: drv:
        if builtins.any (crate: crate.name == "webrtc-sys") crates then
          drv.overrideAttrs (old: {
            postPatch = (old.postPatch or "") + ''
              substituteInPlace webrtc-sys/build.rs --replace-fail \
                "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"

              substituteInPlace webrtc-sys/build.rs --replace-fail \
                'add_gio_headers(&mut builder);' \
                'for lib_name in ["glib-2.0", "gio-2.0"] {
                    if let Ok(lib) = pkg_config::Config::new().cargo_metadata(false).probe(lib_name) {
                        for path in lib.include_paths {
                            builder.include(&path);
                        }
                    }
                }'
            '';
          })
        else
          drv;

      packageFor =
        package:
        package.overrideAttrs (
          old:
          let
            commonArgs = old.passthru.commonArgs // {
              cargoLock = "${zed.outPath}/Cargo.lock";
              cargoVendorDir = old.passthru.craneLib.callPackage ({ stdenv }: stdenv.mkDerivation {
                name = "vendor-cargo-deps-cxxbuild-patched";
                buildCommand = let vendor = old.passthru.craneLib.vendorCargoDeps {
                    inherit (old.passthru.commonArgs) src;
                    cargoLock = "${zed.outPath}/Cargo.lock";
                    outputHashes = effectiveOutputHashes;
                    inherit overrideVendorGitCheckout;
                  }; in ''
                  set -eu
                  cp -rL ${vendor} $out
                  chmod -R u+w $out
                  sed -i "s#${vendor}#$out#g" $out/config.toml
                  cxx_lib=$(grep -RIl --include=lib.rs 'scratch::path("cxxbridge")' "$out" | head -n1)
                  if [ -z "$cxx_lib" ]; then
                    echo "error: cxx-build lib.rs with scratch::path not found in vendor tree" >&2
                    exit 1
                  fi
                  sed -i 's/scratch::path("cxxbridge")/std::env::temp_dir().join("cxxbridge")/' "$cxx_lib"
                  grep -q 'std::env::temp_dir().join("cxxbridge")' "$cxx_lib"
                '';
              }) { };
            };
            cargoArtifacts = old.passthru.craneLib.buildDepsOnly commonArgs;
          in
          {
            inherit cargoArtifacts;
            inherit (commonArgs) cargoVendorDir;
            passthru = old.passthru // {
              inherit commonArgs cargoArtifacts;
            };
          }
        );
    in
    assert
      (missingOutputHashKeys == [ ] && extraOutputHashKeys == [ ])
      || throw ''
        Cargo Git output hash keys do not match ${zed.outPath}/Cargo.lock:
        missing: ${builtins.toJSON missingOutputHashKeys}
        extra: ${builtins.toJSON extraOutputHashKeys}
      '';
    zed.outputs
    // {
      packages = builtins.mapAttrs (
        _: packages:
        packages
        // {
          default = packageFor packages.default;
          debug = packageFor packages.debug;
        }
      ) zed.outputs.packages;
      overlays.default = final: prev: {
        zed-editor = packageFor zed.outputs.packages.${final.system}.default;
      };
    };

  nixConfig = {
    extra-substituters = [
      "https://cache.r3dlust.com"
      "https://cache.garnix.io"
      "https://zed.cachix.org"
    ];
    extra-trusted-public-keys = [
      "cache.r3dlust.com-1:Wdkf9mes2ued0P7C7CL3Jax1b4KPuJwQpM3h4G/Z+yI="
      "zed.cachix.org-1:/pHQ6dpMsAZk2DiP4WCL0p9YDNKWj2Q5FL20bNmw1cU="
      "cache.garnix.io:CTFPyKSLcx5RMJKfLo5EEPUObbA78b0YQ2DTCJXqr9g="
    ];
  };
}
