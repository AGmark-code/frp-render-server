# 使用轻量Linux系统
FROM alpine:latest

# 安装下载工具
RUN apk add --no-cache wget tar

# 下载FRP（版本必须与你的Windows客户端一致，这里用0.62.1）
ENV FRP_VERSION=0.62.1
RUN wget https://github.com/fatedier/frp/releases/download/v${FRP_VERSION}/frp_${FRP_VERSION}_linux_amd64.tar.gz \
    && tar -zxvf frp_${FRP_VERSION}_linux_amd64.tar.gz \
    && mv frp_${FRP_VERSION}_linux_amd64 /frp \
    && rm frp_${FRP_VERSION}_linux_amd64.tar.gz

# 复制本地的服务端配置文件到容器
COPY frps.toml /frp/frps.toml  # 注意：新版本FRP用toml格式，与客户端对应

# 开放FRP需要的端口（必须与配置文件一致）
EXPOSE 7000 7500 8080

# 启动FRP服务端
CMD ["/frp/frps", "-c", "/frp/frps.toml"]