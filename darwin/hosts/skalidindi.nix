{ config, self, ... }:

{
  system.primaryUser = "skalidindi";
  users.users.${config.system.primaryUser}.home = "/Users/${config.system.primaryUser}";
  system.stateVersion = 6;
  system.configurationRevision = self.rev or self.dirtyRev or null;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # nix-darwin resets PATH when a shell starts; restore Rex's bin directory
  # afterwards in every interactive bash and zsh.
  environment.interactiveShellInit = ''
    if [ -n "$REX_BIN_DIR" ]; then
      export PATH="$REX_BIN_DIR:$PATH"
    fi
  '';
}
