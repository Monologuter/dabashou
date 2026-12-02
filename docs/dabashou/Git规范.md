# Git 规范

适用于搭把手的三个仓库：`dabashou`、`dabashou-hbb_common`、`dabashou-server`。

## 1. 克隆之后要做的设置

在每个仓库里执行一次（`hbb_common` 作为子模块时，在 `libs/hbb_common` 目录里也要执行）：

```sh
# 启用仓库自带的检查钩子
git config core.hooksPath .githooks

# 上游只读，防止误推
git remote add upstream <对应的 RustDesk 仓库地址>      # 已经有就跳过
git remote set-url --push upstream DISABLED

# 上游的标签单独放在 upstream/ 前缀下，不和自己的标签混在一起
git config remote.upstream.tagOpt --no-tags
git config --add remote.upstream.fetch '+refs/tags/*:refs/tags/upstream/*'
```

三个仓库对应的上游：

| 仓库 | 上游 |
|---|---|
| `dabashou` | `https://github.com/rustdesk/rustdesk.git` |
| `dabashou-hbb_common` | `https://github.com/rustdesk/hbb_common.git` |
| `dabashou-server` | `https://github.com/rustdesk/rustdesk-server.git` |

## 2. 分支

| 分支 | 用途 | 规则 |
|---|---|---|
| `main` | 唯一的长期分支，始终可编译 | 不直接提交，只通过合并请求进入 |
| `feat/…`、`fix/…`、`docs/…`、`chore/…` | 日常开发 | 从 `main` 拉出，合并后删除 |
| `sync/upstream-<版本>` | 合并上游的某个发布版 | 见第 5 节 |
| `release/<主.次>` | 给已发布的旧版本打补丁 | 需要时才建 |

合并方式：

- 日常分支用**压缩合并**，一个分支在 `main` 上是一个提交。
- `sync/upstream-…` 分支用**普通合并**，保留合并提交。压缩会丢掉与上游的祖先关系，下次同步时所有改动都会重新冲突。

合并请求的标题和描述按第 3 节提交信息的格式写。仓库设置为合并时直接用它们作为提交的第一行和正文，所以标题写错，`main` 上的提交信息就是错的。

## 3. 提交信息

```
<类型>(<范围>): <中文摘要>

<正文：为什么这样改，有什么需要注意>
```

示例：

```
feat(ui): 新增设计规范层

统一定义颜色、字号、间距、圆角和动效时长。深浅两套颜色
注册到现有主题上，新界面通过 context.dbsColors 读取。
```

**类型**

| 类型 | 用于 |
|---|---|
| `feat` | 新功能 |
| `fix` | 修复缺陷 |
| `docs` | 只改文档 |
| `refactor` | 不改变行为的重构 |
| `perf` | 性能改进 |
| `test` | 只改测试 |
| `build` | 构建脚本、依赖、子模块指针 |
| `ci` | 自动化流程 |
| `chore` | 其他杂项，包括合并上游 |
| `revert` | 回退之前的提交 |

**范围**是模块的短名，小写英文，可以省略。常用的有：`ui`、`core`、`net`、`video`、`input`、`brand`、`macos`、`windows`、`deps`、`git`、`hbbs`、`hbbr`、`account`。

**摘要**

- 用中文，说清楚做了什么。
- 不超过 50 个字符，末尾不加句号。

**正文**

- 与第一行之间空一行。
- 写原因和需要注意的地方，不复述代码。

**两类固定写法**

```
chore(upstream): 合并上游 RustDesk 1.5.4
build(deps): 更新 hbb_common 到 bf34562
```

`git merge` 和 `git revert` 自动生成的英文信息不符合格式，提交时要改写。

**作者**

提交作者用项目约定的署名，在仓库里设置，不用全局配置：

```sh
git config user.name "<署名>"
git config user.email "<邮箱>"
```

**检查**

`.githooks/commit-msg` 会在提交时检查上面的格式。它还会读取本地的禁用词表 `.git/info/commit-banned-words`（每行一个正则表达式，不进版本库），提交信息里出现表中的词会被拒绝。

## 4. 子模块 `libs/hbb_common`

- 客户端的 `libs/hbb_common` 指向 `dabashou-hbb_common` 的 `main` 分支。
- 改 `hbb_common` 分两步：
  1. 在 `dabashou-hbb_common` 里发合并请求，合并进它的 `main`。
  2. 在客户端里用一个单独的提交更新指针，提交信息写 `build(deps): 更新 hbb_common 到 <短哈希>`，正文概述带进来的改动。
- 客户端 `main` 上的指针必须指向 `hbb_common` 的 `main` 上已经推送的提交。`.githooks/pre-push` 会检查这一点。
- 服务端仓库里也有一份 `libs/hbb_common`，目前仍指向上游，而且比客户端用的提交旧。等服务端需要改协议时再切到 `dabashou-hbb_common`。

日常操作：

```sh
git clone --recurse-submodules <地址>          # 克隆时带上子模块
git submodule update --init --recursive        # 切换分支后同步子模块
git config submodule.recurse true              # 让 pull、checkout 自动带上子模块
git config diff.submodule log                  # 差异里显示子模块包含的提交
```

## 5. 跟进上游

**原则**

- 只合并上游的正式发布版标签，不跟它的主干和每日构建。
- 用合并，不用变基。`main` 是已经发布的历史，不改写。
- 安全修复等不了下一个发布版时，用 `git cherry-pick -x` 单独摘取，提交信息按本规范改写，正文保留 `-x` 自动加上的来源说明。

**步骤**（以客户端同步到 1.5.4 为例）

```sh
# 1. 先同步 hbb_common：找到上游客户端 1.5.4 所用的 hbb_common 提交
git fetch upstream
git ls-tree upstream/1.5.4 libs/hbb_common          # 输出里的哈希就是它

#    在 dabashou-hbb_common 里建同步分支，合并那个提交，发合并请求（普通合并）
cd libs/hbb_common
git fetch upstream && git switch -c sync/upstream-1.5.4 origin/main
git merge <上一步的哈希>

# 2. 回到客户端，建同步分支，合并上游标签
cd ../..
git switch -c sync/upstream-1.5.4 origin/main
git merge upstream/1.5.4
#    解决冲突；子模块指针改为指向 dabashou-hbb_common 的 main 上的新提交

# 3. 重新生成桥接代码，编译，运行测试

# 4. 推送分支，发合并请求，用普通合并
```

服务端按它自己的发布版本单独同步，步骤相同。

**同步记录**

每次同步在下表里加一行。

| 日期 | 仓库 | 上游版本 | 上游提交 | 说明 |
|---|---|---|---|---|
| 2026-12-01 | dabashou | 1.5.3 | `95cca3f6` | 初始基线 |
| 2026-12-01 | dabashou-hbb_common | 客户端 1.5.3 所用 | `fae47e0` | 初始基线 |
| 2026-12-01 | dabashou-server | 1.1.16 | `73523b3` | 初始基线 |

## 6. 标签与版本

- 上游的标签放在 `upstream/` 前缀下，例如 `upstream/1.5.3`。每次同步后把对应的基线标签推到 `origin`，其余的留在本地。
- 自己的版本用语义化版本，标签形如 `v0.1.0`，预发布用 `v0.1.0-beta.1`。第一次对外发布构建时开始打，在那之前不打。
- 只用附注标签（`git tag -a`），说明里写明基于上游的哪个版本。
- 已经推送的标签不改动、不删除。
- 程序内部的版本号（`Cargo.toml`、`pubspec.yaml`）沿用上游基线的版本号。RustDesk 的协议会根据对端的版本号判断对端支持哪些功能，改小会让对端被当成很旧的版本。

发布页（安装包、更新说明）等第一次对外发布时再建立流程。

## 7. 分支保护

三个仓库的 `main` 在 GitHub 上设置为：

- 必须通过合并请求进入，不要求他人审批
- 禁止强制推送，禁止删除
- 对管理员同样生效
- 不要求线性历史（合并上游需要合并提交）

仓库设置：允许压缩合并和普通合并，关闭变基合并，合并后自动删除分支。

`v*` 和 `upstream/*` 标签设置为只能创建，不能改动和删除。

自动检查（编译、测试、提交信息格式）还没有接入。上游自带的自动构建流程依赖 RustDesk 自己的密钥，在这里已经整体停用；接入自己的流程后，把它们设为合并的必要条件。
