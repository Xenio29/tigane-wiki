---
title: "Aérofreins et alignement"
tags:
  - physique
  - aerofreins
  - alignement
  - girouette
---

# Aérofreins et alignement

## Aérofreins : traînée commandée

Les aérofreins augmentent la surface frontale et le coefficient de traînée :

$$D = \frac{1}{2}\rho v^2 S C_D$$

La décélération est proportionnelle à $v^2$ : très efficace à haute vitesse, presque nulle près de l'arrêt (ce qui évite de reculer).

```csharp
void ApplyAirbrakes(float forwardSpeed)
{
    float target = airbrakeHeld ? 1f : 0f;
    currentBrakeAmount = Mathf.MoveTowards(
        currentBrakeAmount, target, brakeResponse * Time.fixedDeltaTime);

    float brakeDeceleration =
        (forwardSpeed * forwardSpeed) * airbrakeStrength * currentBrakeAmount;

    rb.AddForce(-transform.forward * brakeDeceleration, ForceMode.Acceleration);
}
```

`currentBrakeAmount` modélise l'ouverture progressive des volets (0 = fermés, 1 = pleinement ouverts).

## Stabilité de girouette (weathercock stability)

Un avion réel tend à **aligner son nez avec le vent relatif** grâce à la dérive verticale, comme une girouette. Sans cela, le vaisseau « dériverait » en conservant sa vitesse initiale lors d'un virage.

`AlignVelocityWithNose` fait tourner le **vecteur vitesse** vers la direction du nez :

```csharp
void AlignVelocityWithNose()
{
    Vector3 desired = transform.forward * rb.linearVelocity.magnitude;

    rb.linearVelocity = Vector3.Lerp(
        rb.linearVelocity,
        desired,
        turnAlignment * Time.fixedDeltaTime);
}
```

On conserve la **norme** de la vitesse (l'énergie cinétique n'est pas créée) et on ne modifie que sa **direction** :

$$\vec{v}_{nouveau} = (1-\lambda)\,\vec{v} + \lambda\,\lVert\vec{v}\rVert\,\vec{u}_{nez} \quad\text{avec}\quad \lambda = \text{turnAlignment}\cdot\Delta t$$

Plus `turnAlignment` est grand, plus le vaisseau est « sur rails » ; plus il est petit, plus il dérape.

L'angle de dérapage résultant alimente les rubans de vortex : [[04-VFX-et-Rendu-URP/Rubans-de-Vortex]].

Précédent : [[03-Physique-de-Vol/Energie-et-Regeneration]].

Retour : [[03-Physique-de-Vol/index|Physique de vol]]
