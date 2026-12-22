# dotfiles

[remarkablemark's](https://b.remarkabl.org/github) [dotfiles](https://dotfiles.github.io/).

## Prerequisites

> [!NOTE]
> My dotfiles are only compatible with macOS.

If you have SSH access to the repository, then [set up your SSH key](https://remarkablemark.org/blog/2020/04/13/avoid-ssh-passphrase/) and clone the repository:

```sh
git clone git@github.com:remarkablemark/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

Otherwise, clone the repository:

```sh
git clone https://github.com/remarkablemark/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

## Install

Run [install](https://github.com/remarkablemark/dotfiles/blob/master/install.sh):

```sh
./install.sh
```

If [Vundle](https://github.com/VundleVim/Vundle.vim) isn't installed, you can install it manually:

```sh
git clone https://github.com/VundleVim/Vundle.vim.git ~/dotfiles/vim/bundle/Vundle.vim
vim +PluginInstall +qall
```

If [YouCompleteMe](https://github.com/ycm-core/YouCompleteMe) isn't compiled, you can compile it manually:

```sh
python3 ~/dotfiles/vim/bundle/YouCompleteMe/install.py --all
```

## Shell

Verify the shell is `zsh`:

```sh
echo $SHELL
```

Reload the shell:

```sh
source ~/.zshrc
```

Or restart the shell:

```sh
exec -l $SHELL
```

## Vim

Reload vimrc in Vim:

```sh
vim ~/.vim/vimrc
```

```vim
:source %
```

## iTerm2

Load preferences: **iTerm2** > **Settings...** > **General** > **Settings** > **Load settings from a custom folder or URL**: `~/dotfiles/`

## Directory Structure

```sh
tree -I bundle
```

```
.
├── com.googlecode.iterm2.plist
├── gitignore
├── install.sh
├── LICENSE
├── powerline.tmux
├── README.md
├── RectangleConfig.json
├── tmux.conf
├── vim
│   ├── after
│   │   └── ftplugin
│   │       └── php.vim
│   ├── coc-settings.json
│   └── vimrc
├── yamllint
│   └── config.yml
├── zshenv
└── zshrc

5 directories, 14 files
```

## License

[MIT](LICENSE)
