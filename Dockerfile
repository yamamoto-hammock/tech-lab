# Ruby 3.4.4の公式イメージを使用
FROM ruby:3.4.4

# 必要なパッケージをインストール
RUN apt-get update -qq && apt-get install -y \
    build-essential \
    libpq-dev \
    nodejs \
    npm \
    && rm -rf /var/lib/apt/lists/*

# 作業ディレクトリを設定
WORKDIR /app

# Rails は開発時にローカルパスからインストールするため、ここではスキップ

# アプリケーションのソースコードをコピー
COPY . .

# Bundler のインストール先を設定（依存関係はコンテナ起動時にインストールする）
RUN bundle config set path '/usr/local/bundle'

# ポート3000を公開
EXPOSE 3000

# サーバーを起動
CMD ["rails", "server", "-b", "0.0.0.0"]
