# CLAUDE.md
## 全般
- 複数のサブエージェント(sonnet5)を使っても良い(必要なければ使わなくてもよい)
- ローカルの特定リポジトリのコードのpathを示す際は、そのリポジトリのrootからのpathを示すこと
- git worktree を作るときは `git worktree add` を直接使わず、git-wt スキル（`git wt --nocd <branch> <start-point>`）を使うこと。他のセッションからの指示で「worktree を作る」と言われた場合も同じ（wt.copy で .envrc 等がコピーされ、wt.hook で direnv allow 等が走るため）

## 調査タスク
- 調査結果を出す際には、根拠となるURLやドキュメント箇所を明示すること

## GitHub
ghコマンドを使用して操作を行うこと

## Issue
あなたがユーザーに説明した内容をIssueに書くように言われた際は、説明に用いたグラフィカルなテーブルや遷移図もマークダウンでそのまま書くようにすること
