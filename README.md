# 商品管理API

Spring Bootで構築された、シンプルな商品管理APIです。

## 概要

このプロジェクトは、商品を管理するためのRESTful APIです。商品の作成と取得を行うエンドポイントを提供します。Spring Boot、Spring Data JPAを使用し、データベースにはPostgreSQLを利用しています。

## 前提条件

*   Java 17 以降
*   Maven 3.2 以降
*   Docker (任意、データベースのセットアップに利用)

## 実行方法

### Maven を使用してコマンドラインから実行

Spring Boot Mavenプラグインを使用してアプリケーションを実行できます。

```bash
mvn spring-boot:run
```

アプリケーションはポート `8080` で起動します。

### データベース設定

このアプリケーションはPostgreSQLデータベースを使用します。接続情報は `application.properties` ファイルで設定するか、以下の環境変数を設定することで変更できます。

*   `DB_HOST`: データベースのホスト名 (デフォルト: `localhost`)
*   `DB_PORT`: データベースのポート番号 (デフォルト: `5432`)
*   `DB_NAME`: データベース名 (デフォルト: `products_db`)
*   `DB_USER`: ユーザー名 (デフォルト: `user`)
*   `DB_PASSWORD`: パスワード (デフォルト: `password`)

プロジェクトには `docker-compose.yml` が含まれており、以下のコマンドで簡単にPostgreSQLデータベースを起動できます。

```bash
docker-compose up -d
```

これにより、デフォルト設定でPostgreSQLコンテナが起動します。

### IDEから実行

お使いのIDEからアプリケーションを実行することも可能です。プロジェクトをMavenプロジェクトとしてインポートし、`ProductApiApplication` クラスを実行してください。

## テスト方法

プロジェクトのルートディレクトリで以下のコマンドを実行すると、テストが実行されます。

```bash
mvn test
```
