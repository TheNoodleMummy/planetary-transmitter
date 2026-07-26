# Planetary Transmitter - ChatGPT Development Context
Version: 2.0
Last Updated: July 2026

---

# Project Vision

Planetary Transmitter is a late-game logistics mod for Factorio: Space Age.

The original goal was simply to create a faster alternative to interplanetary rockets.

The project has since evolved into a full engineering-focused logistics mod where players construct a massive beam transmission facility capable of replacing rockets through infrastructure, planning, and optimization rather than magic.

The player should feel like they are operating an advanced industrial installation rather than placing a teleport building.

---

# Golden Rule

Planetary Transmitter is not a teleportation mod.

It is an engineering mod whose reward is near-instant planetary logistics.

Players should never feel that throughput is "free."

Every increase in performance should require additional infrastructure, planning, or maintenance.

The satisfaction should come from designing a facility capable of extraordinary throughput, not simply unlocking it through research.

---

# Core Design Philosophy

Every mechanic must have a physical explanation.

Avoid "magic" gameplay wherever possible.

Infrastructure should unlock performance.

The best throughput should come from excellent factory design, not simply crafting higher tier machines.

Complexity should always be optional.

A player should be able to build a basic beam station that works.

Players who enjoy optimization should be rewarded with dramatically higher performance.

---

# Development Philosophy

Readable code is preferred over clever code.

Keep files focused.

One responsibility per module.

Use registries rather than giant if-statements.

Avoid duplicated logic.

Never optimize prematurely.

Design first.

Implement second.

---

# Folder Structure

control.lua

scripts/

core/
- constants.lua
- defines.lua
- environment.lua
- events.lua
- logger.lua
- registry.lua
- simulation.lua
- storage.lua

beam_generator/

power_controller/

transmitter/

future/

prototypes/

graphics/

locale/

---

# Coding Standards

Use local functions whenever possible.

Public API only at the bottom of files.

Separate files into:

Private Helpers

Public API

Use descriptive names.

Avoid abbreviations.

Prefer early returns.

No magic numbers.

Everything configurable belongs inside constants.lua.

Enums belong inside defines.lua.

---

# Storage Philosophy

Global state is accessed only through storage.lua.

Never manipulate the Factorio storage table directly.

Always use Storage.generators()

Storage.controllers()

Storage.transmitters()

etc.

---

# Registry Philosophy

Every gameplay entity owns its own logic.

Registry is responsible for:

creation

destruction

updating

No gameplay logic inside registry.lua.

---

# Logging Philosophy

Logger.info()

Logger.warn()

Logger.error()

Logger.debug()

Debug logging can be disabled.

Game.print should only be used during development.

Eventually logging should primarily go to factorio-current.log.

---

# Simulation Philosophy

Simulation is deterministic.

Every entity updates through simulation.lua.

simulation.lua never contains gameplay logic.

It only calls update() on registered entities.

---

# Current Gameplay Systems

Implemented

✓ Generator registry

✓ Entity lifecycle

✓ Temperature simulation

✓ State machine

✓ Tier configs

✓ Efficiency calculation

✓ Environment service

✓ Dynamic ambient temperature

---

# Planned Gameplay Systems

Beam transmission

Power Controller

Transmitter

Cooling

Heat Export

Fouroketone Extraction

Integrity

Damage

Emergency Cooling

High Flux Mode

---

# Generator Philosophy

The Beam Generator is the heart of the facility.

It produces beam energy.

It does NOT directly transmit items.

It maintains:

temperature

efficiency

integrity

state

The generator has an internal temperature.

This temperature is NOT vanilla heat.

Heat interaction with vanilla heat networks will eventually occur through dedicated external buildings.

---

# Power Controller Philosophy

The Power Controller regulates beam power.

Normal operation requires only electricity.

High Flux Mode introduces additional thermal load.

Future versions may require fluoroketone cooling during High Flux.

Potential future failure states include overheating, derating, and fire.

---

# Cooling Philosophy

Cooling is divided into three stages.

Passive Cooling

Always active.

Free.

Maintains idle temperature.

Active Cooling

Consumes resources.

Supports sustained operation.

Emergency Cooling

Automatic.

Very expensive.

Massive water and power consumption.

Prevents catastrophic failure.

Not intended for continuous operation.

---

# High Flux Philosophy

High Flux Mode is an advanced operating mode.

It is NOT required for normal gameplay.

Requirements may include:

Fusion plasma

Advanced cooling

Large electrical infrastructure

Rewards:

Massively increased throughput.

Higher thermal stress.

Greater engineering challenge.

---

# Throughput Philosophy

Higher throughput should come from infrastructure.

Not simply better machines.

Target progression (subject to balancing)

MK1

~100 items/sec

MK2

~500 items/sec

MK3

~2,000 items/sec

High Flux

5,000–10,000 items/sec

---

# Design Rules

Every building should have one primary responsibility.

Avoid "god entities."

New mechanics should preferably become support buildings.

Examples:

Heat Export Module

Emergency Cooler

Fouroketone Extractor

Diagnostics

Maintenance

---

# Future Ideas

Controller fire state

Integrity degradation

Automatic derating

Heat export building

Cryogenic cooling

Diagnostics building

Maintenance systems

Circuit network integration

Planet-specific balancing

High Flux automation

---

# Current Roadmap

PT-004

Generator simulation

PT-005

Power Controller

PT-006

Transmission

PT-007

Cooling

PT-008

Advanced systems

PT-009

Polish

---

# Important Reminder

Always prioritize gameplay over realism.

However, when realism improves gameplay, prefer realistic explanations.

Whenever designing a new mechanic, ask:

"What engineering problem does this create for the player?"

If the answer is "none," reconsider the mechanic.

No hard temperature clamp.
Water can be consumed.
Fluoroketone is returned, not consumed.
Plasma is optional high-flux only.
Maintenance cannot happen while hot/active.

## PT-004.5 Generator Thermal Lifecycle

Completed.

The Beam Generator now has a full thermal lifecycle:

States:
- RUNNING
- OVERHEATING
- EMERGENCY_SHUTDOWN
- COOLDOWN
- STARTING

Thermal behaviour:
- Temperature is not hard clamped.
- Excess temperature can damage generator integrity.
- Efficiency decreases as temperature rises.
- Reaching MaximumTemperature triggers emergency shutdown.
- Emergency shutdown stops heat generation.
- Generator cools down naturally.
- Generator remains shut down after cooling until an explicit restart is requested.

Important design decisions:
- Shutdown is a latched safety state, not an automatic reset.
- Cooling restores temperature but does not repair integrity.
- Integrity damage is time-based and independent of update frequency.
- Future restart control should come from player interaction, Maintenance Station, or automation systems.

Next planned work:
PT-004.6
Continue generator improvements before moving into Power Controller systems.