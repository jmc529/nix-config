{ inputs, ... }:
{
  imports = [ inputs.nixcord.homeModules.nixcord ];

  programs.nixcord = {
    enable = true;
    discord.phoenix.enable = true;

    discord.equicord.enable = false;

    discord.electron = {
      enable = false;
      clientMod = null;
    };

    config.plugins = {
      alwaysAnimate.enable = true;
      alwaysExpandRoles.enable = true;
      anonymiseFileNames.enable = true;
      betterFolders = {
        enable = true;
        forceOpen = true;
      };
      betterGifAltText.enable = true;
      betterSessions = {
        enable = true;
        backgroundCheck = true;
      };
      betterSettings.enable = true;
      callTimer.enable = true;
      clearUrls.enable = true;
      consoleJanitor = {
        enable = true;
        disableLoggers = true;
        whitelistedLoggers = "GatewaySocket;Routing/Utils";
      };
      customTimestamps = {
        formats.enable = false;
      };
      disableCallIdle.enable = true;
      fixImagesQuality.enable = true;
      forceOwnerCrown.enable = true;
      memberCount.enable = true;
      mentionAvatars.enable = true;
      messageLogger.enable = true;
      moreUserTags = {
        tagSettings = {
          administrator.enable = false;
          chatModerator.enable = false;
          moderator.enable = false;
          moderatorStaff.enable = false;
          owner.enable = false;
          voiceModerator.enable = false;
          webhook.enable = false;
          enable = false;
        };
      };
      permissionsViewer.enable = true;
      previewMessage.enable = true;
      questify = {
        migrationVersion = 1;
      };
      relationshipNotifier = {
        enable = true;
        notices = true;
      };
      replaceGoogleSearch = {
        enable = true;
        customEngineName = "DuckDuckGo";
        customEngineUrl = "https://duckduckgo.com";
      };
      replyTimestamp.enable = true;
      reverseImageSearch.enable = true;
      serverInfo.enable = true;
      showHiddenChannels.enable = true;
      showMeYourName.enable = true;
      silentMessageToggle = {
        enable = true;
        autoDisable = false;
      };
      silentTyping.enable = true;
      typingIndicator.enable = true;
      typingTweaks = {
        enable = true;
        showRoleColors = false;
      };
      userVoiceShow.enable = true;
      validReply.enable = true;
      validUser.enable = true;
      viewIcons = {
        enable = true;
        format = "png";
      };
    };
  };
}