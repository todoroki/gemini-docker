# ベースイメージとしてNode.js v20の軽量版を使用
FROM node:22.8.0-alpine3.20

# Gemini CLIの最新安定版をグローバルインストール
# @latestタグを指定することで、ビルド時に常に最新版を取得します
RUN npm install -g @google/gemini-cli@latest

# コンテナ内の作業ディレクトリを作成
WORKDIR /app

# デフォルトのコマンドとしてbashを起動するように設定
# (docker-compose.ymlで上書きして 'gemini' を直接起動します)
CMD ["bash"]