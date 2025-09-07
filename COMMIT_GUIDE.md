# GitHubへのコミット方法

このプロジェクトをGitHubにコミット（アップロード）する方法を説明します。

## 前提条件

*   ご自身のPCに [Git](https://git-scm.com/) がインストールされていること。
*   GitHubのアカウントをお持ちであること。

---

### 手順1: ローカルリポジトリの作成と最初のコミット

お使いのターミナル（コマンドプロンプトやPowerShellなど）で、このプロジェクトのルートディレクトリ (`c:\Data\code\webAPI_sandbox`) に移動して、以下のコマンドを順番に実行します。

1.  **Gitリポジトリを初期化する**
    これにより、カレントディレクトリがGitで管理されるようになります。`.git` という隠しフォルダが作成されます。

    ```bash
    git init
    ```

2.  **すべてのファイルをステージングする**
    `.gitignore` に記載されているファイル（`target`フォルダなど）を除き、プロジェクト内のすべてのファイルをコミットの対象に追加します。

    ```bash
    git add .
    ```

3.  **最初のコミットを作成する**
    ステージングしたファイルのスナップショットを、メッセージ付きでローカルリポジトリに保存します。

    ```bash
    git commit -m "Initial commit"
    ```

### 手順2: GitHub上で新しいリポジトリを作成

1.  [GitHub](https://github.com/)にログインし、[https://github.com/new](https://github.com/new) にアクセスして新しいリポジトリを作成します。
2.  **"Repository name"** に好きなリポジトリ名（例: `product-api`）を入力します。
3.  **"Public"** または **"Private"** を選択します。
4.  **「Create repository」** ボタンをクリックします。
    **注意:** `README` や `.gitignore` を自動で追加するチェックボックスは、今回はチェックしないでください。

### 手順3: ローカルリポジトリをGitHubにプッシュ

GitHubでリポジトリを作成すると、いくつかのコマンドが表示されます。その中の **"...or push an existing repository from the command line"** の下にあるコマンドを、ターミナルで実行します。

1.  **リモートリポジトリを登録する**
    ローカルリポジトリに、プッシュ先となるGitHubリポジトリのURLを `origin` という名前で登録します。`<YOUR_GITHUB_USERNAME>` と `<YOUR_REPOSITORY_NAME>` はご自身のものに置き換えてください。

    ```bash
    git remote add origin https://github.com/<YOUR_GITHUB_USERNAME>/<YOUR_REPOSITORY_NAME>.git
    ```

2.  **ブランチ名を `main` に変更する (推奨)**
    最近のGitでは、デフォルトブランチ名として `master` の代わりに `main` を使うことが推奨されています。

    ```bash
    git branch -m main
    ```

3.  **GitHubにプッシュする**
    ローカルの `main` ブランチの内容を、リモートの `origin` （GitHub）にアップロードします。`-u` オプションにより、次回から `git push` だけで同じ場所にプッシュできるようになります。

    ```bash
    git push -u origin main
    ```

これで、プロジェクトのコードがGitHubにアップロードされます。
