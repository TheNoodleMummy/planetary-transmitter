# Planetary Transmitter – ChatGPT Project Context

**Project ID:** PTX-2026-A  
**Context Version:** 1.0  
**Project Started:** 2026-07-25

---

# Project Vision

Planetary Transmitter is a Factorio: Space Age logistics mod that expands late-game interplanetary logistics.

The goal is **not** to replace vanilla logistics, but to provide a new engineering challenge centered around massive beam transmission facilities.

The player should design industrial infrastructure capable of moving huge amounts of cargo between planets and space platforms.

The mod should feel like an extension of vanilla Factorio rather than a magic teleportation system.

---

# Core Design Philosophy

This is the single most important design rule.

> A correctly engineered beam facility should run forever.

A player that designs enough power, enough cooling and stays within certified operating limits should never experience:

- random failures
- cargo loss
- permanent machine damage
- required maintenance

The facility should behave like every other well-designed factory in Factorio.

---

# Engineering Philosophy

Problems must always have engineering solutions.

The player should solve problems by improving their factory.

Never by hoping for better RNG.

---

# Machine Architecture

The beam system is intentionally modular.

## Planetary Transmitter

Purpose:

- Stores items
- Selects destination
- Interfaces with logistics
- Requests beam transfers

Does NOT generate beam power.

---

## Beam Generator

Purpose:

- Generates the matter transmission beam
- Converts electrical power into beam energy
- Produces heat
- Has a thermal mass

---

## Power Controller

Purpose:

- Controls beam output
- Controls operating mode
- Calculates beam stability
- Displays diagnostics

---

## Cooling Systems

Multiple cooling solutions should exist.

Examples:

- Heat Pipes
- Fluoroketone Cooling

Heat pipes are cheap and reliable.

Fluoroketone is expensive but supports extremely high sustained throughput.

Neither system is strictly better.

They solve different engineering problems.

---

# Operating Modes

## SAFE

Default.

Never loses cargo.

Automatically waits if conditions are unsafe.

---

## AUTO

Intelligent operating mode.

Automatically adjusts throughput to remain inside safe operating limits.

Never loses cargo.

This should become the default mode most players use.

---

## OVERDRIVE

Experimental mode.

Disables safety interlocks.

Allows throughput beyond certified operating limits.

Possible consequences:

- cargo loss
- beam generator damage
- reduced beam quality

Overdrive is always an intentional player decision.

The player must never accidentally enter Overdrive.

---

# Heat

Heat is temporary.

Heat is generated during transmission.

Cooling removes heat.

Heat alone must never permanently damage machines during SAFE or AUTO operation.

---

# Integrity

Integrity is permanent machine condition.

Integrity only decreases when:

- Overdrive is used
- catastrophic beam failures occur

Normal operation never wears machines.

Repairs restore integrity.

---

# Beam Quality

Beam quality depends on:

- available power
- cooling capacity
- generator integrity
- transmission distance
- environmental interference

Beam quality determines how reliable the transmission is.

---

# Cargo Loss

SAFE

Impossible.

AUTO

Impossible.

OVERDRIVE

Possible.

Cargo loss is only allowed after the player intentionally disables the safety systems.

No random losses during normal gameplay.

---

# Distance

Distance reduces beam stability.

Long-distance transmission requires better infrastructure.

---

# Environmental Interference

Different regions of space may interfere with beam transmission.

Examples:

- Nauvis Orbit
- Vulcanus Orbit
- Aquilo Orbit
- Lost Planet Region

Interference should encourage better engineering and relay stations.

---

# Future Buildings

Planned:

- Beam Generator
- Power Controller
- Quantum Capacitor
- Beam Relay Station
- Heat Buffer Systems
- Advanced Cooling
- Cryogenic Cooling
- Future Beam Generator Tiers

---

# Development Principles

Whenever implementing new mechanics, follow these rules.

1. Engineering over randomness.
2. Automation over micromanagement.
3. Infrastructure over magic.
4. Clear diagnostics over hidden mechanics.
5. Modular buildings instead of one building doing everything.
6. Late-game systems should reward good factory design.

---

# Current Development Status

Working:

- Transmitter inventory
- Receiver inventory
- Platform selection GUI
- Local transfers
- Platform transfers

Next Major Milestone:

Beam Infrastructure

This includes:

- Beam Generator
- Power Controller
- Cooling
- Heat simulation
- Beam diagnostics

---

# Collaboration Notes

This document is the canonical design reference for the project.

Whenever future design decisions are made, update this document instead of relying on conversation history.

The goal is for any future development session to resume by reading this file first.