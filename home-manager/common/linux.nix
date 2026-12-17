{
  lib,
  config,
  pkgs,
  ...
}:
{
  imports = [ ];

  home.packages = with pkgs; [
    rsnapshot
    shotwell
    diffpdf
    resources
    libreoffice
    pdfpc # for presentation

    # ===== Fonts =====
    iosevka
    julia-mono
    nerd-fonts.noto
    nerd-fonts.fira-code
    nerd-fonts.symbols-only
    nerd-fonts.inconsolata
    nerd-fonts.caskaydia-cove
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    libertinus
    alegreya
    alegreya-sans
    source-sans
    symbola
    ibm-plex
    # chinese
    lxgw-wenkai

    # ===== Browsers =====
    google-chrome

    # ===== Programming =====
    # === Docker ===
    # docker # installed rootless mode following https://docs.docker.com/engine/security/rootless/
    dockfmt
    # === Haskell ===
    ghc
    haskell-language-server
    cabal-install
    # ormolu # formatter
    fourmolu # formatter used by emacs package `apheleia` by default
    haskellPackages.hoogle
    # === Java ===
    jdk8
    # === Markdown ===
    obsidian # knowledage base
    # === OCaml ===
    opam
    # ocaml
    # ocamlformat
    # ocamlPackages.ocp-indent
    # ocamlPackages.findlib
    # ocamlPackages.dune_3
    # ocamlPackages.utop
    # ocamlPackages.merlin
    # === Scala ===
    unstable.scala-next # unstable.scala
    unstable.sbt
    unstable.metals
    unstable.scalafmt
    unstable.scala-cli
    # === Rust ===
    # rustup
    # === Typesetting ===
    texlive.combined.scheme-full
    typst
    tinymist # LSP for Typst
  ];

  programs = {
    kitty.package = (config.lib.nixGL.wrap pkgs.kitty);
    zsh.dotDir = "${config.xdg.configHome}/zsh";
    emacs.package = pkgs.emacs-pgtk; # For wayland
  };

  # Custom Compose sequences
  home.file.".XCompose".text = ''
    include "%L"

    # Lowercase Greek letters
    <Multi_key> <g> <a>     : "α"
    <Multi_key> <g> <b>     : "β"
    <Multi_key> <g> <g>     : "γ"
    <Multi_key> <g> <d>     : "δ"
    <Multi_key> <g> <e>     : "ε"
    <Multi_key> <g> <z>     : "ζ"
    <Multi_key> <g> <h>     : "η"
    <Multi_key> <g> <t> <h> : "θ"
    <Multi_key> <g> <i>     : "ι"
    <Multi_key> <g> <k>     : "κ"
    <Multi_key> <g> <l>     : "λ"
    <Multi_key> <g> <m>     : "μ"
    <Multi_key> <g> <n>     : "ν"
    <Multi_key> <g> <x> <i> : "ξ"
    <Multi_key> <g> <o>     : "ο"
    <Multi_key> <g> <p> <p> : "π"
    <Multi_key> <g> <r>     : "ρ"
    <Multi_key> <g> <s>     : "σ"
    <Multi_key> <g> <t> <t> : "τ"
    <Multi_key> <g> <u>     : "υ"
    <Multi_key> <g> <p> <h> : "φ"
    <Multi_key> <g> <c> <h> : "χ"
    <Multi_key> <g> <p> <s> : "ψ"
    <Multi_key> <g> <w>     : "ω"

    # Uppercase Greek letters
    <Multi_key> <g> <A>     : "Α"
    <Multi_key> <g> <B>     : "Β"
    <Multi_key> <g> <G>     : "Γ"
    <Multi_key> <g> <D>     : "Δ"
    <Multi_key> <g> <E>     : "Ε"
    <Multi_key> <g> <Z>     : "Ζ"
    <Multi_key> <g> <H>     : "Η"
    <Multi_key> <g> <T> <H> : "Θ"
    <Multi_key> <g> <I>     : "Ι"
    <Multi_key> <g> <K>     : "Κ"
    <Multi_key> <g> <L>     : "Λ"
    <Multi_key> <g> <M>     : "Μ"
    <Multi_key> <g> <N>     : "Ν"
    <Multi_key> <g> <X> <I> : "Ξ"
    <Multi_key> <g> <O>     : "Ο"
    <Multi_key> <g> <P> <P> : "Π"
    <Multi_key> <g> <R>     : "Ρ"
    <Multi_key> <g> <S>     : "Σ"
    <Multi_key> <g> <T> <T> : "Τ"
    <Multi_key> <g> <U>     : "Υ"
    <Multi_key> <g> <P> <H> : "Φ"
    <Multi_key> <g> <C> <H> : "Χ"
    <Multi_key> <g> <P> <S> : "Ψ"
    <Multi_key> <g> <W>     : "Ω"
  '';

  xdg = {
    # Make installed apps show up in Gnome.
    # Read: https://github.com/nix-community/home-manager/issues/1439
    enable = true;
    mime.enable = true;

    mimeApps = {
      enable = true;
      defaultApplications =
        let
          myfirefox = "firefox_firefox.desktop";
        in
        {
          "x-scheme-handler/http" = [ myfirefox ];
          "x-scheme-handler/https" = [ myfirefox ];
          "text/html" = [ myfirefox ];
          "application/xhtml+xml" = [ myfirefox ];
        };
    };
  };

  targets.genericLinux.enable = true;

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";
}
