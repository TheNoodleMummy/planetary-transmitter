# looking for Art poeple i will have some AI created place holder for inspiration, feel free to contact me (on hold)



# Planetary Transmitter

A Factorio: Space Age mod introducing large-scale planetary beam logistics.

Build powerful transmission facilities capable of moving resources between planets and space platforms while managing extreme power requirements, heat, cooling, and beam stability.

The goal is not simply teleportation.

The goal is to create a new engineering challenge:
**design a beam network that can run reliably and indefinitely.**

---

## Overview

Planetary Transmitter adds a modular beam transportation system to Factorio.

Instead of one magical teleportation building, the system is built from multiple industrial components:

- Cargo transmitters
- Beam generators
- Power management
- Cooling infrastructure
- Stability systems
- Future relay networks

A correctly engineered facility should operate continuously without player intervention.

---

# Design Philosophy

## Engineering over randomness

Factorio rewards good factory design.

Planetary Transmitter follows the same principle.

Normal operation should never randomly destroy cargo or damage machines.

Failures should happen because:

- the player does not have enough power,
- cooling is insufficient,
- the distance is too extreme,
- the system is intentionally pushed beyond limits.

Every problem should have an engineering solution.

---

# Current Features

## Working

✅ Planetary transmitter inventory system

✅ Destination selection GUI

✅ Space platform destinations

✅ Local and planetary item transfers

✅ Modular transfer architecture

---

# Planned Features

## Beam Infrastructure

### Beam Generator

A dedicated machine responsible for creating the transmission beam.

Responsibilities:

- convert electrical power into beam energy
- generate heat
- maintain beam quality
- support high throughput operation

---

## Power Controller

A dedicated control system for managing beam operation.

Planned operating modes:

### Safe Mode

The default operating mode.

- No cargo loss
- No machine damage
- Automatically reduces throughput
- Stops when conditions are unsafe

---

### Automatic Mode

Designed for long-term operation.

- Adjusts throughput automatically
- Balances power usage
- Manages heat generation
- Keeps the system within safe limits

---

### Overdrive Mode

Experimental operation beyond certified limits.

Allows:

- higher throughput
- emergency transmissions
- extreme performance

Possible consequences:

- cargo loss
- beam generator damage
- reduced beam quality

Overdrive is always an intentional player decision.

---

# Heat and Cooling

Beam transmission requires enormous amounts of energy.

That energy creates heat that must be managed.

## Heat Pipes

A reliable early solution.

Advantages:

- simple
- dependable
- compatible with existing factory designs

Limitations:

- limited heat transfer capacity

---

## Fluoroketone Cooling

An advanced cooling system designed for extreme throughput.

Advantages:

- very high cooling capacity
- supports massive sustained transmissions

Limitations:

- expensive infrastructure
- advanced fluid requirements

---

# Beam Stability

Beam stability is affected by:

- available power
- cooling capacity
- generator integrity
- transmission distance
- environmental interference

A stable beam operates efficiently.

An unstable beam may require reduced throughput or emergency measures.

---

# Integrity System

Beam generators are designed for continuous operation.

Normal operation does not wear machines down.

Integrity damage only occurs when the player deliberately exceeds safe operating limits.

Examples:

- prolonged Overdrive usage
- extreme thermal stress
- unsafe transmission conditions

---

# Future Systems

Planned future additions:

## Quantum Capacitors

Temporary energy storage for:

- emergency transmissions
- high-power bursts
- stabilizing extreme operations

---

## Beam Relay Stations

Long-distance transmission infrastructure.

Possible uses:

- reducing effective distance
- improving stability
- enabling deep-space logistics

---

## Advanced Beam Technology

Future upgrades may include:

- improved beam focusing
- higher transmission tiers
- deep-space communication
- interplanetary logistics networks

---

# Development Roadmap

## Phase 1 - Core Logistics

Completed:

- transmitter system
- inventory handling
- destination selection
- basic transfers

---

## Phase 2 - Beam Infrastructure

In development:

- beam generator
- power controller
- heat simulation
- cooling systems

---

## Phase 3 - Advanced Systems

Planned:

- overdrive
- integrity
- capacitors
- relay stations
- extreme distance transmission

---

# Development Philosophy

Planetary Transmitter follows these rules:

1. Automation over micromanagement.
2. Engineering over randomness.
3. Clear systems over hidden mechanics.
4. Modular machines over one building doing everything.
5. Reliable operation should be rewarded.
6. Risk should come from player choice.

---

# Documentation

The project documentation can be found in:

```
Docs/
├── CHATGPT_CONTEXT.md
├── DESIGN.md
├── ROADMAP.md
├── DEVLOG/
└── adr/
```

Architecture decisions are documented through ADR files.

---

# Contributing

Contributions, suggestions, and testing feedback are welcome.

Before adding major systems, please consider:

- Does this create an interesting engineering challenge?
- Does this fit the Factorio design philosophy?
- Does this avoid unnecessary randomness or micromanagement?

---

# License

See LICENSE for details.

---

# Project Status

Early development.

The core logistics foundation is working.

Major upcoming milestone:
**Beam Infrastructure**
