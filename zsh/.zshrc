# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="/Users/kelley/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in ~/.oh-my-zsh/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to automatically update without prompting.
# DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS=true

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in ~/.oh-my-zsh/plugins/*
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
    git
    z
)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
#<OLD>if [[ -n $SSH_CONNECTION ]]; then
if [[ $OSTYPE == darwin* && $CPUTYPE == "arm"64 ]]; then
  #export EDITOR='vim'
  #export EDITOR='/Users/kelley/nvim-macos/bin/nvim'
  #export EDITOR='/Users/kelley/.local/bin/lvim'
  #export EDITOR='/Applications/MacVim.app/Contents/bin/vim'
  #export EDITOR='/Users/kelley/nvim-macos-arm64/bin/nvim'
  #export EDITOR='/opt/homebrew/bin/nvim'
  export EDITOR='/Users/kelley/.local/share/bob/nvim-bin/nvim'
else
  #export EDITOR='/usr/local/bin/nvim'
  #export EDITOR='/Users/kelley/.local/bin/lvim'
  #export EDITOR='/usr/local/bin/nvim'
  export EDITOR='/Users/kelley/.local/share/bob/nvim-bin/nvim'
  #export EDITOR='/Users/kelley/nvim-macos/bin/nvim'
  #export EDITOR='/Applications/MacVim.app/Contents/bin/vim'
fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
#alias clean='rm -rf *~'
#alias dirs='dirs -v'
#alias cp='cp -i'
#alias ctags='/usr/local/bin/ctags' # use homebrew, not mac, for R
alias hist='history|tail -33'
alias m=make
#alias ll='latexmk -pdf -bibtex'
alias mvim='/Applications/MacVim.app/Contents/bin/mvim'
#alias lvim='/Users/kelley/.local/bin/lvim'
alias ggn='git grep -n'
alias ggni='git grep -n -i'

#if [[ $OSTYPE == darwin* && $CPUTYPE == arm64 ]]; then
#	alias nvim='/Users/kelley/nvim-macos-arm64/bin/nvim'
#else
#	alias nvim='/Users/kelley/nvim-macos-x86_64/bin/nvim'
#fi

#alias n=nota
#alias r='open -a R.app .'
alias rm='rm -i'
#alias R='open -a R.app .'
#alias rs='open -a Rstudio .'
alias skim='open -a skim'
#alias v='~/bin/v'
#alias vim='/Applications/MacVim.app/Contents/bin/vim'
#alias t='tmux a'
alias ',n'='PYTHONPATH=~/git/nota python3 -m nota'
#alias ',d'='PYTHONPATH=~/git/diarydek python3 -m diarydek'
alias ',da'='diarydek --database=~/Documents/diary/admin.db'
alias ',dr'='diarydek --database=~/Documents/diary/research.db'
#alias ',dw'='diarydek --database=~/Documents/diary/work.db'
alias ',dp'='diarydek --database=~/Documents/diary/personal.db'
#alias ',tc'='typst compile'
#alias ',r'='radian'

function ,dpw() {
    diarydek --database=~/Documents/diary/personal.db $* : weight
    /usr/local/bin/Rscript /Users/kelley/git/personal/health/weight/weight.R
    open /Users/kelley/weight.pdf
}
# ssh tries to attach to a tmux session on remote host
function ssht() {
    ssh $* -t '/usr/local/bin/tmux a || /usr/local/bin/tmux || /bin/zsh'
}

# prevent ctrl-d from killing the terminal.  I want this because I am
# in a ctrl-d habit in terminals, which kills a tmux session.
setopt ignore_eof

function Rmd() {
    R --no-save -e 'library(knitr); library(rmarkdown); rmarkdown::render("'$1'")' # , "pdf_document", encoding="UTF-8")'
}
# create a docx from an Rmarkdown file
function Rmdw() {
    R --no-save -e 'library(rmarkdown); render("'$1'", "word_document")'
}
# create html from an Rmarkdown file
function Rmdhtml() {
    R --no-save -e 'library(rmarkdown); render("'$1'", "html_document", encoding="UTF-8")'
}
function Rmdmd() {
    R --no-save -e 'library(rmarkdown); render("'$1'", "md_document", encoding="UTF-8")'
}
function Rmdpdf() {
    R --no-save -e 'library(rmarkdown); render("'$1'", "pdf_document", encoding="UTF-8")'
}


export PATH="/usr/local/bin:/usr/local/sbin:/Users/kelley/bin:$PATH"

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"


#[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

#alias julia=/Applications/Julia-1.10.app/Contents/Resources/julia/bin/julia
#function J() {
#    tmux  send-keys "vim $1" Enter \; \
#        split-window -v \; \
#        rename-window julia \; \
#        send-keys "julia" Enter \; \
#        select-pane -t 0 \; 
#        }

export _R_REGEX_MARK_NEW_RESULT_AS_BYTES_="TRUE"

#function joss() {
#    docker run --rm --volume $PWD:/data --user $(id -u):$(id -g) --env JOURNAL=joss openjournals/inara
#}


# nbf: add a file to a nb 'notebook'
function ,nbf {
    if [ $# -eq 1 ]
    then
        #echo "add to default notebook"
        cat $1 | nb add "$1" --title $1
        return
    fi
    if [ $# -eq 2 ]
    then
        #echo "add to default notebook $2"
        cat $1 | nb add "$2:$1" --title $1
        return
    fi
    echo "usage: nbf file_name [notebook_name]"
}

#<> # git triple action
#<> function ,g {
#<>     if [ $# -eq 0 ]
#<>     then
#<>         git add .
#<>         git commit -m "."
#<>         git push
#<>         return
#<>     else
#<>         git add .
#<>         git commit -m "$1 $2 $3 $4 $5 $6 $7 $8 $9 $10"
#<>         git push
#<>         return
#<>     fi
#<> }


#function ,nc() {
#    /usr/local/bin/Rscript /Users/kelley/bin/netcdf_preview.R $*
#}

source <(fzf --zsh)

# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

path=("${HOME}/.juliaup/bin" $path)
export PATH
# Tab completion for juliaup and julia channel selection
[ -f "${HOME}/.julia/juliaup/completions/zsh.zsh" ] && source "${HOME}/.julia/juliaup/completions/zsh.zsh"

# <<< juliaup initialize <<<
export INSTALL4J_JAVA_HOME=$(/usr/libexec/java_home)
#alias intrusion='cd ~/git/julia_flux'
#alias x120='cd ~/git/dal/teaching/x120'
#alias 3001='cd ~/git/dal/teaching/3001'
#function ,oa() {
#    git add .
#    git commit -m .
#    git push
#    echo "using Pkg;Pkg.add(url=\"https://github.com/dankelley/OceanAnalysis.jl\", rev=\"develop\")" | julia
#}
alias ,e='nvim'
alias ,ps='ps aux|grep'

#alias gp='git log --all --decorate --oneline --graph'
alias clean='\rm -f *~'
# I don't know where I defined the next, but I want these for
# bashmarks to work.
unalias l
unalias g
source ~/.local/bin/bashmarks.sh


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

alias ,w='Rscript -e "foghorn::cran_incoming(\"whalestrike\")"'
alias ,o='open'
alias ,rs=',o -a RStudio'
alias ,tmux='tmux new \; split-window -v'
