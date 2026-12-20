# k-web-sitemap

K0457 · 站点地图 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Sitemaps 0.9 XML 站点地图渲染与校验：强制绝对 http/https URL、XML 实体转义、优先级 0..10 与条目上限。

## 架构与安装

根门面 [`web_sitemap.k`](web_sitemap.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import web_sitemap;`：

```sh
k add kense-labs/k-web-sitemap --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](web_sitemap.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法绝对 URL、含 & 特殊字符转义、相对路径拒绝、优先级边界 0..11 与条数上限。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
