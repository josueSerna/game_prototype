# Architecture

This document defines the project architecture.

Every contributor should follow these guidelines.

---

# Philosophy

The project follows a Scene-Based Architecture.

Everything in the game should be represented as a reusable scene whenever possible.

Examples:

- Player
- Enemy
- NPC
- Projectile
- Chest
- Door
- UI Panels

Everything should be modular.

---

# Folder Structure

project/

assets/
addons/
autoload/
docs/
resources/
save/

scenes/

scripts/

---

# Scenes

Every gameplay element should have its own folder.

Example

scenes/

player/

enemy/

npc/

levels/

ui/

common/

---

Each scene folder should contain every related file.

Example

player/

player.tscn
player.gd
player.png
player_animation.tres

Avoid separating assets from their scene unless they are shared.

---

# Scene Responsibilities

Every scene should have a single responsibility.

Good

Player

Enemy

Pause Menu

Inventory

Bad

GameScene

PlayerManager

EverythingController

---

# Root Nodes

Choose the correct root node.

Player

CharacterBody2D

Enemy

CharacterBody2D

Interactive Object

Area2D

Static Environment

StaticBody2D

Decorative Objects

Node2D

UI

Control

Never use Node2D as the root unless no specialized node exists.

---

# Script Responsibilities

Each script should have one responsibility.

Avoid scripts larger than 400 lines.

If a script grows too much, split it into components.

Example

player/

components/

movement_component.gd

combat_component.gd

health_component.gd

inventory_component.gd

---

# Components

Components should encapsulate one feature.

Examples

HealthComponent

MovementComponent

AttackComponent

InventoryComponent

DialogueComponent

Components should not know about unrelated systems.

---

# Autoloads

Autoloads are global services.

Use them only for systems shared across the whole game.

Examples

GameManager

SceneManager

AudioManager

SaveManager

SettingsManager

Never store gameplay logic inside Autoloads.

Autoloads should coordinate systems, not replace them.

---

# Signals

Prefer Signals over direct references whenever possible.

Good

Enemy emits

enemy_died

QuestManager listens.

Bad

Enemy directly modifies QuestManager.

Signals reduce coupling.

---

# References

Always prefer typed references.

Good

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

Avoid

var sprite

---

# Communication

Communication priority

1.

Signals

↓

2.

Direct references

↓

3.

Autoloads

Avoid circular dependencies.

---

# Resources

Resources should store data.

Examples

Weapons

Items

Enemies Stats

Dialogue Data

Resources should not contain gameplay logic.

---

# Levels

Each level should be its own scene.

Example

levels/

forest/

forest_level.tscn

cave/

cave_level.tscn

castle/

castle_level.tscn

---

# UI

UI should never contain gameplay logic.

UI displays information.

Gameplay modifies information.

Example

HealthBar displays HP.

Player changes HP.

---

# State Machines

Complex entities should use State Machines.

Examples

Player

Enemy

Boss

States

Idle

Run

Jump

Attack

Dead

Avoid giant if/else blocks.

---

# Managers

Managers coordinate systems.

Managers should not replace gameplay objects.

Good

AudioManager

SaveManager

SceneManager

Bad

EnemyManager controlling every enemy.

---

# Reusability

Every scene should be reusable.

A projectile should work for

Player

Enemy

Boss

without modifications.

---

# Performance

Avoid unnecessary processing.

Disable processing when not needed.

Use object pooling when spawning many objects.

---

# Dependency Rule

Gameplay objects should not depend on UI.

UI may depend on gameplay.

Correct

Player

↓

HealthBar

Incorrect

HealthBar

↓

Player movement

---

# Future Growth

Every new feature should be designed with extension in mind.

Avoid hardcoded values.

Prefer reusable systems.

Keep the project modular.
