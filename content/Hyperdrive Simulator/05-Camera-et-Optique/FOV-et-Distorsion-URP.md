---
title: "FOV et distorsion URP"
tags:
  - camera
  - fov
  - lens-distortion
  - urp
---

# FOV et distorsion URP

## Champ de vision dynamique

Le **FOV** augmente avec la vitesse pour renforcer la perception de vitesse (élargissement du flux optique périphérique).

| Composante | Valeur |
|---|---|
| FOV de base | 60° |
| FOV à vitesse maximale | 85° |
| Bonus Afterburner | +8° |
| Bonus Mach 1 | +6° |

```csharp
float speedRatio = Mathf.Clamp01(forwardSpeed / maxSpeed);
float targetFov = Mathf.Lerp(baseFov, maxFov, speedRatio);

if (afterburnerActive) targetFov += 8f;
if (isSupersonic)      targetFov += 6f;

cam.fieldOfView = Mathf.Lerp(cam.fieldOfView, targetFov, fovLerp * Time.fixedDeltaTime);
```

Relation FOV, focale et taille de capteur :

$$\text{FOV} = 2\arctan\!\left(\frac{d}{2f}\right)$$

Augmenter le FOV équivaut à raccourcir la focale : l'espace paraît « étiré » et les objets proches défilent plus vite.

## Distorsion d'objectif URP

Un FOV large déforme visuellement les bords. Le `LensDistortion` du **Volume URP** accentue l'effet « tunnel de vitesse » :

```csharp
if (volume.profile.TryGet(out LensDistortion lens))
{
    lens.intensity.value = Mathf.Lerp(0f, -0.45f, speedRatio);
    lens.scale.value     = Mathf.Lerp(1f, 1.08f, speedRatio);
}
```

- `intensity = -0.45f` : distorsion en barillet.
- `scale = 1.08f` : **compensation** : une distorsion négative fait apparaître des bords noirs ; on agrandit légèrement l'image pour les masquer.

Mach 1 : [[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1]]. Afterburner : [[03-Physique-de-Vol/Poussee-et-Afterburner]].

Retour : [[05-Camera-et-Optique/index|Caméra et optique]]
