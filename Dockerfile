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

# Rails 8.0.2をインストール
RUN gem install rails -v 8.0.2

# アプリケーションのソースコードをコピー
COPY . .

# 依存関係をインストール
RUN bundle install

# ポート3000を公開
EXPOSE 3000

# サーバーを起動
CMD ["rails", "server", "-b", "0.0.0.0"]
