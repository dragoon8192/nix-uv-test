{
  description = "Minimal uv + Nix environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux"; # Apple Silicon Mac の場合は "aarch64-darwin"
      pkgs = import nixpkgs { inherit system; };

      # uv や C 拡張が必要とする共有ライブラリのリスト
      runtimeLibs = with pkgs; [
        stdenv.cc.cc.lib
        zlib
      ];
      
      packages = [
        pkgs.uv
        pkgs.python3
      ] ++ runtimeLibs;
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        inherit packages;
        shellHook = ''
          # nix-ld や uv が C ライブラリを見つけられるように PATH を自動設定
          export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath runtimeLibs}:$LD_LIBRARY_PATH"
          echo "🚀 Nix + uv 開発環境へようこそ！"
        '';
      };
    };
}
