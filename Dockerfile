# 基础镜像
FROM node:20-alpine

# 工作目录
WORKDIR /usr/src/app

# 先拷贝依赖清单，利用缓存分层
COPY package*.json ./

# 安装生产依赖
RUN npm install --omit=dev

# 拷贝源码
COPY . .

# 使用非 root 用户运行（node 镜像自带 node 用户）
USER node

# 暴露端口
EXPOSE 3000

# 启动命令
CMD ["node", "index.js"]
