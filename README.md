# boilerplate

新しいリポジトリの初期ファイル一式。
エージェント向けの指示（`AGENTS.md`）、ADR の置き場、コントリビューションガイド、Issue / PR テンプレート、ライセンス、コミット来歴の検査フックを含む。

## 新しいリポジトリを作ったら

このリポジトリをテンプレートにして新しいリポジトリを作り、clone した後に次を実行する。

```console
./setup.sh
```

`<owner>/<repo>` は `origin` の URL から読み取る。
`origin` がない場合は `./setup.sh <owner>/<repo>` と引数で渡す。
作業ツリーに未コミットの変更があると、何もせずに終了する。

setup.sh は次を行い、最後に自分自身を削除する。

| 対象 | 変更内容 |
|---|---|
| 追跡中の全テキストファイル | `Tiryoh/boilerplate` を新しい `<owner>/<repo>` に、`cd boilerplate` を `cd <repo>` に置き換える |
| `LICENSE` | 著作権表示の年を今年にする |
| `README.md` | この README を、リポジトリ名の見出しだけの README に置き換える |
| `commit-msg` フック | `prek install`（なければ `pre-commit install`）を実行する |

実行後に表示される次の箇所は、手で埋める。

- `CONTRIBUTING.md` の TODO コメント（開発環境のセットアップ手順、英語版と日本語版）
- `LICENSE` の著作権者名

最後に `git diff` を確認してコミットする。

## 置き換えないもの

`.pre-commit-config.yaml` と `AGENTS.md` にある `Tiryoh/commit-provenance` は、共有のフックと規則への参照なので、そのまま使う。

## 置き換え箇所を増やすとき

テンプレート固有の値を含むファイルを追加したら、setup.sh の置き換え処理と、この README の表を更新する。
