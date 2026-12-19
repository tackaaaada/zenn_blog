{
  description = "Zenn blog の開発環境";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "aarch64-darwin" "aarch64-linux" "x86_64-linux" ];
      forAllSystems = f:
        nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = [
            pkgs.bun # パッケージ管理と実行 (bun.lock)
            pkgs.nodejs_26 # zenn-cli は shebang が node (engines: >=22.12.0)
            pkgs.git # Zenn への公開は GitHub への push
          ];
        };
      });
    };
}
