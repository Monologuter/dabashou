# 搭把手（Dabashou）

一款开源的远程控制软件，支持 macOS 和 Windows，基于 [RustDesk](https://github.com/rustdesk/rustdesk) 开发。

> [!Caution]
> **滥用免责声明**：开发者不认可也不支持任何不道德或非法的使用方式。未经授权的访问、控制或侵犯他人隐私，都严格违反本项目的准则。作者不对任何滥用行为负责。

## 状态

项目处于早期阶段，还不能日常使用。

目前完成的是工程框架：改名、macOS 上的构建环境、界面的设计规范层。程序的功能与 RustDesk 1.5.3 基本相同，但默认不连接任何服务器，需要自己在本地启动服务端才能使用。Windows 上还没有编译验证过。

## 目标

- 流畅：在常见网络下稳定达到 60 帧。
- 简单：帮别人远程处理问题时，对方不需要注册账号，步骤尽量少。
- 好看：重新设计界面，两个平台外观一致。

第一个阶段要做好的场景是「远程协助他人」。

## 与 RustDesk 的关系

搭把手是 RustDesk 1.5.3 的分支，核心能力来自 RustDesk，在此致谢。它不是 RustDesk 的官方产品，与 RustDesk 的开发者没有关联。

`docs/` 目录下除 `dabashou/` 以外的文件，是上游 RustDesk 的原始文档。

## 仓库

| 仓库 | 内容 |
|---|---|
| [dabashou](https://github.com/Monologuter/dabashou) | 客户端和项目文档（本仓库） |
| [dabashou-hbb_common](https://github.com/Monologuter/dabashou-hbb_common) | 客户端与服务端共用的协议与网络库，是本仓库的子模块 |
| [dabashou-server](https://github.com/Monologuter/dabashou-server) | 信令与中继服务端，账号服务也在其中 |

## 文档

- [架构说明](docs/dabashou/架构说明.md)：各部分的职责、相互关系、改动约定
- [开发环境搭建](docs/dabashou/开发环境搭建.md)：怎么把它编译出来并在本地联调
- [改名与标识](docs/dabashou/改名与标识.md)：从 RustDesk 改名时改了什么、没改什么
- [Git 规范](docs/dabashou/Git规范.md)：分支、提交信息、跟进上游、标签

## 构建

```sh
git clone --recurse-submodules https://github.com/Monologuter/dabashou.git
```

之后的步骤见[开发环境搭建](docs/dabashou/开发环境搭建.md)。

## 许可证

[AGPL-3.0](LICENCE)，与 RustDesk 相同。
