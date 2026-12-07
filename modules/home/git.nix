{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "cyberneticangel";
        email = "cyberneticangel@proton.me";
        gpg.format = "ssh";
	user.signingKey = "/Users/dylan/.ssh/id_ed25519_signing.pub";
	commit.gpgsign = true;
	tag.gpgSign = true;
      };

      init.defaultBranch = "main";

      core.editor = "hx";

      pull.rebase = true;
      push.autoSetupRemote = true;
      fetch.prune = true;

      merge.conflictStyle = "zdiff3";
      rerere.enabled = true;
    };
  };
}
