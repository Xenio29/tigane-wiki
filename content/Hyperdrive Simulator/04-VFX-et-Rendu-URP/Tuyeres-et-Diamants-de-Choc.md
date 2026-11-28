---
title: "Tuyères et diamants de choc"
tags:
  - vfx
  - afterburner
  - shock-diamonds
---

# Tuyères et diamants de choc

Script : `AfterburnerPlume.cs`.

## Éclairage dynamique

Chaque tuyère possède une **`Point Light`** dont la couleur évolue avec la poussée :

| État | Couleur |
|---|---|
| Ralenti | Ambre |
| Poussée moyenne | Cyan |
| Afterburner | Plasma blanc-cyan |

```csharp
Color idle  = new Color(1.0f, 0.6f, 0.15f);
Color mid   = new Color(0.2f, 0.8f, 1.0f);
Color burst = new Color(0.85f, 1.0f, 1.0f);

Color c = throttle < 0.5f
    ? Color.Lerp(idle, mid, throttle * 2f)
    : Color.Lerp(mid, burst, (throttle - 0.5f) * 2f);
```

## Turbulence par bruit de Perlin

Une flamme parfaitement stable paraît artificielle. On module l'intensité par du bruit de Perlin :

```csharp
float flicker = Mathf.PerlinNoise(Time.time * flickerSpeed, seed);
light.intensity = baseIntensity * Mathf.Lerp(0.85f, 1.15f, flicker);
```

## Cônes d'échappement procéduraux

`CreateConeMesh` génère un cône (sommets, triangles, UV) en code : on peut ajuster longueur et rayon selon la poussée sans modèle 3D externe.

```csharp
Mesh CreateConeMesh(int segments, float radius, float length)
{
    var mesh = new Mesh();
    var verts = new Vector3[segments + 2];
    var tris  = new int[segments * 3];

    verts[0] = Vector3.zero;                       // pointe
    verts[1] = new Vector3(0, 0, -length);         // centre de la base
    // ... anneau de sommets, puis triangles
    mesh.vertices = verts;
    mesh.triangles = tris;
    mesh.RecalculateNormals();
    return mesh;
}
```

## Diamants de choc (Mach shock diamonds)

Dans un jet **supersonique sous-détendu**, la pression des gaz éjectés diffère de la pression ambiante : le flux oscille par une série de **chocs obliques et d'ondes de détente**, produisant des ondes **stationnaires** : les diamants brillants visibles derrière les moteurs.

`CreateDiamondMesh` génère des losanges alignés dans le panache, rendus en **Additive URP** (la lumière s'ajoute, parfaite pour du plasma).

L'espacement des diamants est proportionnel au diamètre de la tuyère et au nombre de Mach du jet :

$$L_{diamant} \approx 1{,}22\,D\,\sqrt{M_j^2 - 1}$$

Voir aussi [[03-Physique-de-Vol/Poussee-et-Afterburner]] et [[06-Audio-et-DSP/Chaine-des-Etats-Audio]].

Retour : [[04-VFX-et-Rendu-URP/index|VFX et rendu URP]]
