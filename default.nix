{ pkgs ? import
    (fetchTarball {
      name = "jpetrucciani-2025-08-05";
      url = "https://github.com/jpetrucciani/nix/archive/6c2dbf5ef73a8f08f8358764d441509ae217a4af.tar.gz";
      sha256 = "0ikclabr0f0880abvcs3wrd7w9q20lrwdxfl3ccsq6xqcc291ami";
    })
    { }
}:
let
  name = "pocketv2";


  tools = with pkgs; {
    cli = [
      jfmt
      nixup
      web-ext
    ];
    bun = [ bun ];
    scripts = pkgs.lib.attrsets.attrValues scripts;
  };

  scripts = with pkgs; { };
  paths = pkgs.lib.flatten [ (builtins.attrValues tools) ];
  env = pkgs.buildEnv {
    inherit name paths; buildInputs = paths;
  };
in
(env.overrideAttrs (_: {
  inherit name;
  NIXUP = "0.0.9";
})) // { inherit scripts; }
