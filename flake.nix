{
  description = "Install eduroam on NixOS systems";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, ... } @ inputs:
    with inputs; let
      supportedSystems = [ "aarch64-linux" "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      nixpkgsFor = forAllSystems (system:
        import nixpkgs {
          inherit system;
          overlays = [ ];
        });
      unis = import ./universities.nix;
      cat = import ./cat.nix;
    in
    {
      nixosModules.default = import ./module.nix { inherit unis cat; };
      checks = forAllSystems (system: {
        check-settings =
          let
            pkgs = nixpkgsFor.${system};
          in
          pkgs.linkFarm "eduroam-settings" (map (uni: { name = uni.name; path = cat.fetchSettings pkgs uni; }) unis);
        write-password-env =
          let
            pkgs = nixpkgsFor.${system};
          in
          pkgs.runCommand "write-password-env-test"
            {
              nativeBuildInputs = [ (pkgs.python3.withPackages (p: [ p.pygobject3 ])) pkgs.gobject-introspection ];
              buildInputs = [ pkgs.glib ];
            } ''
            python3 ${./.}/write-password-env-test.py
            touch $out
          '';
      });
      formatter = forAllSystems (system: nixpkgsFor.${system}.nixpkgs-fmt);
      packages = forAllSystems (system:
        let
          pkgs = nixpkgsFor.${system};
          python-with-dbus = pkgs.python3.withPackages (p: with p; [ dbus-python ]);
        in
        builtins.listToAttrs
          (builtins.map
            (item: {
              name = "install-eduroam-${item.name}";
              # downloaded at run time, the installer changes too often to pin its hash
              value = pkgs.writeShellScriptBin "install-eduroam-${item.name}" ''
                installer=$(mktemp)
                trap 'rm -f "$installer"' EXIT
                ${pkgs.curl}/bin/curl --fail --silent --show-error --location --output "$installer" '${cat.installerUrl item.id}'
                ${python-with-dbus}/bin/python "$installer"
              '';
            })
            unis)
        // {
          # nix run .#list-eduroam-entityIDs
          list-eduroam-entityIDs =
            pkgs.writeShellScriptBin "list-eduroam-entityIDs"
              "${pkgs.curl}/bin/curl 'https://cat.eduroam.org/user/API.php?action=listAllIdentityProviders&api' | ${pkgs.jq}/bin/jq";
          # nix run .#list-eduroam-profiles <entityID>
          list-eduroam-profiles =
            pkgs.writeShellScriptBin "list-eduroam-profiles"
              "${pkgs.curl}/bin/curl --fail --silent --show-error \"https://cat.eduroam.org/user/API.php?action=listProfiles&api_version=2&lang=en&idp=$1\" | ${pkgs.jq}/bin/jq '.data'";
        });
    };
}
