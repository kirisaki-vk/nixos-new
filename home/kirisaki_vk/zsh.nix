{ pkgs, ... }: {
  programs.zsh = {
    enable = true;
    
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # plugins = [{
    #   name = "zsh-syntax-highlighting";
    #   file = "zsh-syntax-highlighting.zsh";
    #   src = pkgs.zsh-syntax-highlighting;
    # }];
  };
}
