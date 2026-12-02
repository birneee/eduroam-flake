# to add a new university:
# 1. look up the entityID of the institution with `nix run .#list-eduroam-entityIDs`
# 2. add a new entry to the list, `profile` is only required if the institution has several CAT profiles
# { name = "new"; idp = 1; }
# 3. run `./update.py` to add the id of its installer and the hash of the settings extracted from it
[
  { name = "bonn"; idp = 5138; id = 5133; hash = "sha256-RpIbdXb+1oJs+aeXP7Wwn4OUm9dvR5sQV8tkCRWVNKg="; }
  { name = "flensburg"; idp = 5186; id = 5188; hash = "sha256-5dJCSFxMIc9r8DHRyE6SpQc6S+hePMMKIC6OFUnjgMI="; }
  { name = "koeln"; idp = 5133; id = 5440; hash = "sha256-RVS7WjCeK1akcRgX2RdiogX+xQ++g+FoBtDBsyQ32Fk="; }
  { name = "leipzig"; idp = 5198; profile = "Uni Leipzig"; id = 16715; hash = "sha256-cgOTg6pmZ9REw1nqzsua4Irf4F9srF/9Swi/AiUgSYw="; }
  { name = "lund"; idp = 433; id = 1338; hash = "sha256-EGToHG4uGbUQRj1Atyi9cKkSNO5ChpzMGWyeviVaSAs="; }
  { name = "roskilde"; idp = 562; profile = "Roskilde University's Eduroam"; id = 949; hash = "sha256-hhCab+QxHhAhBLdFsmFqGBx2cG0sV8Oy7G49k2HqFfA="; }
  { name = "strathclyde"; idp = 140; id = 2316; hash = "sha256-oMvjwooDZxuB7efHrPc8J53BowilQLW7k2JidCWnolU="; }
  { name = "tudo"; idp = 5208; id = 5411; hash = "sha256-Nvd1eG2hOrt4ZF+w0uoRVNIBgWalN63omAIaddA20RA="; }
  { name = "tum"; idp = 5162; id = 5155; hash = "sha256-UQ+CPQ67x+qR2NDzEPcp2jUhu1A60+BfAVQoL8L0hX0="; }
  { name = "udl"; idp = 888; id = 5824; hash = "sha256-6iOZCpr8cCKixPiduSN7sOu+WGd421blplWn8EtWAwk="; }
  { name = "vccs"; idp = 8668; id = 11835; hash = "sha256-MmEYgf6lEnTDkp1/GuxwkYeNepq9IkknNSTGcWU6ZWg="; }
  { name = "unimi"; idp = 579; profile = "Eduroam unimi - Università degli Studi di Milano"; id = 13554; hash = "sha256-BAKqqFpjDPGJKQE84c2TYgZ9ToX4c1UyzKzyXCGMHY4="; }
]
