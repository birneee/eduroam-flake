rec {
  installerUrl = id: "https://cat.eduroam.org/user/API.php?action=downloadInstaller&lang=en&profile=${toString id}&device=linux&generatedfor=user&openroaming=0";

  # the hash pins the settings extracted from the installer, not the installer itself,
  # which changes with every release of CAT
  fetchSettings = pkgs: { name, id, hash, ... }:
    pkgs.runCommand "eduroam-settings-${name}"
      {
        nativeBuildInputs = [ pkgs.curl pkgs.python3 ];
        SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
        outputHashMode = "recursive";
        outputHashAlgo = "sha256";
        outputHash = hash;
      } ''
      curl --fail --silent --show-error --location --output installer.py '${installerUrl id}'
      python3 ${./extract-settings.py} installer.py $out
    '';
}
