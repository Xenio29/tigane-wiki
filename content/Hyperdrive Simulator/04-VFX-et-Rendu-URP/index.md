---
title: "VFX et rendu URP"
tags:
  - vfx
  - urp
  - index
---

# VFX et rendu URP

Tous les effets sont **procéduraux** : meshes générés par code, aucune texture ni particule préfabriquée requise.

- [[04-VFX-et-Rendu-URP/Tuyeres-et-Diamants-de-Choc|Tuyères et diamants de choc]]
- [[04-VFX-et-Rendu-URP/Rubans-de-Vortex|Rubans de vortex]]
- [[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1|Mur du son Mach 1]]

## Optimisation sans allocation : `MaterialPropertyBlock`

Modifier `renderer.material` crée une **copie du matériau** à chaque appel (allocation, fragmentation, GC). Le `MaterialPropertyBlock` change les propriétés **par renderer**, sans instancier de matériau :

```csharp
private MaterialPropertyBlock mpb;
private static readonly int ColorId = Shader.PropertyToID("_BaseColor");

void Awake() => mpb = new MaterialPropertyBlock();

void SetColor(Renderer r, Color c)
{
    r.GetPropertyBlock(mpb);
    mpb.SetColor(ColorId, c);
    r.SetPropertyBlock(mpb);
}
```

`Shader.PropertyToID` est mis en cache dans un `static readonly` pour éviter le hachage de chaînes à chaque frame.

Retour : [[index|Accueil du projet]]
