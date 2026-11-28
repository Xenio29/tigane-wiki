#!/bin/bash
cd "$(dirname "$0")" || exit 1

echo "==> Génération du wiki Hyperdrive Simulator dans : $(pwd)"

mkdir -p 01-Game-Design 02-Controles-et-Inputs 03-Physique-de-Vol 04-VFX-et-Rendu-URP \
         05-Camera-et-Optique 06-Audio-et-DSP 07-UI-et-HUD 08-Architecture-Code

# ---------------------------------------------------------------------------
# ../index.md  (créé uniquement s'il n'existe pas)
# ---------------------------------------------------------------------------
if [ ! -f ../index.md ]; then
cat << 'EOF' > ../index.md
---
title: "Tigane.dev"
tags:
  - accueil
  - tigane-dev
---

# Tigane.dev

Bienvenue sur le jardin numérique de **Tigane** : notes de cours, projets de développement et documentation technique.

## Projets documentés

- [[Hyperdrive-Simulator/index|Hyperdrive Simulator]] : simulateur de vol supersonique sous Unity (URP, C#), créé par Tigane & Lenny.

## À propos

Ce site est généré avec **Quartz v5.3.1** à partir d'un coffre **Obsidian**. Les formules sont écrites en LaTeX, les schémas en Mermaid et le code en C#.
EOF
fi

# ---------------------------------------------------------------------------
# index.md  (accueil du projet)
# ---------------------------------------------------------------------------
cat << 'EOF' > index.md
---
title: "Hyperdrive Simulator"
tags:
  - hyperdrive
  - unity
  - accueil
---

# Hyperdrive Simulator

*Hyperdrive Simulator* est un simulateur de course aérienne supersonique développé sous **Unity (Universal Render Pipeline)** en **C#** par **Tigane & Lenny**. Le joueur pilote le **Bobinator**, un chasseur à double tuyère à fusion nucléaire capable de franchir **Mach 1**, à travers cinq circuits internationaux.

Cette documentation relie chaque mécanique de jeu à la **physique** qui l'inspire et au **code C#** qui l'implémente.

## Sommaire

1. [[01-Game-Design/index|Game Design]] : univers, vaisseau, circuits, checkpoints, bande-son.
2. [[02-Controles-et-Inputs/index|Contrôles et Inputs]] : bindings clavier, manette, joystick.
3. [[03-Physique-de-Vol/index|Physique de vol]] : Newton, portance, poussée, énergie, aérofreins.
4. [[04-VFX-et-Rendu-URP/index|VFX et rendu URP]] : tuyères, vortex, mur du son.
5. [[05-Camera-et-Optique/index|Caméra et optique]] : FOV, distorsion, secousses.
6. [[06-Audio-et-DSP/index|Audio et DSP]] : 7 couches sonores réactives.
7. [[07-UI-et-HUD/index|UI et HUD]] : jauges et indicateurs.
8. [[08-Architecture-Code/Diagramme-des-Dependances|Architecture du code]] : dépendances entre modules.

## Vue d'ensemble

```mermaid
flowchart LR
    I[Inputs] --> P[PlaneController]
    P --> F[Physique de vol]
    P --> V[VFX]
    P --> A[Audio]
    P --> C[Caméra]
    P --> H[HUD]
```

Retour à l'accueil global : [[../index|Tigane.dev]]
EOF

# ===========================================================================
# 01-Game-Design
# ===========================================================================
cat << 'EOF' > 01-Game-Design/index.md
---
title: "Game Design"
tags:
  - game-design
  - index
---

# Game Design

Cette section décrit l'identité du jeu : son univers, son vaisseau et ses règles.

- [[01-Game-Design/Vaisseau-Bobinator|Le vaisseau Bobinator]]
- [[01-Game-Design/Circuits-et-Environnements|Circuits et environnements]]
- [[01-Game-Design/Checkpoints-et-Hyperdrive|Checkpoints et sauts Hyperdrive]]
- [[01-Game-Design/Soundtrack|Soundtrack]]

## Fiche du projet

| Élément | Valeur |
|---|---|
| Titre | *Hyperdrive Simulator* |
| Créateurs | Tigane & Lenny |
| Moteur | Unity (URP) |
| Langage | C# |
| Mécaniques clés | Checkpoints, Hyperdrive Jumps, Afterburner, vol 3 axes |

Retour : [[index|Accueil du projet]]
EOF

cat << 'EOF' > 01-Game-Design/Vaisseau-Bobinator.md
---
title: "Le vaisseau Bobinator"
tags:
  - game-design
  - vaisseau
  - bobinator
---

# Le vaisseau Bobinator

Le **Bobinator** est un chasseur supersonique propulsé par une **double tuyère à fusion nucléaire**. Il embarque des **générateurs de vortex marginaux** en bout d'aile et une **cellule** renforcée capable de franchir **Mach 1** sans désintégration.

## Caractéristiques techniques

| Sous-système | Rôle | Documentation |
|---|---|---|
| Double tuyère à fusion | Poussée principale et Afterburner | [[03-Physique-de-Vol/Poussee-et-Afterburner]] |
| Générateurs de vortex | Rubans de condensation en bout d'aile | [[04-VFX-et-Rendu-URP/Rubans-de-Vortex]] |
| Cellule supersonique | Franchissement du mur du son | [[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1]] |
| Aérofreins | Décélération contrôlée | [[03-Physique-de-Vol/Aerofreins-et-Alignement]] |
| Réserve d'énergie | Limite l'usage de l'Afterburner | [[03-Physique-de-Vol/Energie-et-Regeneration]] |

## Sensations de pilotage

Le vaisseau est conçu pour être **physique mais lisible** :

- une vitesse minimale de contrôle en dessous de laquelle les gouvernes perdent leur efficacité (décrochage) ;
- une portance de croisière qui compense exactement la gravité (1 G) ;
- une capacité de virage serré jusqu'à **9 G** ;
- un nez qui « entraîne » la vitesse (stabilité de girouette).

Voir [[03-Physique-de-Vol/index|Physique de vol]].

Retour : [[01-Game-Design/index|Game Design]]
EOF

cat << 'EOF' > 01-Game-Design/Circuits-et-Environnements.md
---
title: "Circuits et environnements"
tags:
  - game-design
  - circuits
  - environnements
---

# Circuits et environnements

Le jeu propose **cinq environnements** inspirés de lieux et d'ambiances du monde entier.

| # | Circuit | Ambiance |
|---|---|---|
| 1 | **New-York Bay** | Baie urbaine, gratte-ciels, vol rasant au-dessus de l'eau |
| 2 | **Sahara Air** | Dunes, chaleur, grands espaces dégagés |
| 3 | **China Sky** | Ciel de montagnes et de pagodes, brume |
| 4 | **Paris Rain** | Ville sous la pluie, reflets, visibilité réduite |
| 5 | **Venise Travel** | Canaux et lagune, passages étroits |

## Lien avec le rendu

Chaque circuit exploite l'**URP** : éclairage, brouillard et post-processing (voir [[05-Camera-et-Optique/FOV-et-Distorsion-URP]]). La densité atmosphérique influe sur la lisibilité des effets de vortex et du cône de Mach ([[04-VFX-et-Rendu-URP/index|VFX]]).

## Lien avec la bande-son

Chaque lieu est associé à un style musical ; voir [[01-Game-Design/Soundtrack]].

## Parcours

Un circuit est une suite de **checkpoints** séquentiels et de **sauts Hyperdrive** : [[01-Game-Design/Checkpoints-et-Hyperdrive]].

Retour : [[01-Game-Design/index|Game Design]]
EOF

cat << 'EOF' > 01-Game-Design/Checkpoints-et-Hyperdrive.md
---
title: "Checkpoints et sauts Hyperdrive"
tags:
  - game-design
  - checkpoints
  - hyperdrive
---

# Checkpoints et sauts Hyperdrive

## Checkpoints séquentiels

Un circuit est jalonné de **checkpoints** à franchir **dans l'ordre**. Chaque passage valide le suivant ; sauter un checkpoint n'est pas comptabilisé.

```mermaid
flowchart LR
    S[Départ] --> C1[Checkpoint 1] --> C2[Checkpoint 2] --> C3[Checkpoint N] --> F[Arrivée]
```

## Hyperdrive Jumps

Les **Hyperdrive Jumps** sont des sauts hyperespace à haute vitesse : le vaisseau est propulsé sur un tronçon de parcours à très grande vitesse. Ils exigent de maîtriser :

- la gestion de l'énergie ([[03-Physique-de-Vol/Energie-et-Regeneration]]) ;
- l'Afterburner ([[03-Physique-de-Vol/Poussee-et-Afterburner]]) ;
- l'alignement du nez et de la vitesse ([[03-Physique-de-Vol/Aerofreins-et-Alignement]]).

À très haute vitesse, la caméra élargit son champ de vision ([[05-Camera-et-Optique/FOV-et-Distorsion-URP]]) et le mur du son est franchi ([[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1]]).

Retour : [[01-Game-Design/index|Game Design]]
EOF

cat << 'EOF' > 01-Game-Design/Soundtrack.md
---
title: "Soundtrack"
tags:
  - game-design
  - soundtrack
  - musique
---

# Soundtrack

La bande-son est composée de morceaux **libres de droits ou générés par IA**, chacun portant l'identité d'un circuit.

| # | Style | Lien |
|---|---|---|
| 1 | R&B américain | https://flowmusic.app |
| 2 | Mélodies arabes | https://flowmusic.app |
| 3 | Pop française | https://youtube.com |
| 4 | Pop italienne | https://flowmusic.app |
| 5 | Mélodies chinoises | https://flowmusic.app |

## Association aux circuits

| Style | Circuit suggéré |
|---|---|
| R&B américain | New-York Bay |
| Mélodies arabes | Sahara Air |
| Mélodies chinoises | China Sky |
| Pop française | Paris Rain |
| Pop italienne | Venise Travel |

Cette musique se mélange avec les couches sonores du moteur décrites dans [[06-Audio-et-DSP/Chaine-des-Etats-Audio]].

Retour : [[01-Game-Design/index|Game Design]]
EOF

# ===========================================================================
# 02-Controles-et-Inputs
# ===========================================================================
cat << 'EOF' > 02-Controles-et-Inputs/index.md
---
title: "Contrôles et Inputs"
tags:
  - inputs
  - index
---

# Contrôles et Inputs

Le jeu repose sur le package **`UnityEngine.InputSystem`**. Les entrées sont gérées dans `PlaneController.cs` et fonctionnent avec trois familles de périphériques : **clavier**, **manette** et **joystick**.

- [[02-Controles-et-Inputs/Bindings-Universels|Bindings universels]]

## Cycle de vie des entrées

```mermaid
sequenceDiagram
    participant U as Unity
    participant P as PlaneController
    U->>P: Awake()
    P->>P: SetupDefaultBindingsIfEmpty()
    U->>P: OnEnable()
    P->>P: Activer les actions
    loop chaque frame
        U->>P: Update()
        P->>P: ReadValue / IsPressed
    end
    U->>P: OnDisable()
    P->>P: Désactiver les actions
```

Retour : [[index|Accueil du projet]]
EOF

cat << 'EOF' > 02-Controles-et-Inputs/Bindings-Universels.md
---
title: "Bindings universels"
tags:
  - inputs
  - bindings
  - input-system
---

# Bindings universels

## Architecture

Dans `PlaneController.cs` :

- **`Awake()`** appelle `SetupDefaultBindingsIfEmpty()` : si aucune action n'est configurée dans l'inspecteur, les bindings par défaut sont créés par code.
- **`OnEnable()` / `OnDisable()`** activent et désactivent les actions pour éviter les fuites et les entrées fantômes.
- **`Update()`** lit les valeurs analogiques en continu avec `ReadValue<float>()` et détecte les boutons maintenus avec `IsPressed()`.

```csharp
void Awake()
{
    rb = GetComponent<Rigidbody>();
    SetupDefaultBindingsIfEmpty();
}

void OnEnable()
{
    throttleAction.Enable();
    pitchAction.Enable();
    rollAction.Enable();
    yawAction.Enable();
    airbrakeAction.Enable();
    afterburnerAction.Enable();
}

void OnDisable()
{
    throttleAction.Disable();
    pitchAction.Disable();
    rollAction.Disable();
    yawAction.Disable();
    airbrakeAction.Disable();
    afterburnerAction.Disable();
}

void Update()
{
    throttleInput    = throttleAction.ReadValue<float>();
    pitchInput       = pitchAction.ReadValue<float>();
    rollInput        = rollAction.ReadValue<float>();
    yawInput         = yawAction.ReadValue<float>();
    airbrakeHeld     = airbrakeAction.IsPressed();
    afterburnerHeld  = afterburnerAction.IsPressed();
}
```

## Table des bindings

| Fonction | Clavier | Manette | Joystick |
|---|---|---|---|
| **Throttle** (gaz) | `W` / `S` | `RightTrigger` / `LeftTrigger` | : |
| **Pitch** (tangage, axe X) | `UpArrow` / `DownArrow` | `Stick Y` | `Stick Y` |
| **Roll** (roulis, axe Z) | `LeftArrow` / `RightArrow` | `Stick X` (inversé) | `Stick X` (inversé) |
| **Yaw** (lacet, axe Y) | `E` / `Q` | `RightShoulder` / `LeftShoulder` | `Twist` |
| **Airbrakes** | `C` | `buttonWest` (X / Carré) | `Trigger` |
| **Afterburner** | `Space` | `buttonSouth` (A / Croix) | `button2` |

## Pourquoi inverser le roulis ?

Le sens de rotation autour de l'axe local Z d'Unity (repère main gauche) est opposé à l'intuition d'un pilote : pousser le stick à droite doit incliner l'aile droite vers le bas. Le processeur `.WithProcessor("invert")` aligne donc le signe de la manette et du joystick sur le sens de rotation local.

```csharp
rollAction.AddBinding("<Gamepad>/leftStick/x").WithProcessor("invert");
rollAction.AddBinding("<Joystick>/stick/x").WithProcessor("invert");
```

Ces valeurs alimentent ensuite le couple de pilotage : [[03-Physique-de-Vol/Vol-Tridimensionnel]].

Retour : [[02-Controles-et-Inputs/index|Contrôles et Inputs]]
EOF

# ===========================================================================
# 03-Physique-de-Vol
# ===========================================================================
cat << 'EOF' > 03-Physique-de-Vol/index.md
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
EOF

cat << 'EOF' > 03-Physique-de-Vol/Vol-Tridimensionnel.md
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
EOF

cat << 'EOF' > 03-Physique-de-Vol/Portance-et-Facteur-G.md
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
EOF

cat << 'EOF' > 03-Physique-de-Vol/Poussee-et-Afterburner.md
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
EOF

cat << 'EOF' > 03-Physique-de-Vol/Energie-et-Regeneration.md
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
EOF

cat << 'EOF' > 03-Physique-de-Vol/Aerofreins-et-Alignement.md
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
EOF

# ===========================================================================
# 04-VFX-et-Rendu-URP
# ===========================================================================
cat << 'EOF' > 04-VFX-et-Rendu-URP/index.md
---
title: "VFX et rendu URP"
tags:
  - vfx
  - urp
  - index
---

# VFX et rendu URP

Tous les effets sont **procéduraux** : meshes générés par code, aucune texture ni particule préfabriquée requise.

- [[04-VFX-et-Rendu-URP/Tuyeres-et-Diamants-de-Choc|Tuyères et diamants de choc]]
- [[04-VFX-et-Rendu-URP/Rubans-de-Vortex|Rubans de vortex]]
- [[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1|Mur du son Mach 1]]

## Optimisation sans allocation : `MaterialPropertyBlock`

Modifier `renderer.material` crée une **copie du matériau** à chaque appel (allocation, fragmentation, GC). Le `MaterialPropertyBlock` change les propriétés **par renderer**, sans instancier de matériau :

```csharp
private MaterialPropertyBlock mpb;
private static readonly int ColorId = Shader.PropertyToID("_BaseColor");

void Awake() => mpb = new MaterialPropertyBlock();

void SetColor(Renderer r, Color c)
{
    r.GetPropertyBlock(mpb);
    mpb.SetColor(ColorId, c);
    r.SetPropertyBlock(mpb);
}
```

`Shader.PropertyToID` est mis en cache dans un `static readonly` pour éviter le hachage de chaînes à chaque frame.

Retour : [[index|Accueil du projet]]
EOF

cat << 'EOF' > 04-VFX-et-Rendu-URP/Tuyeres-et-Diamants-de-Choc.md
---
title: "Tuyères et diamants de choc"
tags:
  - vfx
  - afterburner
  - shock-diamonds
---

# Tuyères et diamants de choc

Script : `AfterburnerPlume.cs`.

## Éclairage dynamique

Chaque tuyère possède une **`Point Light`** dont la couleur évolue avec la poussée :

| État | Couleur |
|---|---|
| Ralenti | Ambre |
| Poussée moyenne | Cyan |
| Afterburner | Plasma blanc-cyan |

```csharp
Color idle  = new Color(1.0f, 0.6f, 0.15f);
Color mid   = new Color(0.2f, 0.8f, 1.0f);
Color burst = new Color(0.85f, 1.0f, 1.0f);

Color c = throttle < 0.5f
    ? Color.Lerp(idle, mid, throttle * 2f)
    : Color.Lerp(mid, burst, (throttle - 0.5f) * 2f);
```

## Turbulence par bruit de Perlin

Une flamme parfaitement stable paraît artificielle. On module l'intensité par du bruit de Perlin :

```csharp
float flicker = Mathf.PerlinNoise(Time.time * flickerSpeed, seed);
light.intensity = baseIntensity * Mathf.Lerp(0.85f, 1.15f, flicker);
```

## Cônes d'échappement procéduraux

`CreateConeMesh` génère un cône (sommets, triangles, UV) en code : on peut ajuster longueur et rayon selon la poussée sans modèle 3D externe.

```csharp
Mesh CreateConeMesh(int segments, float radius, float length)
{
    var mesh = new Mesh();
    var verts = new Vector3[segments + 2];
    var tris  = new int[segments * 3];

    verts[0] = Vector3.zero;                       // pointe
    verts[1] = new Vector3(0, 0, -length);         // centre de la base
    // ... anneau de sommets, puis triangles
    mesh.vertices = verts;
    mesh.triangles = tris;
    mesh.RecalculateNormals();
    return mesh;
}
```

## Diamants de choc (Mach shock diamonds)

Dans un jet **supersonique sous-détendu**, la pression des gaz éjectés diffère de la pression ambiante : le flux oscille par une série de **chocs obliques et d'ondes de détente**, produisant des ondes **stationnaires** : les diamants brillants visibles derrière les moteurs.

`CreateDiamondMesh` génère des losanges alignés dans le panache, rendus en **Additive URP** (la lumière s'ajoute, parfaite pour du plasma).

L'espacement des diamants est proportionnel au diamètre de la tuyère et au nombre de Mach du jet :

$$L_{diamant} \approx 1{,}22\,D\,\sqrt{M_j^2 - 1}$$

Voir aussi [[03-Physique-de-Vol/Poussee-et-Afterburner]] et [[06-Audio-et-DSP/Chaine-des-Etats-Audio]].

Retour : [[04-VFX-et-Rendu-URP/index|VFX et rendu URP]]
EOF

cat << 'EOF' > 04-VFX-et-Rendu-URP/Rubans-de-Vortex.md
---
title: "Rubans de vortex"
tags:
  - vfx
  - vortex
  - aerodynamique
---

# Rubans de vortex

Script : `WingtipVortexRibbon.cs`.

## Physique : le tourbillon marginal

Au bout de l'aile, l'air à haute pression (intrados) s'enroule vers la zone de basse pression (extrados) et forme un **tourbillon marginal**. Plus la portance est élevée, plus ce vortex est intense. À forte charge, la baisse de pression locale provoque la **condensation** de la vapeur d'eau : le tourbillon devient visible.

La circulation du vortex est liée à la portance par le théorème de Kutta-Joukowski :

$$L' = \rho\, v\, \Gamma$$

Donc : fort facteur G ou forte vitesse $\Rightarrow$ vortex visible.

## Déclenchement

Le ruban apparaît selon l'angle de dérapage entre vitesse et nez :

```csharp
float slip = Vector3.Angle(rb.linearVelocity, transform.forward);
float gFactor = currentGForce;

float target = Mathf.Max(
    Mathf.InverseLerp(slipMin, slipMax, slip),
    Mathf.InverseLerp(gMin, gMax, gFactor),
    Mathf.InverseLerp(0.6f, 1.0f, speedRatio));

intensity = Mathf.MoveTowards(intensity, target, fadeSpeed * Time.deltaTime);
```

## Ruban double-face orienté caméra

Une ligne de largeur nulle est invisible. On construit un **ruban continu** dont chaque segment est élargi perpendiculairement à la fois à sa tangente et à la direction de la caméra (billboard cylindrique) :

```csharp
Vector3 tangent = (points[i + 1] - points[i]).normalized;
Vector3 toCam   = (cam.position - points[i]).normalized;
Vector3 side    = Vector3.Cross(tangent, toCam).normalized;

verts[2 * i]     = points[i] + side * halfWidth;
verts[2 * i + 1] = points[i] - side * halfWidth;
```

Le ruban est **double-face** (pas de culling) pour rester visible de tout angle.

```mermaid
flowchart LR
    A[Angle de dérapage] --> D[Intensité]
    B[Facteur G] --> D
    C[Vitesse] --> D
    D --> E[Alpha et largeur du ruban]
```

Voir [[03-Physique-de-Vol/Portance-et-Facteur-G]] et [[03-Physique-de-Vol/Aerofreins-et-Alignement]].

Retour : [[04-VFX-et-Rendu-URP/index|VFX et rendu URP]]
EOF

cat << 'EOF' > 04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1.md
---
title: "Mur du son Mach 1"
tags:
  - vfx
  - mach-1
  - prandtl-glauert
  - sonic-boom
---

# Mur du son Mach 1

Script : `SonicBoomEffect.cs`.

## Nombre de Mach

$$M = \frac{v}{c}$$

où $c$ est la vitesse du son. Dans le jeu, le franchissement est détecté par un rapport de vitesse :

$$\text{speedRatio} = \frac{v}{v_{Mach1}} \quad\text{et}\quad \text{machThresholdRatio} = 1{,}02$$

## Singularité de Prandtl-Glauert

En régime subsonique compressible, le coefficient de portance est corrigé par :

$$C_L = \frac{C_{L0}}{\sqrt{1 - M^2}}$$

Quand $M \to 1$, le dénominateur tend vers 0 : c'est la **singularité de Prandtl-Glauert**. Physiquement, la théorie linéaire s'effondre autour de Mach 1 (régime transsonique, ondes de choc). Le **cône de vapeur** visuel (condensation dans la chute de pression de l'onde) est le symbole de ce passage.

## Déclenchement avec hystérésis

```csharp
bool wasSupersonic = isSupersonic;

if (!isSupersonic && speedRatio >= machThresholdRatio)
    isSupersonic = true;
else if (isSupersonic && speedRatio < machThresholdRatio - 0.08f)
    isSupersonic = false;

if (isSupersonic && !wasSupersonic)
    StartCoroutine(PlayBoom());
```

L'hystérésis de `0.08f` évite que le bang se redéclenche en boucle si la vitesse oscille autour du seuil.

## Synchronisation audio-visuelle

Le cône s'étend, atteint son **pic d'expansion** puis se dissipe. Au pic (`boomPeakFraction = 0.15f`), on déclenche son et caméra :

```csharp
IEnumerator PlayBoom()
{
    float t = 0f;
    bool fired = false;

    while (t < duration)
    {
        t += Time.deltaTime;
        float k = t / duration;

        UpdateConeMesh(k);

        if (!fired && k >= boomPeakFraction)
        {
            fired = true;
            jetAudio.PlaySonicBoom();
            planeCamera.TriggerSonicBoomShake();
        }
        yield return null;
    }
}
```

```mermaid
sequenceDiagram
    participant S as SonicBoomEffect
    participant A as JetAudioController
    participant C as PlaneCamera
    S->>S: speedRatio >= 1.02
    S->>S: Expansion du cône
    S->>A: PlaySonicBoom() au pic 0.15
    S->>C: TriggerSonicBoomShake()
```

Voir [[05-Camera-et-Optique/Secousses-Procedurales]] et [[06-Audio-et-DSP/Chaine-des-Etats-Audio]].

Retour : [[04-VFX-et-Rendu-URP/index|VFX et rendu URP]]
EOF

# ===========================================================================
# 05-Camera-et-Optique
# ===========================================================================
cat << 'EOF' > 05-Camera-et-Optique/index.md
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
EOF

cat << 'EOF' > 05-Camera-et-Optique/FOV-et-Distorsion-URP.md
---
title: "FOV et distorsion URP"
tags:
  - camera
  - fov
  - lens-distortion
  - urp
---

# FOV et distorsion URP

## Champ de vision dynamique

Le **FOV** augmente avec la vitesse pour renforcer la perception de vitesse (élargissement du flux optique périphérique).

| Composante | Valeur |
|---|---|
| FOV de base | 60° |
| FOV à vitesse maximale | 85° |
| Bonus Afterburner | +8° |
| Bonus Mach 1 | +6° |

```csharp
float speedRatio = Mathf.Clamp01(forwardSpeed / maxSpeed);
float targetFov = Mathf.Lerp(baseFov, maxFov, speedRatio);

if (afterburnerActive) targetFov += 8f;
if (isSupersonic)      targetFov += 6f;

cam.fieldOfView = Mathf.Lerp(cam.fieldOfView, targetFov, fovLerp * Time.fixedDeltaTime);
```

Relation FOV, focale et taille de capteur :

$$\text{FOV} = 2\arctan\!\left(\frac{d}{2f}\right)$$

Augmenter le FOV équivaut à raccourcir la focale : l'espace paraît « étiré » et les objets proches défilent plus vite.

## Distorsion d'objectif URP

Un FOV large déforme visuellement les bords. Le `LensDistortion` du **Volume URP** accentue l'effet « tunnel de vitesse » :

```csharp
if (volume.profile.TryGet(out LensDistortion lens))
{
    lens.intensity.value = Mathf.Lerp(0f, -0.45f, speedRatio);
    lens.scale.value     = Mathf.Lerp(1f, 1.08f, speedRatio);
}
```

- `intensity = -0.45f` : distorsion en barillet.
- `scale = 1.08f` : **compensation** : une distorsion négative fait apparaître des bords noirs ; on agrandit légèrement l'image pour les masquer.

Mach 1 : [[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1]]. Afterburner : [[03-Physique-de-Vol/Poussee-et-Afterburner]].

Retour : [[05-Camera-et-Optique/index|Caméra et optique]]
EOF

cat << 'EOF' > 05-Camera-et-Optique/Secousses-Procedurales.md
---
title: "Secousses procédurales"
tags:
  - camera
  - shake
  - perlin
---

# Secousses procédurales

## Bruit de Perlin multi-axes

Un `Random.insideUnitSphere` donne un tremblement haché et brutal. Le **bruit de Perlin** produit un mouvement **continu et organique**. On échantillonne le bruit à des offsets différents pour chaque axe :

```csharp
Vector3 Shake(float intensity)
{
    float t = Time.time * shakeFrequency;
    float x = Mathf.PerlinNoise(t, 0.0f) * 2f - 1f;
    float y = Mathf.PerlinNoise(0.0f, t + 17.3f) * 2f - 1f;
    float z = Mathf.PerlinNoise(t + 41.7f, t) * 2f - 1f;
    return new Vector3(x, y, z) * intensity;
}
```

## Deux sources indépendantes

Les secousses sont séparées en **deux variables** pour pouvoir les régler et les combiner librement.

| Variable | Valeur | Type | Usage |
|---|---|---|---|
| `afterburnerShakeIntensity` | `0.08f` | Tremblement continu subtil | Pendant l'Afterburner |
| `machBoomShakeIntensity` | `0.45f` | Impulsion quadratique | Au passage de Mach 1 |

## Impulsion quadratique

Au bang supersonique, l'impulsion décroît en $k^2$ pour une attaque brutale et une queue douce :

$$\text{boomPunch} = (1 - k)\quad\Rightarrow\quad A(k) = \text{boomPunch}^2 = (1-k)^2$$

```csharp
public void TriggerSonicBoomShake() => boomTimer = boomDuration;

void UpdateShake()
{
    float afterburnerShake = afterburnerActive ? afterburnerShakeIntensity : 0f;

    float boomShake = 0f;
    if (boomTimer > 0f)
    {
        boomTimer -= Time.fixedDeltaTime;
        float boomPunch = Mathf.Clamp01(boomTimer / boomDuration);
        boomShake = machBoomShakeIntensity * boomPunch * boomPunch;
    }

    transform.position += Shake(afterburnerShake + boomShake);
}
```

Appelée depuis [[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1]].

Retour : [[05-Camera-et-Optique/index|Caméra et optique]]
EOF

# ===========================================================================
# 06-Audio-et-DSP
# ===========================================================================
cat << 'EOF' > 06-Audio-et-DSP/index.md
---
title: "Audio et DSP"
tags:
  - audio
  - dsp
  - index
---

# Audio et DSP

Script : `JetAudioController.cs`.

- [[06-Audio-et-DSP/Chaine-des-Etats-Audio|Chaîne des états audio]]
- [[06-Audio-et-DSP/Pitch-et-Filtrage-Procedural|Pitch et filtrage procédural]]

## Architecture

Le contrôleur gère **5 canaux `AudioSource` enfants** et un **`AudioLowPassFilter`**. Plusieurs couches partagent un même canal quand elles ne se superposent jamais (ex. allumage puis boucle).

```mermaid
flowchart TD
    J[JetAudioController] --> E[AudioSource Moteur]
    J --> R[AudioSource Crépitement]
    J --> A[AudioSource Afterburner]
    J --> W[AudioSource Vent]
    J --> B[AudioSource Bang supersonique]
    E --> L[AudioLowPassFilter]
```

Retour : [[index|Accueil du projet]]
EOF

cat << 'EOF' > 06-Audio-et-DSP/Chaine-des-Etats-Audio.md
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
EOF

cat << 'EOF' > 06-Audio-et-DSP/Pitch-et-Filtrage-Procedural.md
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
EOF

# ===========================================================================
# 07-UI-et-HUD
# ===========================================================================
cat << 'EOF' > 07-UI-et-HUD/index.md
---
title: "UI et HUD"
tags:
  - ui
  - hud
  - index
---

# UI et HUD

L'interface est affichée en surimpression de la vue du pilote et utilise `UnityEngine.UI` et **TextMeshPro**.

- [[07-UI-et-HUD/Jauges-et-Indicateurs|Jauges et indicateurs]]

## Principe

Le HUD **lit** l'état de `PlaneController` sans jamais le modifier : c'est un module **observateur**. Voir [[08-Architecture-Code/Diagramme-des-Dependances]].

Retour : [[index|Accueil du projet]]
EOF

cat << 'EOF' > 07-UI-et-HUD/Jauges-et-Indicateurs.md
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
EOF

# ===========================================================================
# 08-Architecture-Code
# ===========================================================================
cat << 'EOF' > 08-Architecture-Code/Diagramme-des-Dependances.md
---
title: "Diagramme des dépendances"
tags:
  - architecture
  - code
  - dependances
---

# Diagramme des dépendances

`PlaneController.cs` est le **cœur** du projet : il détient l'état physique (vitesse, énergie, entrées) et les autres modules le **lisent** pour produire effets, son, caméra et interface.

```mermaid
flowchart TD
    IN[InputSystem] --> PC[PlaneController.cs]
    PC --> AP[AfterburnerPlume]
    PC --> WV[WingtipVortexRibbon]
    PC --> SB[SonicBoomEffect]
    PC --> JA[JetAudioController]
    PC --> CAM[PlaneCamera]
    PC --> HUD[HUD]
    SB -->|PlaySonicBoom| JA
    SB -->|TriggerSonicBoomShake| CAM
```

## Rôle de chaque module

| Module | Lit depuis `PlaneController` | Documentation |
|---|---|---|
| `AfterburnerPlume` | throttle, afterburner | [[04-VFX-et-Rendu-URP/Tuyeres-et-Diamants-de-Choc]] |
| `WingtipVortexRibbon` | vitesse, dérapage, facteur G | [[04-VFX-et-Rendu-URP/Rubans-de-Vortex]] |
| `SonicBoomEffect` | `speedRatio` | [[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1]] |
| `JetAudioController` | throttle, afterburner, vitesse | [[06-Audio-et-DSP/Chaine-des-Etats-Audio]] |
| `PlaneCamera` | vitesse, afterburner, Mach | [[05-Camera-et-Optique/FOV-et-Distorsion-URP]] |
| HUD | énergie, throttle, états | [[07-UI-et-HUD/Jauges-et-Indicateurs]] |

## Principes de conception

- **Source unique de vérité** : l'état de vol vit dans `PlaneController` uniquement.
- **Dépendance à sens unique** : les modules d'effets lisent le contrôleur ; le contrôleur ne dépend pas d'eux.
- **Pas d'allocation par frame** : `MaterialPropertyBlock`, `Shader.PropertyToID` en cache.
- **Cohérence physique** : tout est cadencé sur `FixedUpdate()`.

Retour : [[index|Accueil du projet]]
EOF

echo ""
echo "==> Terminé. 27 fichiers dans Hyperdrive-Simulator/ (+ ../index.md si absent)."
find . -name "*.md" | sort
