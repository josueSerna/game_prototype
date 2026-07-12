# Style Guide

This document defines the coding standards for the project.

Every contributor must follow these guidelines.

---

# Language

- All code must be written in English.
- Comments must be written in English.
- Documentation must be written in English.

---

# Naming Conventions

## Variables

Use snake_case.

✅ Good

```gdscript
var player_health: int = 100
var move_speed: float = 250.0
var is_grounded: bool = false
```

❌ Bad

```gdscript
var playerHealth = 100
var MoveSpeed = 250
```

---

## Functions

Use snake_case.

```gdscript
func move_player() -> void:
```

```gdscript
func take_damage(amount: int) -> void:
```

---

## Constants

Use UPPER_CASE.

```gdscript
const MAX_HEALTH: int = 100
const WALK_SPEED: float = 220.0
```

---

## Classes

Use PascalCase.

```gdscript
class_name PlayerController
```

---

## Scene Files

Use snake_case.

```
player.tscn
enemy.tscn
health_bar.tscn
```

---

## Script Files

Use snake_case.

```
player.gd
enemy.gd
game_manager.gd
```

---

# Type Safety

Always declare types whenever possible.

✅

```gdscript
var health: int = 100
```

❌

```gdscript
var health = 100
```

---

# Constants

Every value that never changes during runtime must be declared as const.

```gdscript
const MAX_SPEED: float = 320.0
```

---

# Script Layout

Scripts must always follow the same order.

```gdscript
extends CharacterBody2D

# ==========================================================
# CONSTANTS
# ==========================================================

# ==========================================================
# EXPORTED VARIABLES
# ==========================================================

# ==========================================================
# VARIABLES
# ==========================================================

# ==========================================================
# NODE REFERENCES
# ==========================================================

# ==========================================================
# SIGNALS
# ==========================================================

# ==========================================================
# LIFECYCLE
# ==========================================================

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	pass

# ==========================================================
# PUBLIC METHODS
# ==========================================================

# ==========================================================
# PRIVATE METHODS
# ==========================================================
```

---

# Public Methods

Public methods should not start with "\_".

```gdscript
func attack():
```

---

# Private Methods

Private methods must start with "\_".

```gdscript
func _die():
```

---

# Exported Variables

Always place exported variables before normal variables.

```gdscript
@export var speed: float = 250.0

var health: int = 100
```

---

# Node References

Always use typed @onready references.

```gdscript
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
```

---

# Magic Numbers

Avoid magic numbers.

❌

```gdscript
velocity.x = 317
```

✅

```gdscript
const WALK_SPEED: float = 317.0

velocity.x = WALK_SPEED
```

---

# Line Length

Maximum line length:

100 characters.

---

# Indentation

Use tabs.

Never use spaces for indentation.

---

# File Organization

Every feature must have its own folder.

Example

player/

- player.tscn
- player.gd
- player.png
- player_animation.tres

Never spread related files across the project.

---

# Comments

Comments should explain WHY.

Avoid explaining WHAT.

✅

```gdscript
# Prevents double jumping after landing.
```

❌

```gdscript
# Adds 1 to jumps.
```

The code already explains that.

---

# General Rules

- Keep functions short.
- Prefer composition over large scripts.
- Keep one responsibility per class.
- Prefer readable code over clever code.
- Remove unused code immediately.
- Avoid commented-out code.
