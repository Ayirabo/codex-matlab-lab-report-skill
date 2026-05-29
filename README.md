# matlab-lab-report Codex Skill 使用说明

`matlab-lab-report` 是一个面向 MATLAB / 软件类课程实验的 Codex Skill。它的目标是帮助 Codex 在实验项目中完成以下工作：

- 阅读实验指导书、PPT、PDF、代码框架和示例代码；
- 提取实验目的、任务要求、评分点和提交要求；
- 补全或修改 MATLAB 代码；
- 调用 MATLAB 运行实验代码；
- 读取生成的结果图、CSV、MAT 文件或运行日志；
- 根据真实实验结果生成中文实验报告；
- 在需要时生成 LaTeX 报告、Word 报告或提交压缩包。

本 Skill 的核心原则是：

> 可以主动执行，但不能伪造结果。

如果代码没有成功运行，Codex 必须明确说明失败原因，不能把未验证结果写成真实实验结果。

需要提前说明的是，本 Skill 只是制作者尝试开发的一个小尝试，有诸多不完善的地方，实际使用仅供参考。制作者希望使用者能构建更加适合自己的 Skill，学会创建这种工作流的意义大于使用本 Skill 的意义。

---

## 1. 适用场景

本 Skill 适合以下任务：

- MATLAB 课程实验；
- 通信、雷达、信号处理、图像处理、数值计算等软件实验；
- 提供实验指导书、PPT、PDF、代码框架和数据文件的课程作业；
- 需要根据结果图和结果数据撰写实验报告的任务；
- 需要生成中文 LaTeX 或 Word 实验报告的任务。

不建议用于以下任务：

- 与实验无关的普通聊天任务；
- 没有任何实验材料、代码或数据支持的报告生成；
- 需要伪造运行结果、实验数据或截图的任务；
- 需要修改原始数据、删除实验材料或破坏模板格式的任务。

---

## 2. 目录结构

推荐的 Skill 目录结构如下：

```text
matlab-lab-report/
├── SKILL.md
├── references/
│   ├── report_rules.md
│   ├── matlab_run_rules.md
│   └── result_analysis.md
├── assets/
│   └── report_template.tex
└── scripts/
    └── run_matlab_windows.sh
```

各部分作用如下：

| 文件或目录 | 作用 |
|---|---|
| `SKILL.md` | Skill 的核心说明文件，描述 Skill 的用途、触发场景、默认工作流程和硬性规则。 |
| `references/` | 存放详细规则，例如报告写作规则、MATLAB 运行规则、结果分析规则等。 |
| `assets/` | 存放模板资源，例如默认 LaTeX 实验报告模板、学校实验报告模板等。 |
| `scripts/` | 存放可执行脚本，例如从 WSL 调用 Windows MATLAB 的脚本。 |

---

## 3. 安装方法

### 3.1 方式一：复制安装

将 `matlab-lab-report` 文件夹复制到 Codex 的用户 Skill 目录：

```bash
mkdir -p ~/.agents/skills
cp -r matlab-lab-report ~/.agents/skills/
```

安装后目录应类似：

```text
~/.agents/skills/
└── matlab-lab-report/
    ├── SKILL.md
    ├── references/
    ├── assets/
    └── scripts/
```

### 3.2 方式二：软链接安装

如果希望后续方便修改和更新，可以使用软链接：

```bash
mkdir -p ~/.agents/skills
ln -s /path/to/codex-matlab-lab-report-skill/matlab-lab-report \
      ~/.agents/skills/matlab-lab-report
```

其中：

```text
/path/to/codex-matlab-lab-report-skill
```

需要替换为本机实际存放 Skill 项目的路径。

---

## 4. 检查是否安装成功

进入任意项目目录，启动 Codex：

```bash
cd /path/to/your/project
codex
```

在 Codex 中输入：

```text
/skills
```

如果列表中出现：

```text
matlab-lab-report
```

说明安装成功。

也可以显式调用：

```text
$matlab-lab-report

不要修改文件。请说明这个 skill 会如何处理一个 MATLAB 实验项目。
```

---

## 5. 推荐项目结构

对于一个 MATLAB 实验项目，推荐使用如下结构：

```text
project/
├── AGENTS.md
├── lab_instruction.pdf
├── lab_slides.pptx
├── main.m
├── data/
├── figures/
├── results/
└── report/
```

其中：

- `lab_instruction.pdf`：实验指导书；
- `lab_slides.pptx`：实验 PPT；
- `main.m`：实验主程序；
- `data/`：实验数据；
- `figures/`：结果图；
- `results/`：结果数据、CSV、MAT 文件或日志；
- `report/`：实验报告源文件和最终报告；
- `AGENTS.md`：当前项目的特殊约束。

---

## 6. 基本使用流程

### 6.1 第一步：进入实验项目目录

```bash
cd /path/to/your/matlab/lab/project
codex
```

如果项目位于 Windows 磁盘，并且在 WSL 中访问，可以使用类似路径：

```bash
cd /mnt/<drive-letter>/path/to/project
codex
```

其中 `<drive-letter>` 需要替换为实际盘符，例如 `c`、`d`、`e` 等。

---

### 6.2 第二步：先让 Codex 只阅读项目

建议第一轮不要直接修改代码，而是先让 Codex 理解项目：

```text
$matlab-lab-report

请阅读当前目录下的实验指导书、PPT、PDF、MATLAB 代码和数据文件。先不要修改文件。请总结：
1. 实验任务是什么；
2. 当前文件结构是什么；
3. 哪些代码可能是主程序；
4. 需要生成哪些结果；
5. 报告应该包含哪些内容；
6. 下一步建议怎么做。
```

---

### 6.3 第三步：允许 Codex 修改代码

确认分析合理后，可以继续输入：

```text
$matlab-lab-report

根据刚才的分析，开始补全或修改 MATLAB 代码。允许创建 figures/、results/、report/ 目录。运行 MATLAB 前先说明入口脚本和运行命令。
```

---

### 6.4 第四步：运行 MATLAB 并检查结果

如果 MATLAB 路径已经配置好，可以让 Codex 调用脚本运行：

```text
$matlab-lab-report

请使用 skill 中的 scripts/run_matlab_windows.sh 运行主程序，并检查 figures/ 和 results/ 是否生成。
```

---

### 6.5 第五步：生成报告

实验结果生成后，可以继续要求：

```text
$matlab-lab-report

请根据实验指导书、MATLAB 代码、figures/ 中的结果图和 results/ 中的结果文件，生成 report/report.tex。报告使用中文，包含实验目的、实验原理、程序设计、参数设置、结果与分析、误差分析和总结。
```

---

## 7. MATLAB 路径配置

如果 Codex 运行在 WSL 中，而 MATLAB 安装在 Windows 上，需要让 WSL 知道 MATLAB 的启动程序位置。

### 7.1 临时配置

在 WSL 中设置：

```bash
export MATLAB_CMD='<MATLAB_EXE_PATH>'
```

其中 `<MATLAB_EXE_PATH>` 需要替换为实际 MATLAB 启动程序路径，例如：

```text
C:\Program Files\MATLAB\R20XXx\bin\matlab.exe
```

或者其他实际安装路径。

### 7.2 永久配置

可以将以下内容写入 `~/.bashrc`：

```bash
export MATLAB_CMD='<MATLAB_EXE_PATH>'
```

然后执行：

```bash
source ~/.bashrc
```

### 7.3 测试 MATLAB 调用

进入实验项目目录后执行：

```bash
~/.agents/skills/matlab-lab-report/scripts/run_matlab_windows.sh main.m
```

如果运行成功，说明 WSL 已经能够调用 Windows MATLAB。

---

## 8. 代理配置说明

如果使用 Codex 需要代理，建议只在 WSL 内部配置代理，不要在 Windows 系统环境变量中全局写入 `HTTP_PROXY` 或 `HTTPS_PROXY`。

可在 `~/.bashrc` 中添加：

```bash
proxy_on() {
    export http_proxy=http://<PROXY_HOST>:<PROXY_PORT>
    export https_proxy=http://<PROXY_HOST>:<PROXY_PORT>
    export HTTP_PROXY=http://<PROXY_HOST>:<PROXY_PORT>
    export HTTPS_PROXY=http://<PROXY_HOST>:<PROXY_PORT>
    echo "WSL proxy enabled"
}

proxy_off() {
    unset http_proxy https_proxy HTTP_PROXY HTTPS_PROXY
    unset all_proxy ALL_PROXY no_proxy NO_PROXY
    echo "WSL proxy disabled"
}

proxy_status() {
    echo "http_proxy=$http_proxy"
    echo "https_proxy=$https_proxy"
    echo "HTTP_PROXY=$HTTP_PROXY"
    echo "HTTPS_PROXY=$HTTPS_PROXY"
}
```

其中：

- `<PROXY_HOST>` 替换为代理主机地址；
- `<PROXY_PORT>` 替换为代理端口。

使用 Codex 前：

```bash
proxy_on
codex
```

使用国内软件源安装软件时，建议关闭代理：

```bash
proxy_off
sudo apt update
sudo apt install <package-name>
```

---

## 9. AGENTS.md 示例

Skill 是通用流程，`AGENTS.md` 用来描述当前实验项目的特殊要求。

例如，某个雷达实验项目可以创建：

```markdown
# Project Instructions

这是一个 MATLAB 实验项目。

- 报告使用中文。
- 图像保存到 figures/。
- 数值结果保存到 results/。
- 报告源文件保存到 report/。
- 不要修改 raw_data/ 目录。
- 结果分析必须包含理论值、实测值和误差来源。
- 附录只放核心代码，除非实验要求必须放完整代码。
- 不要伪造实验结果，未运行成功的结果必须标注未验证。
```

这样 Codex 会同时参考：

- `matlab-lab-report` Skill 的通用实验流程；
- 当前项目 `AGENTS.md` 的特殊约束。

---

## 10. 常见问题

### 10.1 Codex 找不到 Skill

检查以下内容：

```bash
ls ~/.agents/skills
ls ~/.agents/skills/matlab-lab-report
head ~/.agents/skills/matlab-lab-report/SKILL.md
```

确认：

- 文件夹名为 `matlab-lab-report`；
- 文件名为 `SKILL.md`；
- `SKILL.md` 顶部包含正确的 YAML 头部；
- 重启 Codex 后再次输入 `/skills`。

---

### 10.2 Codex 能改代码，但不能运行 MATLAB

通常是 MATLAB 路径没有配置。请检查：

```bash
echo "$MATLAB_CMD"
```

并确认该路径指向 Windows 中的 `matlab.exe`。

---

### 10.3 运行 MATLAB 时提示路径错误

可能原因包括：

- 结果目录不存在；
- 脚本中使用了错误的相对路径；
- Windows MATLAB 无法访问当前目录；
- 文件名或目录名包含特殊字符导致路径解析失败。

建议先确保代码中自动创建：

```matlab
if ~exist('figures', 'dir')
    mkdir('figures');
end

if ~exist('results', 'dir')
    mkdir('results');
end
```

---

### 10.4 apt 安装软件时出现 403

如果使用国内镜像源时出现 403，可尝试强制使用 IPv4：

```bash
sudo apt -o Acquire::ForceIPv4=true update
sudo apt -o Acquire::ForceIPv4=true install <package-name>
```

也可以永久设置：

```bash
echo 'Acquire::ForceIPv4 "true";' | sudo tee /etc/apt/apt.conf.d/99force-ipv4
```

---

### 10.5 报告中出现未经验证的结果

应要求 Codex 明确区分：

- 已真实运行并生成的结果；
- 代码逻辑推导出的预期结果；
- 尚未运行或尚未验证的结果。

可以提示：

```text
请检查报告中所有实验结果是否都有真实输出文件支持。没有真实输出支持的内容必须标注“未验证”。
```

---

## 11. 分享方式

### 11.1 打包为 zip

在 Skill 项目根目录执行：

```bash
zip -r matlab-lab-report-skill.zip matlab-lab-report
```

然后将 `matlab-lab-report-skill.zip` 分享给其他用户。

### 11.2 通过 Git 仓库分享

也可以将项目上传到 Git 仓库。推荐结构为：

```text
codex-matlab-lab-report-skill/
├── matlab-lab-report/
│   ├── SKILL.md
│   ├── references/
│   ├── assets/
│   └── scripts/
├── README.md
└── LICENSE
```

使用者 clone 后，将 `matlab-lab-report/` 复制或软链接到：

```text
~/.agents/skills/
```

即可使用。

---

## 12. 注意事项

- 使用本 Skill 生成的代码和报告必须由用户审核。
- 不要用本 Skill 伪造实验数据、实验结果或运行日志。
- 分享 Skill 时不要包含个人路径、代理端口、学号姓名、私有课程资料或 MATLAB 授权信息。
- 若使用学校或课程模板，请确认该模板允许分享。
- 若项目中包含实验数据，应确认数据是否可以公开。

---

## 13. 推荐使用提示词

### 13.1 只读分析

```text
$matlab-lab-report

请阅读当前目录下的实验指导书、PPT、PDF、MATLAB 代码和数据文件。不要修改文件。请总结实验任务、当前文件结构、可能的主程序、需要生成的结果和下一步计划。
```

### 13.2 修改代码

```text
$matlab-lab-report

根据实验要求补全 MATLAB 代码。允许创建 figures/、results/ 和 report/ 目录。修改后请说明改动了哪些文件，以及预期生成哪些结果。
```

### 13.3 运行实验

```text
$matlab-lab-report

请使用 skill 中的 MATLAB 运行规则运行主程序。运行后检查 figures/ 和 results/ 中是否生成结果文件，并总结运行结果。
```

### 13.4 生成报告

```text
$matlab-lab-report

请根据实验指导书、MATLAB 代码、结果图和结果数据生成中文实验报告。报告需要包含实验目的、实验原理、程序设计、参数设置、结果与分析、误差分析和总结。
```
