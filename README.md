# id_vfim

Crate `id_vfim`, binary `vfim` (formerly `rust/tools/vfim` in Industrial/nixos-dotfiles).

File integrity monitoring outside the Nix store: a signed baseline of /etc and /boot, rechecked on a schedule, reported as JSON and node_exporter textfile metrics.

Its NixOS module is in nixos-dotfiles; this repository is the program.
