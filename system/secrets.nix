{ config, lib, ... }:

{
  config = lib.mkMerge [
    {
      age.secrets.brave-api-key = {
        file = ../secrets/brave-api-key.age;
        owner = config.terra.userName;
        mode = "0400";
      };
    }

    (lib.mkIf config.terra.desktop.enable {
      age.secrets.anki-sync-key = {
        file = ../secrets/anki-sync-key.age;
        owner = config.terra.userName;
        mode = "0400";
      };
    })
  ];
}
