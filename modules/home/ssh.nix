{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    matchBlocks."github.com" = {
      hostname = "github.com";
      user = "git";
      identityFile = "~/.ssh/id_ed25519_github";
      identitiesOnly = true;
      addKeysToAgent = "yes";

      extraOptions = {
        IgnoreUnknown = "UseKeychain";
        UseKeychain = "yes";
      };
    };
  };
}
