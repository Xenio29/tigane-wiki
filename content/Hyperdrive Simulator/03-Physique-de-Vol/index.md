---
title: "Physique de vol"
tags:
  - physique
  - index
---

# Physique de vol

Toute la physique est concentrée dans `PlaneController.cs` et pilote un `Rigidbody`.

- [[03-Physique-de-Vol/Vol-Tridimensionnel|Vol tridimensionnel]]
- [[03-Physique-de-Vol/Portance-et-Facteur-G|Portance et facteur G]]
- [[03-Physique-de-Vol/Poussee-et-Afterburner|Poussée et Afterburner]]
- [[03-Physique-de-Vol/Energie-et-Regeneration|Énergie et régénération]]
- [[03-Physique-de-Vol/Aerofreins-et-Alignement|Aérofreins et alignement]]

## Boucle `FixedUpdate()`

Les forces sont calculées à pas de temps fixe, ce qui garantit une simulation stable et indépendante du framerate.

```csharp
void FixedUpdate()
{
    float forwardSpeed = Vector3.Dot(rb.linearVelocity, transform.forward);

    ApplyThrust(forwardSpeed);
    ApplyAirbrakes(forwardSpeed);
    ApplyLift(forwardSpeed);
    ApplySteering(forwardSpeed);
    AlignVelocityWithNose();
}
```

Le **produit scalaire** projette la vitesse sur l'axe avant : $v_\parallel = \vec{v} \cdot \vec{u}_{avant}$. Cette vitesse « utile » pilote la portance, l'autorité des gouvernes et la traînée.

Toutes les forces utilisent `ForceMode.Acceleration` : l'effet est **indépendant de la masse**, ce qui simplifie l'équilibrage.

## Ordre d'exécution

```mermaid
flowchart TD
    A[FixedUpdate] --> B[forwardSpeed = Dot]
    B --> C[ApplyThrust]
    C --> D[ApplyAirbrakes]
    D --> E[ApplyLift]
    E --> F[ApplySteering]
    F --> G[AlignVelocityWithNose]
```

## Deuxième loi de Newton

$$\sum \vec{F} = m\,\vec{a}$$

Avec `ForceMode.Acceleration`, Unity applique directement $\vec{a}$ sans diviser par la masse : la poussée, la portance et la traînée sont exprimées en $\text{m/s}^2$.

Retour : [[index|Accueil du projet]]
