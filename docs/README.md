# Init

```sh
run0 nix --experimental-features "nix-command flakes" run github:nix-community/disko -- --mode destroy,format,mount ./disko.nix
```

```sh
run0 nixos-install --flake .#Notebook
```

**fileSystems = { };**

```sh
run0 rm -rf /mnt/root/.nix-defexpr/channels
run0 rm -rf /mnt/nix/var/nix/profiles/per-user/root/channels
```

# NixOS-Anywhere

```sh
cd ~/Developer/NixOS-Anywhere
git checkout Notebook

nix run github:nix-community/nixos-anywhere -- \
  --flake ".#Notebook" \
  --build-on remote \
  root@10.10.0.4
```
