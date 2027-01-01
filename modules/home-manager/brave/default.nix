{pkgs, ...}: {
  programs.chromium = {
    enable = true;
    package = pkgs.brave-origin;
    extensions = [
      {id = "cjpalhdlnbpafiamejdnhcphjbkeiagm";} # ublock origin
      {id = "dbepggeogbaibhgnhhndojpepiihcmeb";} # vimium
    ];
  };
}
