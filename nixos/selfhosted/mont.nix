{
  flake.nixosModules.mont = {
    config,
    inputs,
    pkgs,
    ...
  }: let
    # Core server configuration
    url = "mont.matmoa.eu";
    port = 10008;
    bindAddr = "127.0.0.1:${toString port}";
    databasePath = "/var/lib/mont/mont.sqlite";
    logFile = "/var/lib/mont/mont.log";
    corsOrigin = "https://${url}";
    bleEnabled = true;
    bleWatchMac = "C5:4C:46:40:42:01";
    bleAuthKeyFile = "/var/lib/mont/ble-auth-key";

    # Watch map-tile builder (/maps/*): mkgmap vendored from upstream.
    # The mont NixOS module adds jdk + osmium-tool to the service PATH
    # automatically when this is set.
    mkgmapJar = "${pkgs.fetchzip {
      url = "https://www.mkgmap.org.uk/download/mkgmap-r4924.zip";
      hash = "sha256-8h2TBo1zUHFtyWN1ro4DOxnk7Ypx1QlTb4ePpA/d6bU=";
    }}/mkgmap.jar";
    llmApiUrl = "https://openrouter.ai/api/v";
    llmModel = "deepseek/deepseek-v4-flash";
    verbosity = 0;
  in {
    sops.secrets = {
      "mont/password" = {
        owner = "mont";
        group = "mont";
        mode = "0400";
      };
      "mont/jwt-secret" = {
        owner = "mont";
        group = "mont";
        mode = "0400";
      };
      "mont/llm-api-key" = {
        owner = "mont";
        group = "mont";
        mode = "0400";
      };
      "mont/usda-api-key" = {
        owner = "mont";
        group = "mont";
        mode = "0400";
      };
    };

    users.users.mat.extraGroups = ["mont"];
    users.users.mont.homeMode = "0750";
    services.mont = {
      # Enable the service
      enable = true;
      package = inputs.mont.packages.${pkgs.stdenv.hostPlatform.system}.prebuilt;

      # Core server configuration
      inherit bindAddr databasePath logFile;
      inherit corsOrigin;

      # Synchronization
      bleEnabled = true;
      bleWatchMac = "C5:4C:46:40:42:01";
      bleAuthKeyFile = "/var/lib/mont/ble-auth-key";

      # Watch map-tile builder (/maps/*) — defined in the let above
      inherit mkgmapJar;

      # LLM integration
      inherit llmApiUrl llmModel;
      llmApiKeyFile = config.sops.secrets."mont/llm-api-key".path;

      # USDA integration
      usdaApiKeyFile = config.sops.secrets."mont/usda-api-key".path;

      # Authentication
      passwordHashFile = config.sops.secrets."mont/password".path;
      jwtSecretFile = config.sops.secrets."mont/jwt-secret".path;

      # Logging
      inherit verbosity;
    };

    services.caddy.virtualHosts.${url}.extraConfig = ''
      reverse_proxy ${bindAddr}
    '';
  };
}
