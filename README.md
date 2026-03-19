\# Windows Minecraft 服务端启动脚本



一个智能的 Windows 批处理脚本，自动识别服务端类型并启动 Minecraft 服务器。



\## 功能特性



\- ✅ \*\*自动识别服务端类型\*\*：支持 Forge / Fabric / 旧版 Fabric

\- ✅ \*\*自定义内存分配\*\*：交互式输入最小/最大内存（GB）

\- ✅ \*\*UTF-8 编码支持\*\*：自动设置中文环境

\- ✅ \*\*智能错误提示\*\*：Java 检测、文件缺失提醒



\## 使用方法



1\. 将 `start.bat` 放入服务端目录（与 `fabric-server-\*.jar` 或 `libraries` 文件夹同级）

2\. 双击运行 `start.bat`

3\. 按提示输入内存配置（直接回车使用默认 2G/4G）

4\. 脚本自动识别服务端类型并启动



\## 支持的服务端类型



| 类型 | 识别特征 |

|------|----------|

| Fabric 新版 | `fabric-server-mc.\*-loader.\*-launcher.\*.jar` |

| Fabric 旧版 | `fabric-server-launch.jar` |

| Forge | `libraries/net/minecraftforge/forge/\*/forge-\*-server.jar` |



\## 环境要求



\- Windows 7 或更高版本

\- Java 17 或更高版本

\- 已安装 Forge 或 Fabric 服务端文件





\## 开源协议



MIT License



Copyright (c) 2026 VGDFBFGDNGFVDCSDDCD



Permission is hereby granted, free of charge, to any person obtaining a copy

of this software and associated documentation files (the "Software"), to deal

in the Software without restriction, including without limitation the rights

to use, copy, modify, merge, publish, distribute, sublicense, and/or sell

copies of the Software, and to permit persons to whom the Software is

furnished to do so, subject to the following conditions:



The above copyright notice and this permission notice shall be included in all

copies or substantial portions of the Software.



THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR

IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,

FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE

AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER

LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,

OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE

SOFTWARE.



