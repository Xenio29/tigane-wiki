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
