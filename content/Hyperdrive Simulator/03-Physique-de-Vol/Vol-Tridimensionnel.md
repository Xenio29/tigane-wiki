---
title: "Vol tridimensionnel"
tags:
  - physique
  - rotation
  - couple
  - stall
---

# Vol tridimensionnel

## Rotation d'un solide

La rotation du vaisseau obéit à l'équivalent angulaire de la deuxième loi de Newton :

$$\vec{\tau} = I \cdot \vec{\alpha}$$

où $\vec{\tau}$ est le couple, $I$ le moment d'inertie et $\vec{\alpha}$ l'accélération angulaire. Dans le jeu, le couple est appliqué en **repère local** avec `ForceMode.Acceleration`, ce qui revient à imposer directement $\vec{\alpha}$.

## Les trois axes

| Axe local | Mouvement | Entrée | Paramètre |
|---|---|---|---|
| X | Tangage (pitch) | `pitchInput` | `pitchSpeed` |
| Y | Lacet (yaw) | `yawInput` | `yawSpeed` |
| Z | Roulis (roll) | `rollInput` | `rollSpeed` |

## Autorité des gouvernes et décrochage

Une gouverne agit grâce à la **pression dynamique** :

$$q = \frac{1}{2}\rho v^2$$

À basse vitesse, $q$ devient faible : les gouvernes perdent leur efficacité, c'est le **décrochage (stall)**. Le code modélise cela par un facteur normalisé :

```csharp
float controlAuthority = Mathf.Clamp01(forwardSpeed / minControlSpeed);
```

- à `forwardSpeed = 0`, l'autorité est nulle : le vaisseau est incontrôlable ;
- à `forwardSpeed >= minControlSpeed`, l'autorité vaut 1 : contrôle total.

## Application du couple

```csharp
void ApplySteering(float forwardSpeed)
{
    float controlAuthority = Mathf.Clamp01(forwardSpeed / minControlSpeed);

    Vector3 torque = new Vector3(
        pitchInput * pitchSpeed,   // x : tangage
        yawInput   * yawSpeed,     // y : lacet
        rollInput  * rollSpeed     // z : roulis
    );

    rb.AddRelativeTorque(torque * controlAuthority, ForceMode.Acceleration);
}
```

Et à l'initialisation :

```csharp
rb.angularDamping = 2.0f;
```

## Amortissement angulaire

Le `angularDamping` joue le rôle de l'**amortissement aérodynamique en rotation** : sans lui, une impulsion de couple ferait tourner le vaisseau indéfiniment (conservation du moment cinétique). Avec lui, la vitesse angulaire $\omega$ décroît selon :

$$\omega(t) = \omega_0\, e^{-k t}$$

ce qui donne un pilotage précis, avec arrêt de rotation naturel quand le joueur relâche le stick.

Entrées : [[02-Controles-et-Inputs/Bindings-Universels]]. Suite : [[03-Physique-de-Vol/Portance-et-Facteur-G]].

Retour : [[03-Physique-de-Vol/index|Physique de vol]]
