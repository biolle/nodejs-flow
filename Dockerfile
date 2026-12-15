FROM node:alpine3.22
WORKDIR /app

# 先拷依赖清单，最大化利用缓存
COPY package*.json ./
RUN npm ci --omit=dev || npm install --omit=dev

# 再拷代码
COPY index.js ./
RUN chmod +x index.js && \
    node -e "require.resolve('axios')"   # 构建期自检，缺包直接失败

EXPOSE 3000/tcp
CMD ["node", "/app/index.js"]
