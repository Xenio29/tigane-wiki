---
title: "Jauges et indicateurs"
tags:
  - ui
  - hud
  - tmp
  - slider
---

# Jauges et indicateurs

## Jauge d'énergie

Un `UnityEngine.UI.Slider` **non interactif** (`interactable = false`) affiche `currentEnergy`. Sa couleur varie selon le niveau :

| Niveau | Couleur |
|---|---|
| 0 % | `#FF3933` (rouge) |
| 100 % | `#33CCFF` (cyan) |

```csharp
[SerializeField] private Slider energySlider;
[SerializeField] private Image energyFill;

static readonly Color Low  = new Color32(0xFF, 0x39, 0x33, 0xFF);
static readonly Color High = new Color32(0x33, 0xCC, 0xFF, 0xFF);

void UpdateEnergyGauge(float energy)
{
    energySlider.value = energy;
    energyFill.color   = Color.Lerp(Low, High, energy);
}
```

Source des données : [[03-Physique-de-Vol/Energie-et-Regeneration]].

## Textes TextMeshPro

| Texte | Contenu |
|---|---|
| `THRUST %` | Niveau de poussée en pourcentage |
| `SPEED KTS` | Vitesse en nœuds |

Conversion de la vitesse Unity (m/s) en nœuds :

$$v_{kts} = v_{m/s} \times 1{,}94384$$

```csharp
float knots = rb.linearVelocity.magnitude * 1.94384f;
speedText.text  = $"SPEED {knots:0} KTS";
thrustText.text = $"THRUST {throttle * 100f:0} %";
```

## Balises d'état

| Balise | Condition |
|---|---|
| `[BRAKE]` | Aérofreins sortis ([[03-Physique-de-Vol/Aerofreins-et-Alignement]]) |
| `[AFTERBURNER]` | Postcombustion active ([[03-Physique-de-Vol/Poussee-et-Afterburner]]) |
| `[MACH 1+]` | Vitesse supersonique ([[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1]]) |

```csharp
var sb = new System.Text.StringBuilder();
if (airbrakeActive)    sb.Append("[BRAKE] ");
if (afterburnerActive) sb.Append("[AFTERBURNER] ");
if (isSupersonic)      sb.Append("[MACH 1+]");
statusText.text = sb.ToString();
```

Retour : [[07-UI-et-HUD/index|UI et HUD]]
