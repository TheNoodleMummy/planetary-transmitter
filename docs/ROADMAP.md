## Status Legend

✅ Completed  
🚧 In development  
📋 Planned  
💡 Ideas


# Planetary Transmitter Roadmap

This document describes the planned development path for Planetary Transmitter.

The roadmap is flexible and may change as systems are tested and balanced.

The main goal is to build a deep, engineering-focused planetary logistics system while keeping the Factorio design philosophy.

---

# Completed

## Phase 1 - Core Logistics Foundation

Status: Completed ✅

Goals:

Create the basic transport system.

Implemented:

- Planetary Transmitter entity
- Item storage
- Destination selection GUI
- Platform destination support
- Local transfers
- Platform transfers
- Basic transfer control system

Design decisions:

- The transmitter remains a logistics container.
- Inventory handling is separated from beam generation.

---

# Phase 2 - Stable Infrastructure

Status: Completed ✅

Goals:

Create a reliable foundation for future systems.

Completed:

- Modular script architecture
- Transfer system cleanup
- GUI improvements
- Destination saving
- Error handling improvements
- Documentation structure

---

# Phase 3 - Beam Infrastructure

Status: Current Development 🚧

Goal:

Move from item movement to actual beam technology.

---

## Beam Generator 📋

Purpose:

The machine responsible for creating the transmission beam.

Planned features:

- Electrical power consumption
- Beam energy generation
- Heat production
- Thermal buffer
- Beam output limits

Design goals:

- High throughput
- Long operating life
- No normal wear

---

## Power Controller📋

Purpose:

Manage beam operation.

Features:

- Power monitoring
- Beam output control
- Operating modes
- Stability calculations

Operating modes:

### Safe

- Maximum reliability
- No cargo loss
- Automatic shutdown when unsafe

### Auto

- Automatic balancing
- Optimized throughput
- Intended default mode

### Overdrive

- Maximum output
- Ignores safety limits
- Possible consequences

---

# Phase 4 - Thermal Management 📋

Status: Planned

Goal:

Create meaningful cooling engineering.

---

## Heat System 📋

Features:

- Beam heat generation
- Heat storage
- Thermal capacity
- Cooling requirements

Heat should be:

- predictable
- manageable
- solvable through engineering

---

## Cooling Infrastructure 📋

### Heat Pipes 📋

Purpose:

Accessible cooling solution.

Characteristics:

- cheap
- simple
- limited throughput

---

### Fluoroketone Cooling 📋

Purpose:

Late-game extreme cooling.

Characteristics:

- expensive
- powerful
- supports massive transmissions

---

# Phase 5 - Beam Stability 📋

Status: Planned

Goal:

Introduce distance and environmental challenges.

Factors:

## Distance 📋

Longer transmissions require:

- more power
- better cooling
- improved stability systems

---

## Environmental Interference 📋

Certain locations may create additional challenges.

Possible examples:

- asteroid fields
- deep-space regions
- extreme planetary environments

---

# Phase 6 - Advanced Infrastructure 📋

Status: Planned

Goal:

Allow players to build large transmission networks.

---

## Quantum Capacitors 📋💡

Purpose:

Energy buffering.

Uses:

- emergency power
- burst transmissions
- stabilizing high-output beams

---

## Beam Relay Stations 💡

Purpose:

Improve long-distance transmission.

Possible functions:

- reduce effective distance
- improve stability
- extend network range

---

# Phase 7 - Endgame Systems 💡

Status: Future

Possible features:

- advanced beam generators
- multiple beam tiers
- deep-space logistics
- specialized transmission technology
- massive industrial beam facilities

---

# Design Rules

All future additions should follow these principles:

## No unnecessary randomness

Failures should have understandable causes.

---

## Player choice matters

Risk should come from decisions like:

- enabling Overdrive
- exceeding limits
- pushing extreme distances

---

## Automation first

A well-designed factory should run without constant attention.

---

## Infrastructure over magic

Large problems should require large solutions.

---

# Current Focus

The next major objective is:

## Beam Infrastructure

Priority order:

1. Beam Generator prototype
2. Power consumption system
3. Heat buffer
4. Cooling interface
5. Beam stability calculations
6. Operating modes