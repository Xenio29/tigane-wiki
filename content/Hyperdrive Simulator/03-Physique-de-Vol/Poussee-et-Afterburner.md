---
title: "Poussée et Afterburner"
tags:
  - physique
  - poussee
  - afterburner
  - quantite-de-mouvement
---

# Poussée et Afterburner

## Conservation de la quantité de mouvement

Un moteur à réaction éjecte une masse de gaz à grande vitesse vers l'arrière ; par conservation de la quantité de mouvement, le vaisseau est poussé vers l'avant :

$$F = \dot{m}\,(v_e - v_0)$$

avec $\dot{m}$ le débit massique, $v_e$ la vitesse d'éjection et $v_0$ la vitesse du vaisseau. Quand $v_0$ se rapproche de $v_e$, la poussée utile diminue.

## Traînée quadratique et vitesse limite

La traînée croît en $v^2$ :

$$D = \frac{1}{2}\rho v^2 S C_D$$

À l'équilibre $F = D$, la vitesse se stabilise : c'est la **vitesse maximale**. Le code l'imite avec un multiplicateur linéaire qui s'annule à `maxSpeed` :

```csharp
float speedRatio = Mathf.Clamp01(forwardSpeed / currentMaxSpeed);
float thrustMultiplier = 1f - speedRatio;
```

Plus on approche de la vitesse maximale, plus la poussée effective diminue, donc l'accélération tend vers zéro.

## Inertie thermique (spool lag)

Une turbine ne répond pas instantanément. Un `Mathf.Lerp` lisse la consigne :

```csharp
currentThrottle = Mathf.Lerp(currentThrottle, targetThrottle, spoolRate * Time.fixedDeltaTime);

Vector3 thrust = transform.forward * (currentThrottle * currentAcceleration * thrustMultiplier);
rb.AddForce(thrust, ForceMode.Acceleration);
```

C'est un filtre passe-bas du premier ordre sur la poussée.

## Afterburner (postcombustion à fusion)

Quand l'Afterburner est actif (et que `currentEnergy` n'est pas épuisée) :

| Paramètre | Normal | Afterburner |
|---|---|---|
| `maxSpeed` | $v_{max}$ | $1{,}45 \times v_{max}$ |
| `acceleration` | $a$ | $1{,}75 \times a$ |

```csharp
float currentMaxSpeed    = maxSpeed;
float currentAcceleration = acceleration;

if (afterburnerActive)
{
    currentMaxSpeed     *= 1.45f;
    currentAcceleration *= 1.75f;
}
```

L'Afterburner coûte de l'énergie : voir [[03-Physique-de-Vol/Energie-et-Regeneration]]. Il déclenche les effets visuels ([[04-VFX-et-Rendu-URP/Tuyeres-et-Diamants-de-Choc]]), sonores ([[06-Audio-et-DSP/Chaine-des-Etats-Audio]]) et caméra ([[05-Camera-et-Optique/FOV-et-Distorsion-URP]]).

Précédent : [[03-Physique-de-Vol/Portance-et-Facteur-G]].

Retour : [[03-Physique-de-Vol/index|Physique de vol]]
