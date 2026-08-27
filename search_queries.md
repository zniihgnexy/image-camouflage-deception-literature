# arXiv 检索式记录

检索时间：2026-08-26，每式取相关度前 15 条。

## 第一批（覆盖性检索）

```python
# 隐真: concealment / camouflage
 "adv_camouflage": 'all:"adversarial camouflage" AND all:detector',
 "adv_patch_physical": 'all:"physical adversarial" AND all:"object detector" AND (all:camouflage OR all:patch OR all:texture)',
 "adv_texture_vehicle": 'all:adversarial AND all:texture AND all:vehicle AND all:detector AND all:physical',
 "adv_clothing": 'all:adversarial AND (all:clothing OR all:"t-shirt" OR all:cloak) AND all:detector',
 "infrared_camouflage": 'all:adversarial AND all:infrared AND (all:detector OR all:detection) AND all:physical',
 "camouflage_generation": 'all:"camouflage" AND all:generation AND (all:image OR all:texture) AND (all:diffusion OR all:GAN OR all:network)',
 "camouflaged_image_synthesis": 'all:"camouflaged image" AND (all:generation OR all:synthesis)',
 "remote_sensing_adv": 'all:adversarial AND all:"remote sensing" AND (all:detector OR all:detection) AND (all:patch OR all:camouflage)',
 "sar_adversarial": 'all:adversarial AND all:SAR AND (all:target OR all:recognition) AND all:attack',
 "steganography_image_hiding": 'all:"image hiding" OR all:"hiding images"',
 "face_cloaking": 'all:adversarial AND all:face AND all:recognition AND (all:cloak OR all:privacy OR all:unlearnable)',
 # 示假: deception / decoys / fabrication
 "fake_object_creation": 'all:adversarial AND (all:"appearing attack" OR all:"creation attack" OR all:"phantom" OR all:hallucinate) AND all:detector',
 "false_positive_attack": 'all:adversarial AND all:"false positive" AND all:"object detection"',
 "sar_deception_jamming": 'all:SAR AND (all:"deception jamming" OR all:"deceptive jamming" OR all:decoy)',
 "remote_sensing_forgery": 'all:"remote sensing" AND (all:forgery OR all:"deep fake" OR all:deepfake OR all:tamper) AND (all:generation OR all:detection)',
 "decoy_target_generation": 'all:decoy AND (all:target OR all:object) AND (all:generation OR all:synthesis OR all:adversarial) AND all:image',
 "image_forgery_generation": 'all:image AND all:forgery AND (all:diffusion OR all:GAN) AND (all:insert OR all:splicing OR all:inpainting)',
 "deepfake_survey": 'all:deepfake AND all:survey AND all:generation',
 # counterpart / surveys
 "cod_survey": 'all:"camouflaged object detection" AND (all:survey OR all:review)',
 "phys_adv_survey": 'all:"physical adversarial" AND (all:survey OR all:review)',
 "military_camouflage": 'all:camouflage AND (all:military OR all:soldier OR all:"camouflage pattern") AND (all:deep OR all:network OR all:generation)',
 "camouflage_evaluation": 'all:camouflage AND all:effectiveness AND (all:evaluation OR all:assessment) AND all:image',
```

## 第二批（定向补充：示假、SAR、3DGS、跨模态）

```python
"tog_fabrication": 'all:"adversarial objectness gradient" OR all:"object fabrication" OR (all:DPatch AND all:detector)',
 "classic_patch": 'ti:"adversarial patch" OR ti:ShapeShifter OR ti:"Dual Attention Suppression Attack"',
 "sar_fake_target": '(all:SAR OR all:"synthetic aperture radar") AND (all:"fake target" OR all:"false target" OR all:deception OR all:decoy) AND (all:deep OR all:GAN OR all:generation OR all:network)',
 "rs_object_insertion": 'all:"remote sensing" AND (all:"object insertion" OR all:"target insertion" OR all:"inpainting" OR all:"compositing") AND (all:generation OR all:synthetic) AND all:detection',
 "satellite_synthesis": '(all:satellite OR all:aerial) AND (all:"image generation" OR all:"image synthesis" OR all:"text-to-image") AND (all:diffusion OR all:GAN) AND all:"remote sensing"',
 "aerial_adv_attack": '(all:aerial OR all:UAV OR all:"remote sensing") AND all:adversarial AND all:attack AND all:"object detection"',
 "thermal_hide": 'all:adversarial AND all:thermal AND (all:bulb OR all:hide OR all:evade OR all:invisible) AND all:detector',
 "vanishing_attack": 'all:adversarial AND (all:"vanishing attack" OR all:"disappearance attack" OR all:"hiding attack" OR all:"evasion attack") AND all:"object detector"',
 "lidar_spoof_fake": 'all:LiDAR AND (all:spoofing OR all:"fake obstacle" OR all:"phantom") AND all:adversarial AND all:"object detection"',
 "camo_pattern_design": 'all:"camouflage pattern" AND (all:design OR all:generation OR all:evaluation) AND (all:deep OR all:network OR all:learning)',
 "hyperspectral_camo": '(all:hyperspectral OR all:multispectral) AND all:camouflage AND (all:adversarial OR all:detection OR all:generation)',
 "invisible_perturbation_semantic": 'all:adversarial AND all:"semantic segmentation" AND all:physical AND (all:patch OR all:camouflage)',
 "diffusion_adv_natural": 'all:diffusion AND all:adversarial AND all:natural AND all:physical AND (all:patch OR all:camouflage) AND all:detector',
 "gan_adv_patch_natural": 'all:GAN AND all:"adversarial patch" AND (all:naturalistic OR all:natural OR all:inconspicuous)',
 "deception_military_ai": '(all:"military deception" OR all:"camouflage, concealment") AND (all:AI OR all:"deep learning" OR all:"computer vision")',
 "counterfeit_scene_generation": 'all:"scene generation" AND all:adversarial AND all:"remote sensing"',
 "3dgs_camouflage": '(all:"gaussian splatting" OR all:NeRF OR all:"neural rendering") AND all:adversarial AND (all:camouflage OR all:texture OR all:patch) AND all:physical',
 "traffic_sign_fake": 'all:adversarial AND all:"traffic sign" AND all:physical AND (all:sticker OR all:patch OR all:camouflage)',
```

## 增量更新方法

```bash
curl -s "https://export.arxiv.org/api/query?search_query=$(python3 -c 'import urllib.parse;print(urllib.parse.quote("all:\"adversarial camouflage\""))')&sortBy=submittedDate&sortOrder=descending&max_results=20"
```

注意：本机 Python 的 SSL 根证书不可用，urllib 直连 arXiv 会 CERTIFICATE_VERIFY_FAILED，改用 curl 抓取再用 ElementTree 解析。
