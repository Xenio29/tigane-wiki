---
title: "Chaîne des états audio"
tags:
  - audio
  - etats
  - couches
---

# Chaîne des états audio

Le son du vaisseau est construit en **7 couches** réagissant à l'état du vol.

| # | Couche | Type | Déclencheur / comportement |
|---|---|---|---|
| 1 | **Engine Start** | One-shot | Lancement du moteur |
| 2 | **Engine Rawr** | Boucle continue | Toujours actif ; pitch et filtre pilotés par le throttle |
| 3 | **Rocket Crackle** | Boucle | Étincelles ; actif après `Engine Ignite`, amplifié en Afterburner |
| 4 | **AFTBRN Ignite** | One-shot | Allumage de la postcombustion |
| 5 | **AFTBRN Loop** | Boucle | Pendant l'Afterburner ; `source.time` randomisé à chaque déclenchement |
| 6 | **AFTBRN Shutoff** | One-shot | Coupure sèche (confinement magnétique) |
| 7 | **High-Speed Wind** | Boucle | Activé via `InverseLerp` au-dessus de 55 % de vitesse |
| + | **Sonic Boom** | One-shot | Synchronisé avec le pic du cône de Mach |

> [!note] Comptage
> Les sept couches sont celles décrites par la bande de design : Engine Start, Engine Rawr, Rocket Crackle, AFTBRN (Ignite, Loop, Shutoff regroupés en la chaîne Afterburner), High-Speed Wind et Sonic Boom.

## Machine à états de l'Afterburner

```mermaid
stateDiagram-v2
    [*] --> Moteur
    Moteur --> Ignite: Afterburner demandé
    Ignite --> Loop: fin du one-shot
    Loop --> Shutoff: Afterburner relâché ou énergie vide
    Shutoff --> Moteur
```

```csharp
void OnAfterburnerChanged(bool active)
{
    if (active)
    {
        afterburnerSource.PlayOneShot(aftbrnIgnite);
        loopSource.clip = aftbrnLoop;
        loopSource.time = Random.Range(0f, aftbrnLoop.length);  // évite l'effet « machine »
        loopSource.Play();
    }
    else
    {
        loopSource.Stop();
        afterburnerSource.PlayOneShot(aftbrnShutoff);
    }
}
```

Randomiser `source.time` casse la répétition d'une boucle identique : l'oreille n'entend jamais le même démarrage.

## Vent à haute vitesse

```csharp
float windT = Mathf.InverseLerp(0.55f, 1.0f, speedRatio);
windSource.volume = windT * windMaxVolume;
```

## Bang supersonique

```csharp
public void PlaySonicBoom() => boomSource.PlayOneShot(sonicBoomClip);
```

Appelé par [[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1]]. Pitch et filtre : [[06-Audio-et-DSP/Pitch-et-Filtrage-Procedural]].

Retour : [[06-Audio-et-DSP/index|Audio et DSP]]
