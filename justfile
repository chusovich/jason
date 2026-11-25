deploy:
    sudo nixos-rebuild switch --flake .#jason --target-host root@192.168.10.131 --option sandbox false --option filter-syscalls false
