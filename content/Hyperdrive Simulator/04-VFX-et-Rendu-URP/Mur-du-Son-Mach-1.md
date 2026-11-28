---
title: "Mur du son Mach 1"
tags:
  - vfx
  - mach-1
  - prandtl-glauert
  - sonic-boom
---

# Mur du son Mach 1

Script : `SonicBoomEffect.cs`.

## Nombre de Mach

$$M = \frac{v}{c}$$

où $c$ est la vitesse du son. Dans le jeu, le franchissement est détecté par un rapport de vitesse :

$$\text{speedRatio} = \frac{v}{v_{Mach1}} \quad\text{et}\quad \text{machThresholdRatio} = 1{,}02$$

## Singularité de Prandtl-Glauert

En régime subsonique compressible, le coefficient de portance est corrigé par :

$$C_L = \frac{C_{L0}}{\sqrt{1 - M^2}}$$

Quand $M \to 1$, le dénominateur tend vers 0 : c'est la **singularité de Prandtl-Glauert**. Physiquement, la théorie linéaire s'effondre autour de Mach 1 (régime transsonique, ondes de choc). Le **cône de vapeur** visuel (condensation dans la chute de pression de l'onde) est le symbole de ce passage.

## Déclenchement avec hystérésis

```csharp
bool wasSupersonic = isSupersonic;

if (!isSupersonic && speedRatio >= machThresholdRatio)
    isSupersonic = true;
else if (isSupersonic && speedRatio < machThresholdRatio - 0.08f)
    isSupersonic = false;

if (isSupersonic && !wasSupersonic)
    StartCoroutine(PlayBoom());
```

L'hystérésis de `0.08f` évite que le bang se redéclenche en boucle si la vitesse oscille autour du seuil.

## Synchronisation audio-visuelle

Le cône s'étend, atteint son **pic d'expansion** puis se dissipe. Au pic (`boomPeakFraction = 0.15f`), on déclenche son et caméra :

```csharp
IEnumerator PlayBoom()
{
    float t = 0f;
    bool fired = false;

    while (t < duration)
    {
        t += Time.deltaTime;
        float k = t / duration;

        UpdateConeMesh(k);

        if (!fired && k >= boomPeakFraction)
        {
            fired = true;
            jetAudio.PlaySonicBoom();
            planeCamera.TriggerSonicBoomShake();
        }
        yield return null;
    }
}
```

```mermaid
sequenceDiagram
    participant S as SonicBoomEffect
    participant A as JetAudioController
    participant C as PlaneCamera
    S->>S: speedRatio >= 1.02
    S->>S: Expansion du cône
    S->>A: PlaySonicBoom() au pic 0.15
    S->>C: TriggerSonicBoomShake()
```

Voir [[05-Camera-et-Optique/Secousses-Procedurales]] et [[06-Audio-et-DSP/Chaine-des-Etats-Audio]].

Retour : [[04-VFX-et-Rendu-URP/index|VFX et rendu URP]]
