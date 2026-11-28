---
title: "Énergie et régénération"
tags:
  - physique
  - energie
  - hysteresis
---

# Énergie et régénération

## La réserve d'énergie

La variable `currentEnergy` est normalisée entre `0` et `1`. Elle représente la réserve du réacteur à fusion qui alimente l'Afterburner.

- **Décharge** : pendant l'Afterburner, au rythme `energyDrainRate`.
- **Recharge** : hors Afterburner, au rythme `energyRegenRate`.

$$E(t + \Delta t) = E(t) \mp \text{taux} \cdot \Delta t$$

## Verrou d'hystérésis

Sans protection, le joueur pourrait appuyer sur l'Afterburner à $E = 0{,}01$, vider la jauge puis relâcher en boucle, provoquant un clignotement permanent. On utilise un **verrou d'hystérésis** `isRegenerating` :

1. dès que `currentEnergy < regenMinThreshold`, `isRegenerating` passe à `true` : l'Afterburner est **interdit** ;
2. la recharge continue jusqu'à **100 %** (`1f`) ;
3. à 100 %, le verrou est levé.

```csharp
void UpdateEnergy()
{
    if (afterburnerHeld && !isRegenerating && currentEnergy > 0f)
    {
        afterburnerActive = true;
        currentEnergy -= energyDrainRate * Time.fixedDeltaTime;

        if (currentEnergy < regenMinThreshold)
            isRegenerating = true;
    }
    else
    {
        afterburnerActive = false;
        currentEnergy += energyRegenRate * Time.fixedDeltaTime;

        if (currentEnergy >= 1f)
        {
            currentEnergy = 1f;
            isRegenerating = false;
        }
    }

    currentEnergy = Mathf.Clamp01(currentEnergy);
}
```

```mermaid
stateDiagram-v2
    [*] --> Disponible
    Disponible --> Decharge: Afterburner maintenu
    Decharge --> Disponible: Relâché
    Decharge --> Regeneration: energie < seuil
    Regeneration --> Disponible: energie = 100 pourcent
```

## Pourquoi cette règle ?

Le seuil crée un **rythme de jeu** : brûler tout le carburant impose une pénalité complète, donc le joueur doit choisir ses moments (lignes droites, sauts Hyperdrive : [[01-Game-Design/Checkpoints-et-Hyperdrive]]).

L'état est affiché par la jauge de [[07-UI-et-HUD/Jauges-et-Indicateurs]].

Précédent : [[03-Physique-de-Vol/Poussee-et-Afterburner]]. Suite : [[03-Physique-de-Vol/Aerofreins-et-Alignement]].

Retour : [[03-Physique-de-Vol/index|Physique de vol]]
