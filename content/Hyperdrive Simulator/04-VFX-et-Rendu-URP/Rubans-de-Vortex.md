---
title: "Rubans de vortex"
tags:
  - vfx
  - vortex
  - aerodynamique
---

# Rubans de vortex

Script : `WingtipVortexRibbon.cs`.

## Physique : le tourbillon marginal

Au bout de l'aile, l'air à haute pression (intrados) s'enroule vers la zone de basse pression (extrados) et forme un **tourbillon marginal**. Plus la portance est élevée, plus ce vortex est intense. À forte charge, la baisse de pression locale provoque la **condensation** de la vapeur d'eau : le tourbillon devient visible.

La circulation du vortex est liée à la portance par le théorème de Kutta-Joukowski :

$$L' = \rho\, v\, \Gamma$$

Donc : fort facteur G ou forte vitesse $\Rightarrow$ vortex visible.

## Déclenchement

Le ruban apparaît selon l'angle de dérapage entre vitesse et nez :

```csharp
float slip = Vector3.Angle(rb.linearVelocity, transform.forward);
float gFactor = currentGForce;

float target = Mathf.Max(
    Mathf.InverseLerp(slipMin, slipMax, slip),
    Mathf.InverseLerp(gMin, gMax, gFactor),
    Mathf.InverseLerp(0.6f, 1.0f, speedRatio));

intensity = Mathf.MoveTowards(intensity, target, fadeSpeed * Time.deltaTime);
```

## Ruban double-face orienté caméra

Une ligne de largeur nulle est invisible. On construit un **ruban continu** dont chaque segment est élargi perpendiculairement à la fois à sa tangente et à la direction de la caméra (billboard cylindrique) :

```csharp
Vector3 tangent = (points[i + 1] - points[i]).normalized;
Vector3 toCam   = (cam.position - points[i]).normalized;
Vector3 side    = Vector3.Cross(tangent, toCam).normalized;

verts[2 * i]     = points[i] + side * halfWidth;
verts[2 * i + 1] = points[i] - side * halfWidth;
```

Le ruban est **double-face** (pas de culling) pour rester visible de tout angle.

```mermaid
flowchart LR
    A[Angle de dérapage] --> D[Intensité]
    B[Facteur G] --> D
    C[Vitesse] --> D
    D --> E[Alpha et largeur du ruban]
```

Voir [[03-Physique-de-Vol/Portance-et-Facteur-G]] et [[03-Physique-de-Vol/Aerofreins-et-Alignement]].

Retour : [[04-VFX-et-Rendu-URP/index|VFX et rendu URP]]
