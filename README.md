# 图像隐真与示假技术文献集

> 检索时间：2026-08-26 ｜ 来源：arXiv API ｜ 共 177 篇

图像**隐真**（隐藏真目标）与**示假**（伪造假目标）技术的 arXiv 文献集，按 11 个主题分类整理，
每篇附一句话说明它在技术体系中的位置。

## 快速开始（两条命令拿到全部 177 篇）

```bash
git clone https://github.com/zniihgnexy/image-camouflage-deception-literature.git
cd image-camouflage-deception-literature && ./download_papers.sh
```

跑完即得到与原始整理者**完全一致**的文献库：177 篇 PDF，按 11 个主题分目录，
文件名统一为 `arXivID_论文标题.pdf`。约 1.8GB，6 并发下约 5-10 分钟。

本仓库**不含 PDF**：一是约 1.8GB 超出 GitHub 合理体积，二是 arXiv 的
perpetual non-exclusive license 不授予第三方再分发权。脚本从 arXiv 官方拉取，
既合规也保证拿到的是最新版本。

### 脚本用法

| 命令 | 作用 |
|---|---|
| `./download_papers.sh` | 下载全部（默认 4 并发） |
| `./download_papers.sh -j 8` | 提高到 8 并发（请勿更高，避免被 arXiv 限流） |
| `./download_papers.sh -o ~/papers` | 下载到指定目录 |
| `./download_papers.sh --verify` | 只校验完整性，不下载 |
| `./download_papers.sh -h` | 查看帮助 |

- **可重复运行**：已下载的自动跳过，只补缺失项。中途断网直接重跑即可续传。
- **失败自动重试** 3 次，并校验每个文件确为完整 PDF（>10KB 且以 `%PDF` 开头）。
- **依赖**：`python3` + `curl`（macOS / Linux 自带）。Windows 请在 Git Bash 或 WSL 中运行。

## 仓库文件

| 文件 | 说明 |
|---|---|
| `README.md` | 本索引：分类、阅读路线、每篇一句话说明 |
| `papers.json` | 177 篇结构化元数据（ID / 标题 / 作者 / 日期 / 分类 / URL） |
| `references.bib` | BibTeX 条目，可直接 `\input` 到论文 |
| `search_queries.md` | 全部 40 条 arXiv 检索式，便于复现与增量更新 |
| `download_papers.sh` | 一键重建 PDF 文献库 |

## 术语对照

| 中文 | 英文关键词（检索用） |
|---|---|
| 隐真（隐藏真目标） | camouflage / concealment / cloaking / hiding attack / vanishing attack / evasion |
| 示假（伪造假目标） | deception / decoy / object fabrication / appearing attack / phantom / creation attack |
| 伪装效果评估 | camouflaged object detection (COD) / detectability / seamlessness |
| 物理可实现性 | physical adversarial / printable / multi-view robust / differentiable rendering |

## 建议阅读路线

1. **建立框架** → `01_综述`：先读 2209.15179（十年综述）+ 2305.01074（监控场景）确定技术分类。
2. **隐真主线** → `02` 车辆三维伪装（FCA→DTA→ACTIVE→RAUCA→3DGS）是方法演进最清晰的一条线。
3. **示假主线** → `08` 从 DPatch/TOG 到 object-fabrication，再看 `09` 遥感假目标植入。
4. **多模态** → `04` 红外与跨模态，是当前论文增量最快、最容易做出新贡献的方向。
5. **评估与反制** → `11` + `06` 里的 SeamCam / 2207.02963，用来设计实验与失效分析。

---

## 综述 / Surveys（14 篇）

> 入门与框架：先读这一批建立“隐真—示假”的技术地图。

| arXiv | 年份 | 标题 | 说明 |
|---|---|---|---|
| [2012.13581](https://arxiv.org/abs/2012.13581) | 2020 | Camouflaged Object Detection and Tracking: A Survey | 伪装目标检测与跟踪早期综述。 |
| [2209.08984](https://arxiv.org/abs/2209.08984) | 2022 | An Overview on the Generation and Detection of Synthetic and Manipulated Satellite Images | 合成/篡改卫星影像的生成与检测综述——遥感示假必读。 |
| [2209.14262](https://arxiv.org/abs/2209.14262) | 2022 | A Survey on Physical Adversarial Attack in Computer Vision | 计算机视觉物理对抗攻击综述，按传感器模态与攻击载体分类。 |
| [2209.15179](https://arxiv.org/abs/2209.15179) | 2022 | Physical Adversarial Attack meets Computer Vision: A Decade Survey | 十年物理对抗攻击综述，隐真/示假两条技术线的总体分类框架来源。 |
| [2211.01671](https://arxiv.org/abs/2211.01671) | 2022 | Visual Adversarial Attacks and Defenses in the Physical World: A Survey | 物理世界视觉攻防综述，攻防对照写得较系统。 |
| [2212.09360](https://arxiv.org/abs/2212.09360) | 2022 | AI Security for Geoscience and Remote Sensing: Challenges and Future Trends | 地球科学与遥感的 AI 安全综述，遥感隐真示假的领域切入点。 |
| [2305.01074](https://arxiv.org/abs/2305.01074) | 2023 | Physical Adversarial Attacks for Surveillance: A Survey | 面向监控场景（人/车检测）的物理对抗攻击综述，与隐真需求最贴合。 |
| [2308.06173](https://arxiv.org/abs/2308.06173) | 2023 | Physical Adversarial Attacks For Camera-based Smart Systems: Current Trends, Categorization, Applications, Research Challenges, and Future Outlook | 面向相机智能系统的物理攻击综述，含应用场景与开放问题。 |
| [2309.03899](https://arxiv.org/abs/2309.03899) | 2023 | The Making and Breaking of Camouflage | 从生物伪装原理出发分析“伪装的形成与破解”，可作理论依据。 |
| [2311.01473](https://arxiv.org/abs/2311.01473) | 2023 | Adversarial Examples in the Physical World: A Survey | 物理世界对抗样本综述，强调物理可实现性约束（打印、光照、视角）。 |
| [2403.17881](https://arxiv.org/abs/2403.17881) | 2024 | Deepfake Generation and Detection: A Benchmark and Survey | Deepfake 生成与检测 benchmark + 综述，示假一侧的方法总览。 |
| [2408.14562](https://arxiv.org/abs/2408.14562) | 2024 | A Survey of Camouflaged Object Detection and Beyond | 伪装目标检测（COD）综述，是隐真效果评估的“红方”能力边界。 |
| [2411.09749](https://arxiv.org/abs/2411.09749) | 2024 | RenderBender: A Survey on Adversarial Attacks Using Differentiable Rendering | 可微渲染驱动的对抗攻击综述——3D 伪装生成的方法论主线。 |
| [2411.19537](https://arxiv.org/abs/2411.19537) | 2024 | Deepfake Media Generation and Detection in the Generative AI Era: A Survey and Outlook | 生成式 AI 时代的 deepfake 生成与检测综述（较新）。 |

## 隐真 / 车辆对抗伪装 / VehicleCamouflage（21 篇）

> 车辆/装备级三维对抗伪装：可微渲染 → 全覆盖纹理 → 多视角与光照鲁棒 → 3DGS 时代。

| arXiv | 年份 | 标题 | 说明 |
|---|---|---|---|
| [1909.04326](https://arxiv.org/abs/1909.04326) | 2019 | Universal Physical Camouflage Attacks on Object Detectors | UPC：最早的通用物理伪装攻击之一，把伪装做成可穿戴/可贴附纹理。 |
| [2003.08757](https://arxiv.org/abs/2003.08757) | 2020 | Adversarial Camouflage: Hiding Physical-World Attacks with Natural Styles | AdvCam：用自然风格迁移把物理攻击“藏”成正常纹理，隐真的风格化思路。 |
| [2007.16118](https://arxiv.org/abs/2007.16118) | 2020 | Physical Adversarial Attack on Vehicle Detector in the Carla Simulator | 在 CARLA 仿真器里做车辆检测器物理攻击，仿真评估范式。 |
| [2103.01050](https://arxiv.org/abs/2103.01050) | 2021 | Dual Attention Suppression Attack: Generate Adversarial Camouflage in Physical World | DAS：双重注意力抑制攻击，同时抑制模型注意力与人眼注意力，隐真经典。 |
| [2109.00124](https://arxiv.org/abs/2109.00124) | 2021 | Learning Coated Adversarial Camouflages for Object Detectors | Coated adversarial camouflage：涂覆式伪装。 |
| [2109.07193](https://arxiv.org/abs/2109.07193) | 2021 | FCA: Learning a 3D Full-coverage Vehicle Camouflage for Multi-view Physical Adversarial Attack | FCA：三维全覆盖车辆伪装，多视角物理攻击的代表工作。 |
| [2203.09831](https://arxiv.org/abs/2203.09831) | 2022 | DTA: Physical Camouflage Attacks using Differentiable Transformation Network | DTA：用可微变换网络把伪装贴到真实车体，解决渲染-现实差距。 |
| [2210.08870](https://arxiv.org/abs/2210.08870) | 2022 | Differential Evolution based Dual Adversarial Camouflage: Fooling Human Eyes and Object Detectors | 差分进化双重伪装：同时骗过人眼和检测器（隐真的双目标形式化）。 |
| [2308.07009](https://arxiv.org/abs/2308.07009) | 2023 | ACTIVE: Towards Highly Transferable 3D Physical Camouflage for Universal and Robust Vehicle Evasion | ACTIVE：可迁移的 3D 物理伪装，通用性强。 |
| [2402.13575](https://arxiv.org/abs/2402.13575) | 2024 | Flexible Physical Camouflage Generation Based on a Differential Approach | 基于可微方法的柔性物理伪装生成。 |
| [2402.15853](https://arxiv.org/abs/2402.15853) | 2024 | RAUCA: A Novel Physical Adversarial Attack on Vehicle Detectors via Robust and Accurate Camouflage Generation | RAUCA：鲁棒且精确的车辆伪装生成，含环境特征渲染。 |
| [2409.17963](https://arxiv.org/abs/2409.17963) | 2024 | CNCA: Toward Customizable and Natural Generation of Adversarial Camouflage for Vehicle Detectors | CNCA：借扩散模型生成“自然可控”的对抗伪装，兼顾人眼不可疑。 |
| [2410.21443](https://arxiv.org/abs/2410.21443) | 2024 | TACO: Adversarial Camouflage Optimization on Trucks to Fool Object Detectors | TACO：卡车伪装优化，实车尺度案例。 |
| [2411.10029](https://arxiv.org/abs/2411.10029) | 2024 | Toward Robust and Accurate Adversarial Camouflage Generation against Vehicle Detectors | RAUCA 的扩展/改进版，鲁棒性与精度进一步提升。 |
| [2505.04662](https://arxiv.org/abs/2505.04662) | 2025 | Crafting Physical Adversarial Examples by Combining Differentiable and Physically Based Renders | 结合可微渲染与基于物理的渲染（PBR）制作物理对抗样本。 |
| [2507.01367](https://arxiv.org/abs/2507.01367) | 2025 | 3D Gaussian Splatting Driven Multi-View Robust Physical Adversarial Camouflage Generation | 3D Gaussian Splatting 驱动的多视角鲁棒物理伪装生成。 |
| [2508.05414](https://arxiv.org/abs/2508.05414) | 2025 | Physical Adversarial Camouflage through Gradient Calibration and Regularization | 梯度校准与正则化提升物理伪装的可落地性。 |
| [2603.19456](https://arxiv.org/abs/2603.19456) | 2026 | In-the-Wild Camouflage Attack on Vehicle Detectors through Controllable Image Editing | 用可控图像编辑做“野外”车辆伪装攻击。 |
| [2603.26067](https://arxiv.org/abs/2603.26067) | 2026 | R-PGA: Robust Physical Adversarial Camouflage Generation via Relightable 3D Gaussian Splatting | R-PGA：可重光照 3DGS 生成物理伪装，处理光照变化。 |
| [2606.17711](https://arxiv.org/abs/2606.17711) | 2026 | Structured Adversarial Camouflage via Voronoi Diagrams | 用 Voronoi 图做结构化伪装图案生成，接近传统迷彩斑块设计。 |
| [2606.19736](https://arxiv.org/abs/2606.19736) | 2026 | VFACamou: View-Fused Adversarial Camouflage for Environment-Adaptive Physical Evasion | VFACamou：视图融合、随环境自适应的物理规避伪装。 |

## 隐真 / 人员服装与贴片 / PersonClothingPatch（22 篇）

> 人员级隐真：贴片 → 可形变衣物纹理 → 自然化生成（GAN/扩散）。

| arXiv | 年份 | 标题 | 说明 |
|---|---|---|---|
| [1712.09665](https://arxiv.org/abs/1712.09665) | 2017 | Adversarial Patch | Adversarial Patch 原始论文，示假/隐真贴片的起点。 |
| [1910.11099](https://arxiv.org/abs/1910.11099) | 2019 | Adversarial T-shirt! Evading Person Detectors in A Physical World | Adversarial T-shirt：可形变衣物上的物理攻击，经典。 |
| [1910.14667](https://arxiv.org/abs/1910.14667) | 2019 | Making an Invisibility Cloak: Real World Adversarial Attacks on Object Detectors | Invisibility Cloak：真实世界让人体检测失效。 |
| [2010.13070](https://arxiv.org/abs/2010.13070) | 2020 | Dynamic Adversarial Patch for Evading Object Detection Models | 动态对抗贴片，规避检测模型。 |
| [2011.13705](https://arxiv.org/abs/2011.13705) | 2020 | 3D Invisible Cloak | 3D Invisible Cloak：三维建模的隐身衣。 |
| [2012.12528](https://arxiv.org/abs/2012.12528) | 2020 | The Translucent Patch: A Physical and Universal Attack on Object Detectors | 半透明贴片攻击：物理通用攻击的另一形态。 |
| [2104.11101](https://arxiv.org/abs/2104.11101) | 2021 | Learning Transferable 3D Adversarial Cloaks for Deep Trained Detectors | 可迁移的 3D 对抗斗篷。 |
| [2203.03373](https://arxiv.org/abs/2203.03373) | 2022 | Adversarial Texture for Fooling Person Detectors in the Physical World | 对抗纹理（AdvTexture）：可覆盖任意形状衣物、多角度有效。 |
| [2207.07347](https://arxiv.org/abs/2207.07347) | 2022 | Feasibility of Inconspicuous GAN-generated Adversarial Patches against Object Detection | GAN 生成的“不显眼”贴片可行性研究。 |
| [2208.06962](https://arxiv.org/abs/2208.06962) | 2022 | InvisibiliTee: Angle-agnostic Cloaking from Person-Tracking Systems with a Tee | InvisibiliTee：角度无关的 T 恤隐匿。 |
| [2303.04238](https://arxiv.org/abs/2303.04238) | 2023 | Patch of Invisibility: Naturalistic Physical Black-Box Adversarial Attacks on Object Detectors | Patch of Invisibility：自然化黑盒物理攻击。 |
| [2305.11618](https://arxiv.org/abs/2305.11618) | 2023 | DAP: A Dynamic Adversarial Patch for Evading Person Detectors | DAP：动态对抗贴片。 |
| [2307.01778](https://arxiv.org/abs/2307.01778) | 2023 | Physically Realizable Natural-Looking Clothing Textures Evade Person Detectors via 3D Modeling | 物理可实现的“自然外观”衣物纹理，规避人体检测。 |
| [2307.08076](https://arxiv.org/abs/2307.08076) | 2023 | Diffusion to Confusion: Naturalistic Adversarial Patch Generation Based on Diffusion Model for Object Detector | Diffusion to Confusion：扩散模型生成自然贴片。 |
| [2312.16401](https://arxiv.org/abs/2312.16401) | 2023 | Natural Adversarial Patch Generation Method Based on Latent Diffusion Model | 潜扩散模型的自然对抗贴片生成。 |
| [2312.17431](https://arxiv.org/abs/2312.17431) | 2023 | MVPatch: More Vivid Patch for Adversarial Camouflaged Attacks on Object Detectors in the Physical World | MVPatch：更逼真自然的伪装贴片。 |
| [2401.00148](https://arxiv.org/abs/2401.00148) | 2023 | TPatch: A Triggered Physical Adversarial Patch | TPatch：可触发的物理贴片（平时无害，受触发才生效）。 |
| [2411.10498](https://arxiv.org/abs/2411.10498) | 2024 | Prompt-Guided Environmentally Consistent Adversarial Patch | 提示词引导、与环境一致的对抗贴片（环境自适应隐真）。 |
| [2412.01440](https://arxiv.org/abs/2412.01440) | 2024 | BadPatch: Diffusion-Based Generation of Physical Adversarial Patches | BadPatch：扩散生成的物理贴片（含后门视角）。 |
| [2501.05783](https://arxiv.org/abs/2501.05783) | 2025 | UV-Attack: Physical-World Adversarial Attacks for Person Detection via Dynamic-NeRF-based UV Mapping | UV-Attack：基于动态 NeRF 的 UV 映射人体物理攻击。 |
| [2510.17322](https://arxiv.org/abs/2510.17322) | 2025 | A Single Set of Adversarial Clothes Breaks Multiple Defense Methods in the Physical World | 一套对抗衣物同时突破多种防御方法。 |
| [2608.06801](https://arxiv.org/abs/2608.06801) | 2026 | AdvTiles: Physical Adversarial Camouflage Clothing against Person Detectors via Learnable Tiles | AdvTiles：可学习瓦片拼贴式伪装服装。 |

## 隐真 / 红外与跨模态 / InfraredCrossModal（15 篇）

> 红外/热成像隐真与可见-红外双模同时规避，最贴近实战多传感器对抗。

| arXiv | 年份 | 标题 | 说明 |
|---|---|---|---|
| [2101.08154](https://arxiv.org/abs/2101.08154) | 2021 | Fooling thermal infrared pedestrian detectors in real world using small bulbs | 用小灯泡在真实世界骗过红外行人检测，红外隐真代表作。 |
| [2205.05909](https://arxiv.org/abs/2205.05909) | 2022 | Infrared Invisible Clothing:Hiding from Infrared Detectors at Multiple Angles in Real World | 红外隐身衣：多角度躲避红外检测器。 |
| [2212.05709](https://arxiv.org/abs/2212.05709) | 2022 | HOTCOLD Block: Fooling Thermal Infrared Detectors with a Novel Wearable Design | HOTCOLD Block：冷热块可穿戴设计骗过热红外检测。 |
| [2303.13868](https://arxiv.org/abs/2303.13868) | 2023 | Physically Adversarial Infrared Patches with Learnable Shapes and Locations | 可学习形状与位置的红外物理贴片。 |
| [2304.10712](https://arxiv.org/abs/2304.10712) | 2023 | Adversarial Infrared Blocks: A Multi-view Black-box Attack to Thermal Infrared Detectors in Physical World | 红外遮挡块：多视角黑盒热红外攻击。 |
| [2307.14682](https://arxiv.org/abs/2307.14682) | 2023 | Unified Adversarial Patch for Visible-Infrared Cross-modal Attacks in the Physical World | 可见光-红外跨模态统一对抗贴片（双模态同时隐真）。 |
| [2312.01789](https://arxiv.org/abs/2312.01789) | 2023 | Two-stage optimized unified adversarial patch for attacking visible-infrared cross-modal detectors in the physical world | 两阶段优化的跨模态统一贴片。 |
| [2312.14217](https://arxiv.org/abs/2312.14217) | 2023 | Adversarial Infrared Curves: An Attack on Infrared Pedestrian Detectors in the Physical World | 红外曲线攻击。 |
| [2403.03674](https://arxiv.org/abs/2403.03674) | 2024 | Adversarial Infrared Geometry: Using Geometry to Perform Adversarial Attack against Infrared Pedestrian Detectors | 用几何形状做红外对抗攻击。 |
| [2405.09924](https://arxiv.org/abs/2405.09924) | 2024 | Infrared Adversarial Car Stickers | 红外车贴：车辆场景红外隐真。 |
| [2407.01168](https://arxiv.org/abs/2407.01168) | 2024 | Multi-View Black-Box Physical Attacks on Infrared Pedestrian Detectors Using Adversarial Infrared Grid | 红外网格：多视角黑盒红外行人检测攻击。 |
| [2504.10888](https://arxiv.org/abs/2504.10888) | 2025 | CDUPatch: Color-Driven Universal Adversarial Patch Attack for Dual-Modal Visible-Infrared Detectors | CDUPatch：颜色驱动的可见光-红外双模通用贴片。 |
| [2604.06865](https://arxiv.org/abs/2604.06865) | 2026 | Physical Adversarial Attacks on AI Surveillance Systems:Detection, Tracking, and Visible--Infrared Evasion | AI 监控系统物理攻击：检测、跟踪与可见-红外规避。 |
| [2605.04675](https://arxiv.org/abs/2605.04675) | 2026 | Physical Adversarial Clothing Evades Visible-Thermal Detectors via Non-Overlapping RGB-T Pattern | 非重叠 RGB-T 图案的物理对抗服装，同时规避可见与热红外。 |
| [2605.17822](https://arxiv.org/abs/2605.17822) | 2026 | Unleashing the Representational Power of Fourier Shapes for Attacking Infrared Object Detection | 用傅里叶形状表征攻击红外目标检测。 |

## 隐真 / 遥感与SAR / RemoteSensingSAR（22 篇）

> 高空俯视与 SAR 视角的隐真，含 SAR 散射机理约束下的物理可实现攻击。

| arXiv | 年份 | 标题 | 说明 |
|---|---|---|---|
| [2008.08281](https://arxiv.org/abs/2008.08281) | 2020 | CCA: Exploring the Possibility of Contextual Camouflage Attack on Object Detection | CCA：上下文伪装攻击，利用场景上下文实现隐真。 |
| [2008.13671](https://arxiv.org/abs/2008.13671) | 2020 | Adversarial Patch Camouflage against Aerial Detection | 对抗贴片伪装对抗航空检测（军事场景早期工作）。 |
| [2108.11765](https://arxiv.org/abs/2108.11765) | 2021 | Physical Adversarial Attacks on an Aerial Imagery Object Detector | 航空影像目标检测器的物理对抗攻击。 |
| [2112.01723](https://arxiv.org/abs/2112.01723) | 2021 | Adversarial Attacks against a Satellite-borne Multispectral Cloud Detector | 攻击星载多光谱云检测器。 |
| [2202.08892](https://arxiv.org/abs/2202.08892) | 2022 | Developing Imperceptible Adversarial Patches to Camouflage Military Assets From Computer Vision Enabled Technologies | 为军事资产设计不可察觉的对抗贴片伪装（直接对应隐真需求）。 |
| [2206.12725](https://arxiv.org/abs/2206.12725) | 2022 | Empirical Evaluation of Physical Adversarial Patch Attacks Against Overhead Object Detection Models | 俯视/高空目标检测的物理贴片攻击经验性评估。 |
| [2207.02963](https://arxiv.org/abs/2207.02963) | 2022 | The Weaknesses of Adversarial Camouflage in Overhead Imagery | 高空影像中对抗伪装的弱点分析——隐真方法的失效边界，写评估章节很有用。 |
| [2209.04779](https://arxiv.org/abs/2209.04779) | 2022 | Scattering Model Guided Adversarial Examples for SAR Target Recognition: Attack and Defense | 散射模型引导的 SAR 目标识别对抗样本（攻防都覆盖）。 |
| [2210.16765](https://arxiv.org/abs/2210.16765) | 2022 | Benchmarking Adversarial Patch Against Aerial Detection | 航空检测对抗贴片 benchmark。 |
| [2312.02912](https://arxiv.org/abs/2312.02912) | 2023 | Realistic Scatterer Based Adversarial Attacks on SAR Image Classifiers | 基于真实散射体的 SAR 分类器物理攻击。 |
| [2401.17038](https://arxiv.org/abs/2401.17038) | 2024 | Towards Assessing the Synthetic-to-Measured Adversarial Vulnerability of SAR ATR | 评估 SAR ATR 的“合成到实测”对抗脆弱性。 |
| [2403.01210](https://arxiv.org/abs/2403.01210) | 2024 | SAR-AE-SFP: SAR Imagery Adversarial Example in Real Physics domain with Target Scattering Feature Parameters | SAR-AE-SFP：真实物理域的 SAR 对抗样本，用目标散射特征参数。 |
| [2403.05422](https://arxiv.org/abs/2403.05422) | 2024 | EVD4UAV: An Altitude-Sensitive Benchmark to Evade Vehicle Detection in UAV | EVD4UAV：高度敏感的无人机车辆规避 benchmark。 |
| [2405.07595](https://arxiv.org/abs/2405.07595) | 2024 | Environmental Matching Attack Against Unmanned Aerial Vehicles Object Detection | 环境匹配攻击：让贴片与环境一致以对抗无人机检测。 |
| [2407.07041](https://arxiv.org/abs/2407.07041) | 2024 | Hiding Local Manipulations on SAR Images: a Counter-Forensic Attack | 隐藏 SAR 图像局部篡改的反取证攻击——示假+抗检测的结合点。 |
| [2412.16358](https://arxiv.org/abs/2412.16358) | 2024 | Texture- and Shape-based Adversarial Attacks for Overhead Image Vehicle Detection | 纹理与形状双路径攻击高空车辆检测。 |
| [2508.21472](https://arxiv.org/abs/2508.21472) | 2025 | Adversarial Patch Attack for Ship Detection via Localized Augmentation | 面向舰船检测的对抗贴片攻击（局部增强）。 |
| [2511.03192](https://arxiv.org/abs/2511.03192) | 2025 | SAAIPAA: Optimizing aspect-angles-invariant physical adversarial attacks on SAR target recognition models | SAAIPAA：方位角不变的 SAR 物理对抗攻击优化。 |
| [2601.10324](https://arxiv.org/abs/2601.10324) | 2026 | SRAW-Attack: Space-Reweighted Adversarial Warping Attack for SAR Target Recognition | SRAW-Attack：空间重加权对抗扭曲攻击 SAR 目标识别。 |
| [2604.00887](https://arxiv.org/abs/2604.00887) | 2026 | Towards Physically Realizable Adversarial Attenuation Patch against SAR Object Detection | 面向 SAR 目标检测的物理可实现衰减贴片（对应吸波/衰减类隐真）。 |
| [2606.00159](https://arxiv.org/abs/2606.00159) | 2026 | Digital-to-Physical Transfer of Adversarial Patches for Aerial Vehicle Detection | 航空车辆检测对抗贴片的数字到物理迁移。 |
| [2608.04559](https://arxiv.org/abs/2608.04559) | 2026 | ColorFD: A Finite-Difference Guided Black-Box Physical Adversarial Attack for Remote Sensing Object Detection | ColorFD：有限差分引导的遥感黑盒物理攻击。 |

## 隐真 / 自然伪装图像生成 / CamouflageImageGeneration（16 篇）

> “融入背景”类伪装图像生成与迷彩图案设计，以及伪装效果的量化评估。

| arXiv | 年份 | 标题 | 说明 |
|---|---|---|---|
| [1906.07968](https://arxiv.org/abs/1906.07968) | 2019 | Camouflage Design of Analysis Based on HSV Color Statistics and K-means Clustering | 基于 HSV 统计与 K-means 的迷彩图案设计，传统方法基线。 |
| [2009.09258](https://arxiv.org/abs/2009.09258) | 2020 | Can You Spot the Chameleon? Adversarially Camouflaging Images from Co-Salient Object Detection | 对抗性伪装图像躲避协同显著性检测。 |
| [2203.09845](https://arxiv.org/abs/2203.09845) | 2022 | Location-Free Camouflage Generation Network | Location-Free Camouflage Generation：把目标融入背景的伪装图像生成。 |
| [2303.01734](https://arxiv.org/abs/2303.01734) | 2023 | AdvART: Adversarial Art for Camouflaged Object Detection Attacks | AdvART：把对抗伪装做成“艺术图案”，兼顾隐蔽与美观。 |
| [2304.05469](https://arxiv.org/abs/2304.05469) | 2023 | CamDiff: Camouflage Image Augmentation via Diffusion Model | CamDiff：扩散模型做伪装图像增广。 |
| [2304.11793](https://arxiv.org/abs/2304.11793) | 2023 | Coevolution of Camouflage | 伪装的共演化（进化算法视角）。 |
| [2308.06701](https://arxiv.org/abs/2308.06701) | 2023 | Camouflaged Image Synthesis Is All You Need to Boost Camouflaged Detection | 伪装图像合成用于提升伪装检测（数据合成范式）。 |
| [2312.03817](https://arxiv.org/abs/2312.03817) | 2023 | Diffusion Illusions: Hiding Images in Plain Sight | Diffusion Illusions：把图像藏在明处（视觉错觉式隐藏）。 |
| [2404.00292](https://arxiv.org/abs/2404.00292) | 2024 | LAKE-RED: Camouflaged Images Generation by Latent Background Knowledge Retrieval-Augmented Diffusion | LAKE-RED：检索增强扩散生成伪装图像（背景知识注入）。 |
| [2408.12086](https://arxiv.org/abs/2408.12086) | 2024 | Unlocking Attributes' Contribution to Successful Camouflage: A Combined Textual and VisualAnalysis Strategy | 图文结合分析“成功伪装”的属性贡献，可用于设计准则。 |
| [2504.02180](https://arxiv.org/abs/2504.02180) | 2025 | Foreground Focus: Enhancing Coherence and Fidelity in Camouflaged Image Generation | Foreground Focus：提升伪装图像生成的一致性与保真度。 |
| [2511.20218](https://arxiv.org/abs/2511.20218) | 2025 | Text-guided Controllable Diffusion for Realistic Camouflage Images Generation | 文本引导可控扩散生成真实迷彩图像。 |
| [2512.22974](https://arxiv.org/abs/2512.22974) | 2025 | RealCamo: Boosting Real Camouflage Synthesis with Layout Controls and Textual-Visual Guidance | RealCamo：布局控制 + 图文引导的真实伪装合成。 |
| [2601.01181](https://arxiv.org/abs/2601.01181) | 2026 | GenCAMO: Scene-Graph Contextual Decoupling for Environment-aware and Mask-free Camouflage Image-Dense Annotation Generation | GenCAMO：场景图上下文解耦，环境感知、免掩码的伪装图像与标注生成。 |
| [2605.16515](https://arxiv.org/abs/2605.16515) | 2026 | SeamCam: Quantifying Seamless Camouflage via Multi-Cue Visual Detectability | SeamCam：用多线索视觉可检测性量化“无缝伪装”——隐真效果评估指标。 |
| [2607.17768](https://arxiv.org/abs/2607.17768) | 2026 | To Blend In, First Decouple: Rethinking Camouflage Image Generation via Context-Decoupled Representations | 上下文解耦表征重思伪装图像生成。 |

## 隐真 / 图像隐藏与身份隐匿 / ImageHidingIdentityCloak（10 篇）

> 信息域隐真：图中藏图/隐写，以及人脸身份隐匿（Fawkes 系）。

| arXiv | 年份 | 标题 | 说明 |
|---|---|---|---|
| [2002.08327](https://arxiv.org/abs/2002.08327) | 2020 | Fawkes: Protecting Privacy against Unauthorized Deep Learning Models | Fawkes：给人脸加隐蔽扰动以防未授权识别，身份隐真代表。 |
| [2010.10242](https://arxiv.org/abs/2010.10242) | 2020 | Ulixes: Facial Recognition Privacy with Adversarial Machine Learning | Ulixes：对抗式人脸识别隐私保护。 |
| [2101.07922](https://arxiv.org/abs/2101.07922) | 2021 | LowKey: Leveraging Adversarial Attacks to Protect Social Media Users from Facial Recognition | LowKey：保护社交媒体用户免于人脸识别。 |
| [2110.05689](https://arxiv.org/abs/2110.05689) | 2021 | Hiding Images into Images with Real-world Robustness | 具备真实世界鲁棒性的图中藏图。 |
| [2210.02257](https://arxiv.org/abs/2210.02257) | 2022 | Hiding Images in Deep Probabilistic Models | 把图像藏进深度概率模型。 |
| [2309.08987](https://arxiv.org/abs/2309.08987) | 2023 | Invertible Mosaic Image Hiding Network for Very Large Capacity Image Steganography | 可逆马赛克图像隐藏网络，超大容量隐写。 |
| [2401.01575](https://arxiv.org/abs/2401.01575) | 2024 | Enhancing Generalization of Invisible Facial Privacy Cloak via Gradient Accumulation | 梯度累积增强不可见人脸隐私斗篷的泛化性。 |
| [2407.17155](https://arxiv.org/abs/2407.17155) | 2024 | FIIH: Fully Invertible Image Hiding for Secure and Robust | FIIH：完全可逆的图像隐藏。 |
| [2410.10117](https://arxiv.org/abs/2410.10117) | 2024 | StegaINR4MIH: steganography by implicit neural representation for multi-image hiding | StegaINR4MIH：隐式神经表示做多图隐藏。 |
| [2605.01217](https://arxiv.org/abs/2605.01217) | 2026 | Asymmetric Invertible Threat: Learning Reversible Privacy Defense for Face Recognition | 可逆的人脸隐私防御（非对称可逆威胁）。 |

## 示假 / 假目标生成与幻影攻击 / FabricationPhantom（18 篇）

> 示假核心：让检测器凭空“看见”不存在的目标（object fabrication / appearing / phantom 攻击）。

| arXiv | 年份 | 标题 | 说明 |
|---|---|---|---|
| [1806.02299](https://arxiv.org/abs/1806.02299) | 2018 | DPatch: An Adversarial Patch Attack on Object Detectors | DPatch：目标检测器贴片攻击，可诱发误检（示假雏形）。 |
| [1807.07769](https://arxiv.org/abs/1807.07769) | 2018 | Physical Adversarial Examples for Object Detectors | Physical Adversarial Examples for Object Detectors：物理路牌攻击经典。 |
| [1812.10217](https://arxiv.org/abs/1812.10217) | 2018 | Seeing isn't Believing: Practical Adversarial Attack Against Object Detectors | Seeing isn't Believing：真实世界目标检测器攻击（含虚假目标）。 |
| [1902.02067](https://arxiv.org/abs/1902.02067) | 2019 | Daedalus: Breaking Non-Maximum Suppression in Object Detection via Adversarial Examples | Daedalus：攻击 NMS 让检测器输出海量虚假框。 |
| [1907.06826](https://arxiv.org/abs/1907.06826) | 2019 | Adversarial Sensor Attack on LiDAR-based Perception in Autonomous Driving | LiDAR 感知的对抗传感器攻击（伪造点云目标）。 |
| [2004.04320](https://arxiv.org/abs/2004.04320) | 2020 | TOG: Targeted Adversarial Objectness Gradient Attacks on Real-time Object Detection Systems | TOG：定向 objectness 梯度攻击，可实现“目标消失/伪造/误标”三类效果，示假核心引用。 |
| [2005.09294](https://arxiv.org/abs/2005.09294) | 2020 | Synthesizing Unrestricted False Positive Adversarial Objects Using Generative Models | 用生成模型合成无限制的假阳性对抗物体（凭空造出目标）。 |
| [2007.04137](https://arxiv.org/abs/2007.04137) | 2020 | SLAP: Improving Physical Adversarial Examples with Short-Lived Adversarial Perturbations | SLAP：短时投影扰动改进物理对抗样本（可开关的示假）。 |
| [2104.06728](https://arxiv.org/abs/2104.06728) | 2021 | Adversarial Sticker: A Stealthy Attack Method in the Physical World | 对抗贴纸：隐蔽的物理攻击方法。 |
| [2201.06192](https://arxiv.org/abs/2201.06192) | 2022 | Fooling the Eyes of Autonomous Vehicles: Robust Physical Adversarial Examples Against Traffic Sign Recognition Systems | 欺骗自动驾驶“眼睛”：鲁棒的交通标志物理对抗样本。 |
| [2205.13618](https://arxiv.org/abs/2205.13618) | 2022 | Phantom Sponges: Exploiting Non-Maximum Suppression to Attack Deep Object Detectors | Phantom Sponges：利用 NMS 制造幻影目标并耗尽算力。 |
| [2212.06431](https://arxiv.org/abs/2212.06431) | 2022 | Object-fabrication Targeted Attack for Object Detection | Object-fabrication targeted attack：显式的“目标伪造”攻击，最贴近示假定义。 |
| [2303.09731](https://arxiv.org/abs/2303.09731) | 2023 | Exorcising ''Wraith'': Protecting LiDAR-based Object Detector in Automated Driving System from Appearing Attacks | Exorcising Wraith：防御 LiDAR 检测器的“出现攻击”，示假的对抗面。 |
| [2309.01351](https://arxiv.org/abs/2309.01351) | 2023 | Adv3D: Generating 3D Adversarial Examples for 3D Object Detection in Driving Scenarios with NeRF | Adv3D：用 NeRF 生成 3D 对抗样本攻击驾驶场景 3D 检测。 |
| [2409.12394](https://arxiv.org/abs/2409.12394) | 2024 | The Fluorescent Veil: A Stealthy and Effective Physical Adversarial Patch Against Traffic Sign Recognition | 荧光面纱：隐蔽有效的交通标志物理贴片。 |
| [2511.08015](https://arxiv.org/abs/2511.08015) | 2025 | Invisible Triggers, Visible Threats! Road-Style Adversarial Creation Attack for Visual 3D Detection in Autonomous Driving | 路面样式的对抗“创建攻击”，让 3D 检测器凭空看到障碍。 |
| [2512.00765](https://arxiv.org/abs/2512.00765) | 2025 | The Outline of Deception: Physical Adversarial Attacks on Traffic Signs Using Edge Patches | 用边缘贴片对交通标志做物理欺骗攻击。 |
| [2512.19711](https://arxiv.org/abs/2512.19711) | 2025 | PHANTOM: PHysical ANamorphic Threats Obstructing Connected Vehicle Mobility | PHANTOM：物理变形（anamorphic）投影威胁，制造虚假障碍。 |

## 示假 / 遥感伪造与合成 / RemoteSensingForgerySynthesis（17 篇）

> 遥感/卫星影像的假目标植入与整景合成，以及对应的伪造检测。

| arXiv | 年份 | 标题 | 说明 |
|---|---|---|---|
| [2104.03054](https://arxiv.org/abs/2104.03054) | 2021 | Artificial and beneficial -- Exploiting artificial images for aerial vehicle detection | 用人造影像提升航空车辆检测——合成假目标的正向用途，可做示假的评估对照。 |
| [2201.02409](https://arxiv.org/abs/2201.02409) | 2022 | Amplitude SAR Imagery Splicing Localization | SAR 幅度影像拼接定位。 |
| [2205.01805](https://arxiv.org/abs/2205.01805) | 2022 | Splicing Detection and Localization In Satellite Imagery Using Conditional GANs | 条件 GAN 做卫星影像拼接检测与定位。 |
| [2308.16648](https://arxiv.org/abs/2308.16648) | 2023 | Generate Your Own Scotland: Satellite Image Generation Conditioned on Maps | 以地图为条件生成卫星影像。 |
| [2309.02455](https://arxiv.org/abs/2309.02455) | 2023 | RSDiff: Remote Sensing Image Generation from Text Using Diffusion Model | RSDiff：文本生成遥感影像。 |
| [2312.03606](https://arxiv.org/abs/2312.03606) | 2023 | DiffusionSat: A Generative Foundation Model for Satellite Imagery | DiffusionSat：卫星影像生成基础模型，可用于目标植入式示假。 |
| [2404.07754](https://arxiv.org/abs/2404.07754) | 2024 | Generating Synthetic Satellite Imagery With Deep-Learning Text-to-Image Models -- Technical Challenges and Implications for Monitoring and Verification | 用文本到图像模型生成合成卫星影像：技术挑战与影响（含误用讨论）。 |
| [2409.15331](https://arxiv.org/abs/2409.15331) | 2024 | Electrooptical Image Synthesis from SAR Imagery Using Generative Adversarial Networks | 用 GAN 从 SAR 合成光电影像（跨模态伪造）。 |
| [2412.02575](https://arxiv.org/abs/2412.02575) | 2024 | Copy-Move Forgery Detection and Question Answering for Remote Sensing Image | 遥感影像复制-移动伪造检测与问答。 |
| [2503.18104](https://arxiv.org/abs/2503.18104) | 2025 | Challenging Dataset and Multi-modal Gated Mixture of Experts Model for Remote Sensing Copy-Move Forgery Understanding | 遥感复制-移动伪造理解的挑战数据集与多模态 MoE 模型。 |
| [2505.03844](https://arxiv.org/abs/2505.03844) | 2025 | From Spaceborne to Airborne: SAR Image Synthesis Using Foundation Models for Multi-Scale Adaptation | 从星载到机载：基础模型做多尺度 SAR 影像合成。 |
| [2505.12108](https://arxiv.org/abs/2505.12108) | 2025 | EarthSynth: Generating Informative Earth Observation with Diffusion Models | EarthSynth：生成带信息量的地球观测数据。 |
| [2505.23283](https://arxiv.org/abs/2505.23283) | 2025 | RSFAKE-1M: A Large-Scale Dataset for Detecting Diffusion-Generated Remote Sensing Forgeries | RSFAKE-1M：百万级扩散生成遥感伪造影像数据集（示假数据基座）。 |
| [2506.20599](https://arxiv.org/abs/2506.20599) | 2025 | SFNet: Fusion of Spatial and Frequency-Domain Features for Remote Sensing Image Forgery Detection | SFNet：空频域融合的遥感图像伪造检测。 |
| [2509.24875](https://arxiv.org/abs/2509.24875) | 2025 | Environment-Aware Satellite Image Generation with Diffusion Models | 环境感知的卫星影像扩散生成。 |
| [2603.15484](https://arxiv.org/abs/2603.15484) | 2026 | RSGen: Enhancing Layout-Driven Remote Sensing Image Generation with Diverse Edge Guidance | RSGen：布局驱动 + 多样边缘引导的遥感影像生成（可控放置假目标）。 |
| [2608.04840](https://arxiv.org/abs/2608.04840) | 2026 | Towards a satellite image manipulation and deepfake localization benchmark dataset | 卫星影像篡改与 deepfake 定位 benchmark 数据集。 |

## 示假 / 深度伪造与图像篡改 / DeepfakeForgery（9 篇）

> 通用图像/视频伪造与篡改的方法与取证，可迁移到示假的可信度构造。

| arXiv | 年份 | 标题 | 说明 |
|---|---|---|---|
| [1911.12069](https://arxiv.org/abs/1911.12069) | 2019 | SpoC: Spoofing Camera Fingerprints | SpoC：伪造相机指纹，破坏来源取证——示假的“可信度伪装”。 |
| [2001.00179](https://arxiv.org/abs/2001.00179) | 2020 | DeepFakes and Beyond: A Survey of Face Manipulation and Fake Detection | DeepFakes and Beyond：人脸操纵与伪造检测综述。 |
| [2004.11138](https://arxiv.org/abs/2004.11138) | 2020 | The Creation and Detection of Deepfakes: A Survey | Deepfake 创建与检测综述。 |
| [2401.13006](https://arxiv.org/abs/2401.13006) | 2024 | CIMGEN: Controlled Image Manipulation by Finetuning Pretrained Generative Models on Limited Data | CIMGEN：小数据微调生成模型做可控图像操纵（含遥感语义图编辑）。 |
| [2403.18471](https://arxiv.org/abs/2403.18471) | 2024 | DiffusionFace: Towards a Comprehensive Dataset for Diffusion-Based Face Forgery Analysis | DiffusionFace：扩散人脸伪造分析数据集。 |
| [2407.06174](https://arxiv.org/abs/2407.06174) | 2024 | The Tug-of-War Between Deepfake Generation and Detection | Deepfake 生成与检测的“拉锯战”。 |
| [2407.11566](https://arxiv.org/abs/2407.11566) | 2024 | TGIF: Text-Guided Inpainting Forgery Dataset | TGIF：文本引导的图像修补伪造数据集。 |
| [2511.13442](https://arxiv.org/abs/2511.13442) | 2025 | Unlocking the Forgery Detection Potential of Vanilla MLLMs: A Novel Training-Free Pipeline | 免训练管线激活原生多模态大模型的伪造检测能力。 |
| [2604.12443](https://arxiv.org/abs/2604.12443) | 2026 | DiffusionPrint: Learning Generative Fingerprints for Diffusion-Based Inpainting Localization | DiffusionPrint：扩散修补定位的生成式指纹。 |

## 反制 / 伪装检测与防御 / CounterDetectionDefense（13 篇）

> 红方视角：伪装检测、贴片防御、对抗训练——写论文时的“效果上界”与失效分析来源。

| arXiv | 年份 | 标题 | 说明 |
|---|---|---|---|
| [2102.02956](https://arxiv.org/abs/2102.02956) | 2021 | DetectorGuard: Provably Securing Object Detectors against Localized Patch Hiding Attacks | DetectorGuard：对贴片隐藏攻击的可证明防御。 |
| [2202.01811](https://arxiv.org/abs/2202.01811) | 2022 | ObjectSeeker: Certifiably Robust Object Detection against Patch Hiding Attacks via Patch-agnostic Masking | ObjectSeeker：贴片无关掩码实现可认证鲁棒检测。 |
| [2204.13973](https://arxiv.org/abs/2204.13973) | 2022 | Using 3D Shadows to Detect Object Hiding Attacks on Autonomous Vehicle Perception | 用 3D 阴影检测自动驾驶感知的目标隐藏攻击——隐真的破解线索。 |
| [2306.17431](https://arxiv.org/abs/2306.17431) | 2023 | Defense against Adversarial Cloud Attack on Remote Sensing Salient Object Detection | 防御遥感显著目标检测的“对抗云”攻击。 |
| [2309.15519](https://arxiv.org/abs/2309.15519) | 2023 | Defending Against Physical Adversarial Patch Attacks on Infrared Human Detection | 防御红外人体检测的物理贴片攻击。 |
| [2405.19179](https://arxiv.org/abs/2405.19179) | 2024 | Model Agnostic Defense against Adversarial Patch Attacks on Object Detection in Unmanned Aerial Vehicles | 无人机目标检测贴片攻击的模型无关防御。 |
| [2406.10285](https://arxiv.org/abs/2406.10285) | 2024 | I Don't Know You, But I Can Catch You: Real-Time Defense against Diverse Adversarial Patches for Object Detectors | 实时防御多样物理贴片攻击。 |
| [2509.04597](https://arxiv.org/abs/2509.04597) | 2025 | DisPatch: Disarming Adversarial Patches in Object Detection with Diffusion Models | DisPatch：用扩散模型消解对抗贴片。 |
| [2509.15753](https://arxiv.org/abs/2509.15753) | 2025 | MCOD: The First Challenging Benchmark for Multispectral Camouflaged Object Detection | MCOD：多光谱伪装目标检测 benchmark。 |
| [2601.03736](https://arxiv.org/abs/2601.03736) | 2026 | HyperCOD: The First Challenging Benchmark and Baseline for Hyperspectral Camouflaged Object Detection | HyperCOD：高光谱伪装目标检测 benchmark 与基线。 |
| [2603.25170](https://arxiv.org/abs/2603.25170) | 2026 | Knowledge-Guided Adversarial Training for Infrared Object Detection via Thermal Radiation Modeling | 知识引导的红外目标检测对抗训练（热辐射建模）。 |
| [2604.16582](https://arxiv.org/abs/2604.16582) | 2026 | Camo-M3FD: A New Benchmark Dataset for Cross-Spectral Camouflaged Pedestrian Detection | Camo-M3FD：跨光谱伪装行人检测数据集。 |
| [2607.21243](https://arxiv.org/abs/2607.21243) | 2026 | Detectors Learn the Wrong Thing: Shortcut-Resistant Adversarial Training Against Physically Realizable Attacks | 检测器学错了东西：抗捷径的对抗训练，防物理可实现攻击。 |

---

## 未收录但值得手动补充

- **Phantom of the ADAS**（Nassi et al., CCS 2020）— 用投影仪对 ADAS 投出“幻影”行人/路牌，示假的物理经典，不在 arXiv，见 https://dl.acm.org/doi/10.1145/3372297.3423359
- **ShapeShifter**（Chen et al., ECML-PKDD 2018）— 针对 Faster R-CNN 的物理路牌攻击。
- 中文文献（隐真示假、伪装效果评估、SAR 欺骗干扰）需在 CNKI / 万方 检索，arXiv 覆盖不到；关键词建议：伪装效果评估、目标特性控制、雷达假目标、光电对抗。

## 文件说明

- 每个子目录下为 PDF，命名格式 `arXivID_论文标题.pdf`。
- `references.bib`：全部文献的 BibTeX（arXiv 条目），可直接 `\input` 到论文。
- `search_queries.md`：本次使用的全部 arXiv 检索式，便于复现与增量更新。
