#set -e
brew install ack
brew install baresip
brew install bat
#brew install ewm-ng
brew install bvi
#brew install caddy
#brew install cmake
brew install colima
brew install coreutils
brew install cowsay
# brew install ctags # swapping out for universal-ctags
brew install curl
brew install dep
brew install direnv
brew install displayplacer
brew install duckdb
brew install editorconfig
brew install elixir
brew install eqnxio/equinox/release-tool
brew install erlang
brew install etcd
brew install fd
brew install findutils
brew install fortune
brew install fzy
brew install fx
brew install gifsicle
brew install gh
brew install git
brew install git-secrets
brew install git-lfs
brew install gnu-sed
brew install homebrew/core/go
brew install goose
brew install goreleaser/tap/goreleaser
brew install graphviz
brew install grpcurl
brew install hugo
#brew install hyperkit
brew install id3lib
brew install imagemagick
brew install id3tool
brew install iftop
brew install ipcalc
brew install jless
brew install jq
brew install k3d
brew install kubectx
brew install kubernetes-cli
brew install kubernetes-helm
brew install lft
brew install libcouchbase
brew install libffi
brew install libyaml
brew install lolcat
brew install lua
brew install luarocks
brew install stylua
brew install markdown
brew install mosh
brew install code-minimap
brew install mpv
brew install mysql
brew install neofetch
brew install packer
brew install pgformatter
brew install pidof
brew install ncdu
brew install ncdu
brew install ngrep
brew install nsq
brew install openssl
brew install opencv
brew install operator-sdk
brew install peco
brew install pgcli
brew install pg_top
brew install pkgconfig
brew install pyenv
brew install pipenv
brew install postgresql
brew install prettier
brew install proctools
brew install protobuf
brew install pssh
brew install pstree
brew install pv
brew install uv
brew install python
brew install python3
brew install rbenv ruby-build rbenv-vars
brew install redis
brew install restic
#brew install riak
brew install ripgrep
brew install rust
brew install sevenzip
brew install sshuttle
brew install sipcalc
brew install sipp
brew install sox
brew install sngrep
brew install ssh-copy-id
brew install stern
brew install stuntman
brew install telnet
brew install tldr
brew install terminal-notifier
#brew install terraform
brew install tfenv
brew install tidy-html5
brew install tmate
brew install ttygif
brew install tmux
brew install tmux-xpanes
brew install tree
brew install broot
brew install vault
brew install vaulted
brew install watch
brew install wdiff
brew install wget
brew install yarn
brew install youtube-dl
brew install yq
brew install zsh
brew install yamllint

brew install node@10
brew link --force node@10

# install universal-ctags, which has golang support
brew install --HEAD universal-ctags/universal-ctags/universal-ctags

# Hack fonts
brew install --cask font-iosevka-term-nerd-font
brew install --cask font-bitstream-vera-sans-mono-nerd-font
brew install --cask font-ubuntu-nerd-font
brew install --cask font-aurulent-sans-mono-nerd-font
brew install --cask font-code-new-roman-nerd-font



#brew install --cask ngrok

# grump
brew tap dhulihan/grump
brew install grump

# wireshark
brew install wireshark wireshark-app

brew install tree-sitter tree-sitter-cli

# gcloud
brew tap caskroom/cask
brew install google-cloud-sdk

# kubeval
brew tap garethr/kubeval
brew install kubeval

brew install minikube

#brew install --cask gitify

brew install neovim/neovim/neovim
brew install --cask goneovim # UI app

brew tap wata727/tflint
brew install tflint

brew install bitbar

# cask install macvim since it has the .app
brew install --cask macvim

brew install ericm/stonks/stonks

# Sierra
brew install reattach-to-user-namespace

# java stuff
brew install java # afterwards you must `sudo ln -sfn /opt/homebrew/opt/openjdk/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk.jdk`
brew install logstash
brew install kafka

brew install --cask imagemagick
brew install ffmpeg

brew install graphicsmagick

brew tap filippo.io/age https://filippo.io/age
brew install age

brew install --cask vlc

brew install derailed/k9s/k9s
brew install rainbarf

# go-swagger
brew tap go-swagger/go-swagger
brew install go-swagger

# kudo
brew tap kudobuilder/tap
brew install kudo-cli

# buf
brew tap bufbuild/buf
brew install buf

# task builds
brew install go-task/tap/go-task

# rectangle windows manager
brew install --cask rectangle

# monitor control
brew install --cask monitorcontrol

brew install achannarasappa/tap/ticker

# brew install netdata

# lagrange gemini GUI client
brew tap skyjake/lagrange
brew install lagrange

# amfora gemini CLI client
brew tap makeworld-the-better-one/tap
brew install amfora

# bloom grpc client
brew install --cask bloomrpc

brew tap johanhaleby/kubetail && brew install kubetail

brew install txn2/tap/kubefwd

# dive - osx docker image inspection
brew tap wagoodman/dive
brew install dive

brew install --cask gimp

brew tap incu6us/homebrew-tap
brew install incu6us/homebrew-tap/goimports-reviser

brew install tunneltodev/tap/tunnelto

brew install mike-engel/jwt-cli/jwt-cli

brew install --cask keycastr

brew install pngpaste

brew install krzko/tap/otelgen

brew install copilot-cli

brew install --cask keepassxc

brew install anomalyco/tap/opencode

brew install witr

brew install bento

brew install ariga/tap/atlas

# mysql cli alternative
brew install mycli

brew install xo/xo/usql

brew install awscurl

brew install --cask macdown

brew install --cask handy

brew install --cask stats
