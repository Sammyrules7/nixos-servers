{ config, lib, ... }:

{
  options.features.i18n = lib.mkEnableOption "Internationalization (timezone, locale)";

  config = lib.mkIf config.features.i18n {
    time.timeZone = "UTC";
    i18n.defaultLocale = "en_US.UTF-8";
  };
}
