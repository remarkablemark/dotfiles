#!/usr/bin/env bash

echo 'Setup start 🚀'

# check for macOS
if [[ $OSTYPE != 'darwin'* ]]; then
  echo "Expected macOS, but received $OSTYPE. Aborting installation."
  exit 1
fi

# disable last login message
touch ~/.hushlogin

# install brew
# https://brew.sh/
if [[ ! $(command -v brew) ]]; then
  echo 'Installing homebrew...'
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  # add Homebrew to PATH
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# brew casks
apps=(
  'brave-browser'
  'discord'
  'flux-app'
  'iterm2'
  'kap'
  'krita'
  'obs'
  'rectangle'
  'slack'
)

# install apps
for app in "${apps[@]}"; do
  if [[ ! $(brew list --cask | grep $app) ]]; then
  echo "Installing $app..."
  brew install --cask $app
fi
done

# install git
if [[ ! $(command -v git) ]]; then
  echo 'Installing git...'
  brew install git
fi

# install gh
if [[ ! $(command -v gh) ]]; then
  echo 'Installing gh...'
  brew install gh
fi

# install vim
if [[ ! $(command -v vim) ]]; then
  echo 'Installing vim...'
  brew install vim
fi

if [[ ! -d ~/.vim ]]; then
  mkdir -p ~/.vim
  ln -sf "$(pwd)/vim/after" ~/.vim/after
  ln -sf "$(pwd)/vim/bundle" ~/.vim/bundle
  ln -sf "$(pwd)/vim/vimrc" ~/.vim/vimrc
  ln -sf "$(pwd)/vim/coc-settings.json" ~/.vim/coc-settings.json
fi

# set up global git config
if [[ ! -f ~/.gitconfig ]]; then
  echo 'Setting up global git config...'
  ln -sf "$(pwd)/gitignore" ~/.gitignore
  git config --file .gitconfig core.editor $(which vim)
  git config --global include.path "$(pwd)/.gitconfig"
fi

# git config --global url.'https://'.insteadOf 'git://'
# git config --global --add url.'git@github.com:'.insteadOf 'https://github.com/'
# git config --global includeif.gitdir:~/.path=~/.gitconfig

# install git lfs
if [[ $(grep -L 'lfs' ~/.gitconfig) ]]; then
  echo 'Installing git lfs...'
  brew install git-lfs
  git lfs install
fi

# show global git config
git config --global --list | cat

# install zsh
if [[ ! $(command -v zsh) ]]; then
  echo 'Installing zsh...'
  brew install zsh
fi

# install Oh My Zsh
# https://github.com/ohmyzsh/ohmyzsh
if [[ ! -d ~/.oh-my-zsh/ ]]; then
  echo 'Installing Oh My Zsh...'
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# copy and update Oh My Zsh config
if [[ ! -f ~/.zshrc ]]; then
  # echo 'Copying and updating Oh My Zsh config...'
  # cat ~/.oh-my-zsh/templates/zshrc.zsh-template >> ~/.zshrc
  # sed -i '' 's/robbyrussell/sammy/' ~/.zshrc
  # echo '' >> ~/.zshrc
  # cat zshrc >> ~/.zshrc
  echo 'Symlinking Oh My Zsh...'
  ln -sf "$(pwd)/zshrc" ~/.zshrc
  ln -sf "$(pwd)/zshenv" ~/.zshenv
  source ~/.zshrc
fi

# install nvm
# https://github.com/nvm-sh/nvm#install--update-script
if [[ ! -d ~/.nvm/ ]]; then
  echo 'Installing nvm...'
  brew install nvm
  nvm alias default node

  # security: disable postinstall script
  npm config set ignore-scripts true
fi

# install Vundle
if [[ ! -d vim/bundle/Vundle.vim/ ]]; then
  echo 'Installing Vundle...'
  git clone https://github.com/VundleVim/Vundle.vim.git vim/bundle/Vundle.vim

  echo 'Installing Vim plugins via Vundle...'
  vim +PluginInstall +qa

  echo 'Installing Python/JavaScript extensions...'
  npm ci --prefix vim/bundle/coc.nvim/
  vim +'CocInstall -sync coc-pyright' +'CocInstall -sync coc-tsserver' +qa!

  echo 'Installing Go binaries...'
  vim +GoInstallBinaries +qa

  brew install ruff
  echo 'Vim plugins installed.'
fi

# install tmux
if [[ ! $(command -v tmux) ]]; then
  echo 'Installing tmux...'
  brew install tmux
fi

# install tmux wrapper for copying/pasting to session clipboard
if [[ ! $(command -v reattach-to-user-namespace) ]]; then
  echo 'Installing reattach-to-user-namespace...'
  brew install reattach-to-user-namespace
fi

echo 'Symlinking tmux config...'
ln -sf "$(pwd)/tmux.conf" ~/.tmux.conf
tmux source-file ~/.tmux.conf

# install imgcat
if [[ ! $(command -v imgcat) ]]; then
  echo 'Installing imgcat...'
  curl -fsSL https://iterm2.com/utilities/imgcat -o imgcat && chmod +x imgcat && mv imgcat $(brew --prefix)/bin/
fi

# install rbenv
if [[ ! $(command -v rbenv) ]]; then
  # ruby depends on openssl
  if [[ ! $(command -v openssl) ]]; then
    echo 'Installing openssl...'
    brew install openssl
  fi

  echo 'Installing rbenv...'
  brew install rbenv
fi

# install java 25
if [[ ! $(command -v java) ]]; then
  echo 'Installing Java...'
  brew install openjdk@25
  echo 'Symlink Java:'
  echo '  sudo ln -sfn $(brew --prefix openjdk@25)/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk.jdk'
fi

# compile Vim plugin YouCompleteMe
# https://github.com/ycm-core/YouCompleteMe#macos
if [[ $(grep 'YouCompleteMe' vimrc) != '' ]]; then
  echo 'Installing YCM dependencies...'
  brew install cmake python go

  if ! test -n $(find vim/bundle/YouCompleteMe/third_party/ycmd -type f -name "ycm_core*.so" -maxdepth 1); then
    echo 'Compiling YouCompleteMe...'
    python3 vim/bundle/YouCompleteMe/install.py --all # --ts-completer
  fi
fi

# install uv
if [[ ! $(command -v uv) ]]; then
  echo 'Installing uv...'
  brew install uv
fi

# install bat
if [[ ! $(command -v bat) ]]; then
  echo 'Installing bat...'
  brew install bat
fi

# install fzf
if [[ ! $(command -v fzf) ]]; then
  echo 'Installing fzf...'
  brew install fzf bat
fi

# install fd
if [[ ! $(command -v fd) ]]; then
  echo 'Installing fd...'
  brew install fd
fi

# install The Silver Searcher (ag)
if [[ ! $(command -v ag) ]]; then
  echo 'Installing The Silver Searcher...'
  brew install the_silver_searcher
fi

# install ripgrep (rg)
if [[ ! $(command -v rg) ]]; then
  echo 'Installing ripgrep...'
  brew install rg
fi

# install act
if [[ ! $(command -v act) ]]; then
  echo 'Installing act...'
  brew install act
fi

# install yamllint
if [[ ! $(command -v yamllint) ]]; then
  echo 'Installing yamllint...'
  brew install yamllint
  mkdir -p ~/.config/yamllint/
  ln -sf "$(pwd)/yamllint/config.yml " ~/.config/yamllint/config
fi

# restart shell
echo 'Setup end ✨'
exec -l $SHELL
