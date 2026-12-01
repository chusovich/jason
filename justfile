test:
    sudo nixos-rebuild test --flake .#jason --target-host root@jason --option sandbox false --option filter-syscalls false

deploy:
    sudo nixos-rebuild switch --flake .#jason --target-host root@jason --option sandbox false --option filter-syscalls false
