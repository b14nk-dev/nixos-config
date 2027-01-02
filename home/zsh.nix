{ config, lib, ... }: {
  programs.zsh = {
    # basic options
    enable = true;
    autocd = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # zsh history settings
    historySubstringSearch.enable = true;
    history = {
      path = "${config.programs.zsh.dotDir}/.config/zsh/.zsh_history";
      size = 10000;
      save = 10000;
      share = true;
      append = true;
      findNoDups = true;
      ignoreDups = true;
      ignoreSpace = true;
      expireDuplicatesFirst = true;
    };

    # options
    setOptions = [
      "NO_BEEP"
      "NUMERIC_GLOB_SORT"
    ];

    # extra content
    initContent = lib.mkMerge [
      (lib.mkOrder 1000 ''
        KEYTIMEOUT=10

        # zstyle examples (replace with what you actually want)
        zstyle ':completion:*' menu select
        zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
        zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"

        ZVM_INSERT_MODE_CURSOR=$ZVM_CURSOR_BEAM
        ZVM_COMMAND_MODE_CURSOR=$ZVM_CURSOR_BLOCK
        ZVM_VISUAL_MODE_CURSOR=$ZVM_CURSOR_BLOCK
      '')

    ];

    # shell aliases
    shellAliases = {
      ll = "ls -l";
    };
  };
}
