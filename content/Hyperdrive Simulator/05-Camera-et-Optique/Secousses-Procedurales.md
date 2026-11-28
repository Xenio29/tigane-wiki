---
title: "Secousses procédurales"
tags:
  - camera
  - shake
  - perlin
---

# Secousses procédurales

## Bruit de Perlin multi-axes

Un `Random.insideUnitSphere` donne un tremblement haché et brutal. Le **bruit de Perlin** produit un mouvement **continu et organique**. On échantillonne le bruit à des offsets différents pour chaque axe :

```csharp
Vector3 Shake(float intensity)
{
    float t = Time.time * shakeFrequency;
    float x = Mathf.PerlinNoise(t, 0.0f) * 2f - 1f;
    float y = Mathf.PerlinNoise(0.0f, t + 17.3f) * 2f - 1f;
    float z = Mathf.PerlinNoise(t + 41.7f, t) * 2f - 1f;
    return new Vector3(x, y, z) * intensity;
}
```

## Deux sources indépendantes

Les secousses sont séparées en **deux variables** pour pouvoir les régler et les combiner librement.

| Variable | Valeur | Type | Usage |
|---|---|---|---|
| `afterburnerShakeIntensity` | `0.08f` | Tremblement continu subtil | Pendant l'Afterburner |
| `machBoomShakeIntensity` | `0.45f` | Impulsion quadratique | Au passage de Mach 1 |

## Impulsion quadratique

Au bang supersonique, l'impulsion décroît en $k^2$ pour une attaque brutale et une queue douce :

$$\text{boomPunch} = (1 - k)\quad\Rightarrow\quad A(k) = \text{boomPunch}^2 = (1-k)^2$$

```csharp
public void TriggerSonicBoomShake() => boomTimer = boomDuration;

void UpdateShake()
{
    float afterburnerShake = afterburnerActive ? afterburnerShakeIntensity : 0f;

    float boomShake = 0f;
    if (boomTimer > 0f)
    {
        boomTimer -= Time.fixedDeltaTime;
        float boomPunch = Mathf.Clamp01(boomTimer / boomDuration);
        boomShake = machBoomShakeIntensity * boomPunch * boomPunch;
    }

    transform.position += Shake(afterburnerShake + boomShake);
}
```

Appelée depuis [[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1]].

Retour : [[05-Camera-et-Optique/index|Caméra et optique]]
