# aibrain.wiki 部署记录

本目录是 `aibrain.wiki/zzz` 中转站的部署配置和诊断脚本。仓库其余源码来自 [QuantumNous/new-api](https://github.com/QuantumNous/new-api)，基于发布版 `v1.0.0-rc.53`（提交 `0143253591179419b6a1a374ee8e350018dd6c66`）。保留上游的许可证、版权声明和项目标识。

当前部署使用固定摘要的官方镜像，不需要从此源码构建。`setup-zzz.sh`、`zzz-acme.conf`、`zzz-live.conf` 和 `zzz-activate.sh` 是此前的部署记录，引用了指定域名、服务器路径和已有站点配置；不要在其他环境直接执行，修改前应审阅并备份现有配置。

`inspect_zzz.py` 是只读配置检查脚本；`verify_topenrouter.py` 会从服务器本地数据库读取渠道凭证，并向 TopenRouter 发起模型列表请求。两者都应仅在已授权的服务器环境中运行。

API 令牌、管理员密码、运行时密钥、证书私钥、服务器数据库和日志不包含在仓库中。中转站的上游连通性和站内定价需要单独验证；本目录本身不代表已完成商业运营配置。
