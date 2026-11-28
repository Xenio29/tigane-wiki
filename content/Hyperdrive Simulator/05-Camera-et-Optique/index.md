---
title: "Caméra et optique"
tags:
  - camera
  - index
---

# Caméra et optique

Script : `PlaneCamera.cs`.

- [[05-Camera-et-Optique/FOV-et-Distorsion-URP|FOV et distorsion URP]]
- [[05-Camera-et-Optique/Secousses-Procedurales|Secousses procédurales]]

## Pourquoi `FixedUpdate()` ?

Le vaisseau est un `Rigidbody` mis à jour à **pas fixe**. Une caméra en `Update()` ou `LateUpdate()` suivrait des positions interpolées à un rythme différent, causant du **jitter** (tremblement parasite). En calculant la caméra dans `FixedUpdate()`, elle est synchronisée avec la physique.

## Suivi inertiel

```csharp
void FixedUpdate()
{
    Vector3 desired = target.TransformPoint(offset);
    smoothPosition = Vector3.Lerp(smoothPosition, desired, followSpeed * Time.fixedDeltaTime);
    transform.position = smoothPosition;

    Quaternion look = Quaternion.LookRotation(target.position - transform.position, Vector3.up);
    Quaternion roll = Quaternion.Slerp(Quaternion.identity,
        Quaternion.Euler(0, 0, target.eulerAngles.z), rollFollow);

    transform.rotation = look * roll;
}
```

`smoothPosition` introduit un retard qui donne une **sensation de masse**. `rollFollow = 0.6f` fait suivre à la caméra 60 % du roulis : assez pour ressentir la rotation sans désorienter.

Retour : [[index|Accueil du projet]]
