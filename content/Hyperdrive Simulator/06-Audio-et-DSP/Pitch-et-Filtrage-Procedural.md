---
title: "Pitch et filtrage procédural"
tags:
  - audio
  - dsp
  - pitch
  - low-pass
---

# Pitch et filtrage procédural

## Le moteur « Rawr » réactif

La boucle **Engine Rawr** est modifiée en temps réel selon le throttle $t \in [0, 1]$.

| Throttle | Pitch | Volume | Filtre passe-bas |
|---|---|---|---|
| 0 % | **0.55** (ralenti) | Atténué | **450 Hz** |
| 100 % | 1.0 et plus | Plein | **22 000 Hz** (ouvert) |

## Pourquoi un passe-bas ?

Un moteur au ralenti est **sourd** : ses harmoniques aiguës sont faibles. Un **filtre passe-bas** coupe les fréquences au-dessus de la fréquence de coupure $f_c$ ; en l'ouvrant avec la poussée, on « révèle » progressivement le grain du moteur.

Pour un filtre RC du premier ordre :

$$f_c = \frac{1}{2\pi R C}$$

## Interpolation logarithmique de la fréquence

L'oreille perçoit la hauteur de façon **logarithmique** : passer de 450 à 900 Hz (une octave) sonne comme passer de 11 000 à 22 000 Hz. Une interpolation linéaire entre 450 et 22 000 Hz serait presque inaudible sur la première moitié de la course, puis très brutale. On interpole donc en échelle logarithmique :

$$f_c(t) = f_{min}\left(\frac{f_{max}}{f_{min}}\right)^{t}$$

```csharp
void UpdateEngineDsp(float throttle)
{
    engineSource.pitch = Mathf.Lerp(0.55f, 1.0f, throttle);

    float cutoff = 450f * Mathf.Pow(22000f / 450f, throttle);
    lowPass.cutoffFrequency = cutoff;

    engineSource.volume = Mathf.Lerp(0.4f, 1.0f, throttle);
}
```

## Effet Doppler et pitch

Le pitch suit la **vitesse de rotation** de la turbine (liée au throttle). Le moteur de son d'Unity ajoute en plus l'**effet Doppler** selon la vitesse relative source-écouteur :

$$f' = f\,\frac{c}{c - v_s}$$

## Crépitement amplifié par l'Afterburner

```csharp
crackleSource.volume = Mathf.Lerp(crackleIdleVolume, crackleBurstVolume,
                                  afterburnerActive ? 1f : 0f);
```

Précédent : [[06-Audio-et-DSP/Chaine-des-Etats-Audio]].

Retour : [[06-Audio-et-DSP/index|Audio et DSP]]
