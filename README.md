# k-desktop-menubar

K1324 · 应用菜单栏 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

原生应用菜单栏绑定器，按窗口存活态与顶层菜单数量上限原子替换菜单栏并递增代际版本号。

## 架构与安装

根门面 [`desktop_menubar.k`](desktop_menubar.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import desktop_menubar;`：

```sh
k add kense-labs/k-desktop-menubar --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](desktop_menubar.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：窗口存活态、顶层菜单数与最大槽位组合共 40 组菜单栏设置验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
