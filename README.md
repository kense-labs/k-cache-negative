# k-cache-negative

K0690 · 空结果缓存 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

空结果(Negative)缓存防穿透引擎，在短 TTL 内记住不存在的键并拦截重复回源，过期自动失效，容量有界。

## 架构与安装

根门面 [`cache_negative.k`](cache_negative.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cache_negative;`：

```sh
k add kense-labs/k-cache-negative --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](cache_negative.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：TTL 0..3、查询时刻 0..4 与键存在状态共 36 组空结果缓存测试。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
