# nix-conf

Configuração declarativa do NixOS (flake-parts + Home Manager) para dois hosts com **Niri**, **Ambxst** e **NixVim**.

## Hosts

| Host | Perfil | Diferenças principais |
|---|---|---|
| `latitude` | Notebook (Intel) | Layout XKB `ie`, `keyd` para teclado externo Aitek, Bluetooth e escala do painel interno. |
| `myMachine` | Desktop (`limine`, AMD + NVIDIA) | Layout XKB `br(abnt2)`, driver NVIDIA, virtualização (libvirt) e descoberta dinâmica de monitores. |

Os inputs externos (`ambxst-conf`, `end4-conf`, `shell-conf`, `vim-conf`, `xournal-conf`, `biblio-ai`, `mesa-tomate-driver`) e os repositórios sincronizados (`Vault`, `Books`) apontam para a conta `joaoferraz4986-dot`.

O shell padrão é `ambxst`. Para testar o **end4-pC** (`end4-conf`), defina `desktop.profile.shell = "end4";` no host desejado (ex.: `hosts/latitude/default.nix`) e reconstrua com `./install.sh`.

## Estrutura

```text
.
├── flake.nix                  # Entradas do flake e composição flake-parts
├── flake.lock
├── install.sh                 # Validação e rebuild com inputs travados
├── hosts/
│   ├── common/desktop.nix     # Perfil compartilhado (Niri, Home Manager, Stylix)
│   ├── latitude/
│   └── my-machine/
├── home/livara/
│   ├── apps/                  # Aplicações, navegadores, Xournal++ e AppImage
│   ├── assets/
│   ├── desktop/               # Niri, monitores, sessão, Stylix e ícones Livara-Kora
│   └── services/sync.nix      # Sincronização do ~/Vault
├── modules/
│   ├── flake/                 # Checks e devShells
│   └── nixos/                 # Módulos do sistema por domínio
├── pkgs/                      # 9router, tema SDDM clockwork e patch do Nautilus
└── scripts/
    ├── generate-hardware.sh
    └── sync-xournalpp-config.sh
```

## Uso

Aplicar a configuração com os inputs travados em `flake.lock`:

```bash
./install.sh
```

Atualizar inputs explicitamente (faz backup automático do `flake.lock`):

```bash
NIX_CONF_UPDATE_FLAKE=1 ./install.sh
# ou apenas alguns inputs:
NIX_CONF_UPDATE_FLAKE=1 NIX_CONF_UPDATE_INPUTS="vim-conf shell-conf" ./install.sh
```

## Xournal++

Os arquivos editáveis ficam em `~/.config/xournalpp/` (semeados na ativação apenas se ausentes, preservando `defaultSaveName=%F`). Para sincronizar com o checkout do `xournal-conf`:

```bash
./scripts/sync-xournalpp-config.sh --push ~/Projects/xournal-conf
./scripts/sync-xournalpp-config.sh --pull ~/Projects/xournal-conf
```

## Validação

```bash
git diff --check
bash -n install.sh scripts/generate-hardware.sh scripts/sync-xournalpp-config.sh
nix flake check --no-update-lock-file
niri validate --config ~/.config/niri/config.kdl
```
