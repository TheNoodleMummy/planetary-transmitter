# Planetary Transmitter Roadmap

Version 2.0

---

# Overview

Planetary Transmitter is developed in incremental milestones.

Each phase should result in a playable improvement while also laying the foundation for future systems.

The guiding principle is:

> **Build the foundation first. Add complexity only when the foundation is proven.**

---

# Phase 1 — Core Framework ✅

**Goal**

Create a stable and maintainable codebase.

## PT-001 – Project Foundation ✅

* Mod structure
* Event registration
* Storage system
* Logging
* Constants & Defines
* Registry architecture

## PT-002 – Core Framework ✅

* Entity registration
* Simulation loop
* Lifecycle management
* Debug systems
* Environment service

---

# Phase 2 — Beam Generator ✅ (In Progress)

**Goal**

Create a functioning Beam Generator simulation.

## PT-003 – Beam Generator Foundation ✅

* Generator prototype
* Entity registration
* Basic simulation
* Temperature system
* State machine

## PT-004 – Generator Simulation 🔄

### Completed

* Tier configuration
* Efficiency simulation
* Dynamic ambient temperature
* Generator states
* Temperature progression

### Remaining

* Integrity
* Generator balancing
* Heat equilibrium tuning

**Milestone**

A Beam Generator can operate continuously with believable thermal behaviour.

---

# Phase 3 — Power Controller

**Goal**

Introduce electrical regulation and throughput control.

## PT-005

### Foundation

* Controller prototype
* Registration
* Storage
* Simulation

### Features

* Beam power regulation
* Throughput limits
* Power consumption
* Controller state machine

### Future Expansion

* Thermal simulation
* Automatic derating
* Controller damage
* Fire state
* Circuit network support

**Milestone**

The Beam Generator can no longer operate independently and requires a Power Controller.

---

# Phase 4 — Beam Transmission

**Goal**

Move items between planets.

## PT-006

* Transmission requests
* Inventory handling
* Destination linking
* Item serialization
* Beam timing
* Throughput balancing

**Milestone**

Functional planetary transmission.

---

# Phase 5 — Cooling Systems

**Goal**

Introduce infrastructure beyond electricity.

## PT-007

Passive Cooling

* Ambient cooling
* Idle equilibrium

Active Cooling

* Water cooling
* Cooling modules
* Sustained operation

Emergency Cooling

* Automatic activation
* Massive water consumption
* Massive power draw
* Generator protection

Heat Export

* Export generator heat
* Vanilla heat compatibility

**Milestone**

Cooling becomes a core engineering challenge.

---

# Phase 6 — High Flux

**Goal**

Reward advanced infrastructure.

## PT-008

Fusion Plasma

* Plasma consumption
* High Flux activation

High Flux

* Increased throughput
* Increased heat generation
* Greater electrical load

Fluoroketone Cooling

* Controller cooling
* High Flux requirement
* Cryogenic infrastructure

**Milestone**

A fully developed facility dramatically outperforms rockets.

---

# Phase 7 — Reliability

**Goal**

Reward good engineering.

## PT-009

Generator Integrity

* Long-term wear
* Maintenance

Controller Reliability

* Overheating
* Fire state
* Damage

Failure Escalation

Normal

↓

Warm

↓

Hot

↓

Overheated

↓

Failure

↓

Critical Failure

**Milestone**

Failures become engineering problems rather than instant punishment.

---

# Phase 8 — Advanced Facility Systems

**Goal**

Transform individual machines into a complete industrial complex.

## PT-010

Support Buildings

* Diagnostics
* Heat Export Module
* Fouroketone Extraction
* Maintenance systems

Automation

* Circuit integration
* Alerts
* Automatic shutdown
* High Flux automation

Planet Support

* Planet-specific balancing
* Environmental modifiers

**Milestone**

The player manages an entire beam facility rather than individual machines.

---

# Phase 9 — Polish & Release

## PT-011

Gameplay

* Full balancing
* GUI polish
* Sound effects
* Visual effects

Content

* Localisation
* Graphics
* Icons
* Animations

Documentation

* Wiki
* Examples
* Migration notes

Testing

* Multiplayer
* UPS profiling
* Bug fixing

---

# Long-Term Vision

The strongest Planetary Transmitter installations should resemble industrial power plants rather than teleporters.

Late-game facilities are expected to contain:

* Multiple Beam Generators
* Multiple Power Controllers
* Dedicated cooling infrastructure
* Emergency cooling systems
* Plasma distribution
* Fluoroketone cooling
* Heat recovery
* Maintenance infrastructure

The ultimate reward is near-instant planetary logistics capable of sustaining approximately **10,000 items per second**, achieved through engineering excellence rather than simply unlocking higher-tier machines.

---

# Design Reminder

Every new feature should answer one question:

> **Does this make designing a beam facility more interesting?**

If the answer is no, reconsider the feature before implementing it.
