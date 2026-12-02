echo "alias.bash stands up"
# Basic
#---------------------------------------
alias cp="cp -i"
alias rm="rm -i"
alias mv="mv -i"
alias cl="clear"
alias sb="source ~/.bashrc"
alias sbp="source ~/.bash_profile"
alias pbcopy="xclip -selection c"
alias pbpaste="xclip -selection c -o"
alias pp="pwd | pbcopy"
alias open="xdg-open"
alias pdf="zathura --fork"
alias ls="ls -G --color=auto"
alias bat="batcat"
alias bash_color=". ${BASHDIR}/functions/color_check.bash"
alias clocate="locate ${PWD}"
alias eman="LANG=C man"
alias etldr="LANG=C tldr"
alias ipad="uxplay"
# マイクの入出力を調整(90%, 100%は65535)
MICRO_PHONE="alsa_input.usb-Fonglun_USB_PnP_Audio_Device_201807-00.mono-fallback"
alias miku-san="pacmd list-sources | grep $MICRO_PHONE -A 10"
alias miku-kun="pacmd set-source-volume $MICRO_PHONE 58981 && pacmd list-sources | grep $MICRO_PHONE -A 10"
# easy move using ghq
alias cf='cd $(ghq list --full-path | fzf)'
#---------------------------------------

# claude code
#---------------------------------------
alias ai='$(which claude)'
alias serena-mcp-add='claude mcp add serena -- uvx --from git+https://github.com/oraios/serena serena start-mcp-server --context claude-code --project "$(pwd)"'
alias terraform-mcp-add='claude mcp add terraform-mcp -s project --transport stdio -- docker run -i --rm hashicorp/terraform-mcp-server:0.4.0'
alias sentry-mcp-add='claude mcp add --transport http sentry https://mcp.sentry.dev/mcp'
export CLAUDE_CODE_NO_FLICKER=1
#---------------------------------------

# apt
#---------------------------------------
alias aptl="apt list --installed 2>/dev/null | grep"
alias aptgrade="sudo apt-get update && sudo apt-get -y upgrade"
#---------------------------------------

# git
#---------------------------------------
alias st="git st"
alias br="git br"
alias sw="git sw"
alias saru="git submodule update --recursive"
# stagingに上げられていない変更ファイル数をカウント
alias stcnt="git st --porcelain | grep '^ M' | wc -l"
alias gw="git wt"
# git wtの出力をBRANCH, PATH, HEAD順に並べ替えて表示
gwl() {
  git wt --json | jq -r '
    ["  BRANCH", "PATH", "HEAD"],
    (.[] | [(if .current then "* " else "  " end) + .branch, .path, .head])
    | @tsv
  ' | column -t -s $'\t'
}
wt() {
  gw "$(gwl | tail -n +2 | colorfield 1 BOLD_CYAN | fzf --ansi | awk '{print $2}')"
}
# デフォルトブランチ名を取得 (origin/HEAD から判別)
# origin/HEAD が未設定の場合は `git remote set-head origin --auto` を案内して失敗する
git-default-branch() {
  local ref
  if ! ref=$(git symbolic-ref refs/remotes/origin/HEAD --short 2>/dev/null); then
    echo "git-default-branch: origin/HEAD が設定されていません。" >&2
    echo "  次のコマンドで設定してください: git remote set-head origin --auto" >&2
    return 1
  fi
  echo "${ref#origin/}"
}
# リモートで削除済み(gone)のブランチとworktreeを一括削除
# 実体は bin/git-wt-clean (~/.local/bin にsymlink) — `git wt-clean` でも呼べる
# Usage: wt-clean [-n | -f]
#   (なし) 中身が既定ブランチかGitHubのPRに残っているものだけ消す。未コミットのファイルは確認してstashに退避
#          （untrackedの .worktrees/ .agents/ .claude/ CLAUDE.md .mcp.json .envrc だけなら確認せずに消す）
#   -n     判定だけ表示して終わる
#   -f     判定せずに強制削除 (git wt -D)  — 変更を破棄する
alias wt-clean="git wt-clean"
#---------------------------------------

# Vi
#---------------------------------------
alias vi="nvim -p" #p2にすると1つのファイルを開いた時も強制的に2つ目の無名ファイル出来る
alias ev="vi ~/.config/nvim/init.vim"
alias evi="vi ~/.vimrc"
alias eb="vi ~/.bashrc"
alias ebp="vi ~/.bash_profile"
alias hv="vi ~/config_master/vim/vim_info.md"
alias vz='vi $(fzf)' # down:ctrl-n, up:ctrl-p, double quotation is not working well
#---------------------------------------

# python
#---------------------------------------
alias f8="flake8"
alias pr='poetry run'
alias prp='poetry run python'
# pycharm
alias charm="pycharm . &"
# cursor
alias cs="cursor . &"
# atcoder
alias mp="cp -n ${KUMA_DIR}/atcoder_pr/generic_set/main.py ."
alias mpvi="mp && vi main.py"
alias posh="poetry shell;"
function hello_snake() {
  touch exec.sh
  touch input.dat
  chmod +x ./exec.sh ./input.dat
  echo "python main.py < input.dat |& tee ^a" > ./exec.sh
  cp -n ${KUMA_DIR}/atcoder_pr/generic_set/main.py . && vi main.py
}
#---------------------------------------

# python/Django
#---------------------------------------
alias manage="python manage.py"
alias pymm="bash ${BASHDIR}/functions/python_migrater/python_migrater.bash"
alias testk="python manage.py test --keep"
# poshする前
alias pshell='poetry run python ./manage.py shell_plus'
# posh前提
alias shell='python ./manage.py shell_plus'
#---------------------------------------

# ruby
#---------------------------------------
alias gem="rbenv exec gem"
#---------------------------------------

# for Docker
#---------------------------------------
alias dc="docker compose"
alias d='docker'
alias docas='d stop $(docker ps -q)'
# alias dimg='d inspect $1 | grep -w "Image"'
alias dcr='dc run --rm'
alias dcl='dc logs -f --tail 100 -t'
# フォーマットした形でコンテナを全表示
alias dops='d ps -a --format "table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dcps='dc ps -a --format "table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}"'
# 終了済のコンテナを全て削除
alias docrm='d ps -a -q -f status=exited | xargs docker rm'
function dnet() {
  printf "%-12s %-25s %-8s %-8s %s\n" "NETWORK ID" "NAME" "DRIVER" "SCOPE" "SUBNET"
  docker network ls --format "{{.ID}}\t{{.Name}}\t{{.Driver}}\t{{.Scope}}" \
    | while IFS=$'\t' read -r id name driver scope; do
      subnet=$(docker network inspect "$id" --format="{{range .IPAM.Config}}{{.Subnet}} {{end}}" | tr -d ' ')
      printf "%-12s %-25s %-8s %-8s %s\n" "$id" "$name" "$driver" "$scope" "$subnet"
    done
}
alias lzd="lazydocker"
#---------------------------------------

# for GitHub
#---------------------------------------
alias webpr="gh pr create --web"
# 前提: gh extension install seachicken/gh-poi
alias gpoi="gh poi"
# 現在ブランチの最新失敗runで、失敗jobだけ再実行して watch する
# Usage: ghrr [run_id]
#   引数なし: 現在ブランチの最新failure runを自動取得
#   引数あり: 指定した run_id を再実行
ghrr() {
  local run_id="$1"
  if [[ -z "$run_id" ]]; then
    local branch
    branch=$(git branch --show-current) || return 1
    run_id=$(gh run list --branch "$branch" --status failure --limit 1 --json databaseId -q '.[0].databaseId')
    if [[ -z "$run_id" ]]; then
      echo "ghrr: ブランチ '$branch' に失敗runが見つかりません" >&2
      return 1
    fi
    echo "ghrr: run_id=$run_id (branch=$branch)"
  fi
  gh run rerun "$run_id" --failed && gh run watch "$run_id"
}
#---------------------------------------

# for zenn
#---------------------------------------
alias new="new:article"
#---------------------------------------

# for nvidia
#---------------------------------------
alias gpu="nvidia-smi -l"
#---------------------------------------

# for kubectl
#---------------------------------------
alias k='kubectl'
complete -F __start_kubectl k
alias kn='kubectl -n'
# STATUSがRunningでない or READYが揃っていないPodだけ表示 (例: kbad -A / kbad -n lapras)
kbad() {
  kubectl get po "$@" | awk '
    NR==1 { for (i=1; i<=NF; i++) { if ($i=="READY") r=i; if ($i=="STATUS") s=i }; print; next }
    { split($r, a, "/") }
    $s!="Running" || a[1]!=a[2]
  '
}
# viddy等の子bashからも呼べるようにする (例: viddy --shell bash 'kbad -A')
export -f kbad
# herdrでk8s監視用タブ(nodes / not working pods)を開く
# 新タブも同じcwdで開くので、direnvでそのディレクトリのKUBECONFIGが読み込まれる
_kmon_open_tab() {
  local label=$1 cmd=$2 out pane_id
  out=$(herdr tab create --workspace "$HERDR_WORKSPACE_ID" --cwd "$PWD" --label "$label" --no-focus) || return 1
  pane_id=$(jq -r '.result.root_pane.pane_id' <<<"$out")
  herdr pane run "$pane_id" "$cmd" >/dev/null
}
kmon() {
  if [[ "${HERDR_ENV:-}" != 1 ]]; then
    echo "kmon: herdrのpane内で実行してください" >&2
    return 1
  fi
  _kmon_open_tab "nodes" "kmetrics" &&
    _kmon_open_tab "not working pods" "viddy --shell bash 'kbad -A'"
}
#---------------------------------------

# for reviewdog
#---------------------------------------
alias reviewdog='./bin/reviewdog'
#---------------------------------------

# for circleci
#---------------------------------------
alias cic='circleci'
#---------------------------------------

# for java
#---------------------------------------
runjava() {
  local filename=$(basename "$1" .java)
  javac "$filename.java" && java "$filename"
}
alias rj='runjava'
#---------------------------------------

# for AWS
#---------------------------------------
# 現在のAPI呼び出しに使用されている認証情報の身元確認(IAMユーザー、IAMロール、Federated Userなど)
alias iam="aws sts get-caller-identity --query Arn --output text"
alias awssts="aws sts get-caller-identity"
alias ssol="aws sso login --sso-session my-sso"
#---------------------------------------

# for pnpm
#---------------------------------------
alias pn='pnpm'
#---------------------------------------

function share_history {
  # 最後に実行したコマンドを履歴ファイルに追記
  history -a
  # メモリ上のコマンド履歴を消去
  history -c
  # 履歴ファイルからメモリへコマンド履歴を読み込む
  history -r
}
# 上記の一連の処理を、プロンプト表示前に（＝何かコマンドを実行することに）実行する
PROMPT_COMMAND="share_history; $PROMPT_COMMAND"
# bashのプロセスを終了する時に、メモリ上の履歴を履歴ファイルに追記する、という動作を停止する
# （history -aによって代替されるため）
shopt -u histappend
alias ghqp='ghq list -p | fzf | tr -d "\n" | xclip -selection clipboard'
