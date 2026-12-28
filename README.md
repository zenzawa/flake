# Celluloid

for celluloid import dots/celluloid.conf in preferences input configuration file

# Firefox

firefox colors:
Toolbar color: #e3e3e3
background color: #f0d1f1
search bar color: #ffffff
tab highlight color: #e6e8fd
popup text: #4117ee
toolbar icons and text: #4117ee
background tab text color: #ffffff
search text: #4117ee
popup background: #ffffff

# Yomitan

Open zen/firefox.

Navigate to about:addons.

Select Extensions.

Click the extension you want to configure.

Find Run on sites with restrictions or Access your data for all websites (depending on the extension).

Enable Allow access to file URLs if that option is available

# Zen

about:support
about:cache
about:config
about:preferences

# Steam

## to install

check `system/steam.nix` and `system/config.nix`

## other stuff

In Steam, open a game’s Properties → Launch Options and set:
`nvidia-offload %command%`

with mangohud:

`MANGOHUD_CONFIG=fps,gpu_name,gpu_stats mangohud nvidia-offload %command%`

### toggle mangohud

`Right Shift + F12`

### remote play

Steam → Settings → Remote Play → turn on Enable Remote Play.
Under Advanced Host Options, you can turn on hardware encoding and pick network settings.

# Deepseek harness

I also have this problem when using Node.js provided by nixpkgs on macOS arm64, and... --expose-internalsIt seems to be ineffective. Essentially, it doesn't support the nixpkgs self-compiled node binary. Solution:

- Install fnm (Node.js version manager) via nixpkgs or other channels.
- fnm install 26Install node 26
- Using direnv .envrcEnable node 26 in the deepseek git repo:

```
# .envrc file
eval "$(fnm env --shell bash)"
fnm use 26 >/dev/null

sudo swapoff /dev/nvme0n1p5
```

Finally, you can `.git/info/excludeAdd` the `untrack` option to your `.envrc` file to prevent accidental commits. This cleanly resolves the node binary issue.

### Plugins

- Archive Manager https://github.com/michengai/dsh-archive-manager
- Better Sidebar https://github.com/omdsh-dev/DSH-better-sidebar
- Claude Code Style https://github.com/Nwflower/dsh-claude-style
- Codex Subscription https://github.com/wsl043/dsh-codex-subscription
- dafy-whale-theme https://github.com/yryd/dafy-whale-theme https://github.com/zenzawa/dafy-whale-theme
- dshmarket https://github.com/dsh-market/dsh-market
- dsh-free-search https://github.com/DDDMUC/dsh-free-search
- milk https://github.com/zenzawa/milk
- dsh-mobile https://github.com/saya-ch/dsh-mobile
- no telemetry https://github.com/scarletkc/dsh-no-telemetry
- sameko https://github.com/zenzawa/sameko




# Distrobox

```
distrobox create --name barch \      
  --image quay.io/toolbx/arch-toolbox:latest \
  --home ~/Documents/barch \
  --additional-flags "--device nvidia.com/gpu=all --security-opt=label=disable"


```

## 

add this to `.zshrc` of barch

```
export CUDA_HOME=/opt/cuda
export PATH=$CUDA_HOME/bin:$PATH
export LD_LIBRARY_PATH=$CUDA_HOME/lib64:$LD_LIBRARY_PATH
PATH="/home/zenzawa/Documents/barch/.local/bin:$PATH"

```

##

install the following in barch
- cuda
- ninja
- cmake
