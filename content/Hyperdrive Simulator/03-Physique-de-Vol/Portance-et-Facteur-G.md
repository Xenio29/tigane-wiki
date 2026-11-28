---
title: "Portance et facteur G"
tags:
  - physique
  - portance
  - bernoulli
  - facteur-g
---

# Portance et facteur G

## Le principe de Bernoulli

Pour un écoulement idéal, la pression et la vitesse sont liées :

$$p + \frac{1}{2}\rho v^2 + \rho g h = \text{constante}$$

Au-dessus de l'aile l'air accélère, la pression chute : la différence de pression crée la **portance**.

## Équation de la portance

$$L = \frac{1}{2}\rho v^2 S\, C_L$$

Dans le code, on regroupe tous les termes constants dans un seul paramètre `liftFactor` :

$$L = v^2 \times \text{liftFactor} \quad\text{avec}\quad \text{liftFactor} = \frac{1}{2}\rho S C_L$$

## Portance de croisière plafonnée à 1 G

Pour qu'un avion en vol rectiligne reste à altitude constante, il faut $L = m g$. À haute vitesse, une portance non bornée ferait **grimper le vaisseau indéfiniment**. On la plafonne donc à $g$ :

```csharp
float baseLift = Mathf.Clamp(
    (forwardSpeed * forwardSpeed) * liftFactor,
    0f,
    Physics.gravity.magnitude);

rb.AddForce(transform.up * baseLift, ForceMode.Acceleration);
```

Interprétation : en vol de croisière, la portance annule exactement la gravité, quelle que soit la vitesse au-delà du seuil.

## Portance en virage et angle d'attaque

Pour virer, le vaisseau doit **dévier sa trajectoire**. La force centripète nécessaire vient de la portance orientée selon `transform.up`, proportionnelle à l'**angle d'attaque** $\alpha$ entre la vitesse et le nez :

```csharp
float angleOfAttack = Vector3.SignedAngle(
    rb.linearVelocity.normalized,
    transform.forward,
    transform.right);
```

La portance supplémentaire est bornée par `maxGForce` (9 G).

## Facteur de charge

$$n = \frac{L}{m g}$$

Un virage à vitesse $v$ et rayon $R$ impose une accélération centripète :

$$a_c = \frac{v^2}{R} = n\,g \quad\Rightarrow\quad R = \frac{v^2}{n\,g}$$

Avec $n_{max} = 9$, le rayon de virage minimal croît comme $v^2$ : plus on va vite, plus il faut anticiper.

```mermaid
flowchart TD
    A[Vitesse avant] --> B[Portance de base plafonnée à 1 G]
    C[Angle d'attaque] --> D[Portance de virage]
    B --> E[Somme sur transform.up]
    D --> F{Plafond maxGForce 9G}
    F --> E
    E --> G[Trajectoire courbée]
```

Précédent : [[03-Physique-de-Vol/Vol-Tridimensionnel]]. Suite : [[03-Physique-de-Vol/Poussee-et-Afterburner]].

Retour : [[03-Physique-de-Vol/index|Physique de vol]]
