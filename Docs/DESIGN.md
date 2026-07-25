# Planetary Transmitter
## Design Document
Version: 1.0

---

# Overview

Planetary Transmitter is a late-game logistics mod for Factorio: Space Age.

Rather than replacing rockets with a simple teleportation mechanic, Planetary Transmitter challenges players to construct and maintain an advanced beam transmission facility capable of moving enormous amounts of material between planets.

The reward is instant logistics.

The challenge is building the infrastructure capable of sustaining it.

---

# Vision

The mod should feel like operating a real industrial installation.

Every major increase in throughput should require meaningful engineering decisions.

Players should constantly balance:

- Power
- Heat
- Cooling
- Throughput
- Reliability
- Infrastructure

The best beam stations should feel earned.

---

# Core Principles

## Generator thermal model:

temperature change = heating - passive cooling

passive cooling = temperature difference from ambient × PassiveCoolingRate

## Infrastructure over Research

Research unlocks possibilities.

Infrastructure unlocks performance.

A player should never reach maximum throughput simply by researching the final technology.

---

## Optional Complexity

The basic beam station should remain accessible.

Advanced systems should improve performance rather than being mandatory.

Examples include:

- Plasma systems
- Emergency cooling
- Heat recovery
- Advanced cooling
- Diagnostics

---

## Physical Explanation

Every mechanic should have an in-universe explanation.

Avoid mechanics that exist only for balance.

If something consumes power, generates heat, or requires cooling, there should be a believable reason.

---

## Specialized Buildings

Every building should have a single primary purpose.

Avoid buildings that perform multiple unrelated tasks.

Complexity should emerge from interactions between buildings rather than one building performing every function.

---

# Facility Overview

A complete beam station consists of several specialized buildings.

Beam Generator

↓

Power Controller

↓

Beam Transmitter

Supported by:

- Passive Cooling
- Active Cooling
- Emergency Cooling
- Heat Export Module
- Fouroketone Extractor
- Future expansion modules

---

# Beam Generator

## Purpose

Generate the beam energy required for planetary transmission.

## Responsibilities

- Internal temperature simulation
- Beam energy production
- Efficiency calculation
- Integrity
- Operational state

## Does NOT

- Transmit items
- Produce vanilla heat
- Consume plasma directly

---

# Power Controller

## Purpose

Regulate electrical power entering the beam system.

## Responsibilities

- Beam regulation
- Throughput control
- High Flux management
- Electrical safety

## Failure Modes

- Overheating
- Automatic derating
- Fire
- Electrical damage

---

# Beam Transmitter

## Purpose

Focus and transmit the beam toward another planet.

Future responsibilities may include:

- Beam alignment
- Transmission quality
- Destination handling

---

# Cooling Philosophy

Cooling exists in multiple layers.

## Passive Cooling

Always active.

Maintains idle operating temperatures.

Requires no player interaction.

---

## Active Cooling

Consumes power and/or coolant.

Supports sustained operation.

---

## Emergency Cooling

Automatic safety system.

Consumes massive amounts of water and electricity.

Designed to prevent catastrophic failure.

Should never become the primary cooling solution.

---

# Heat Philosophy

Temperature is an internal simulation.

It is not equivalent to vanilla Factorio heat.

If interaction with vanilla heat is added, it should occur through dedicated support buildings rather than directly through the Beam Generator.

---

# High Flux Mode

High Flux Mode is an advanced operating state.

Requirements may include:

- Fusion plasma
- Advanced cooling
- Large electrical infrastructure

Benefits:

- Dramatically increased throughput

Costs:

- Increased heat generation
- Greater cooling demand
- Higher operating costs
- Increased risk of failure

Normal gameplay should never require High Flux Mode.

---

# Plasma Philosophy

Fusion plasma is an optional late-game enhancement.

It should never be required to operate the beam station.

Instead, plasma unlocks operating modes impossible under normal conditions.

Players choosing to build plasma infrastructure should be rewarded with significantly greater throughput.

---

# Utilities

## Electricity

Primary energy source.

Required by every beam station.

---

## Water

Used for:

- Generator cooling
- Emergency cooling

---

## Fluoroketone

Used primarily for precision cooling of electrical systems operating in High Flux Mode.

Water alone should not sustain prolonged High Flux operation.

---

## Fusion Plasma

Enables High Flux Mode.

Consumed continuously while High Flux is active.

---

# Failure Philosophy

Failures should escalate gradually.

Players should receive warnings before catastrophic loss.

Typical progression:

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

The goal is to create engineering problems rather than sudden punishment.

---

# Throughput Philosophy

Higher throughput should result from better facility design.

Target progression (subject to balancing):

MK1

50–100 items/sec

MK2

250–500 items/sec

MK3

1,000–2,000 items/sec

MK3 + High Flux

5,000–10,000 items/sec

These values should emerge from infrastructure rather than fixed machine statistics whenever practical.

---

# Progression

Early Game

Simple beam station.

Electricity only.

Reliable operation.

---

Mid Game

Improved cooling.

Higher throughput.

Improved efficiency.

---

Late Game

High Flux Mode.

Fusion plasma.

Fluoroketone cooling.

Industrial-scale transmission.

---

# Long-Term Vision

The ultimate beam station should resemble an industrial complex rather than a single machine.

Players should design entire facilities consisting of:

- Multiple generators
- Multiple controllers
- Cooling plants
- Emergency systems
- Plasma infrastructure
- Heat recovery
- Maintenance systems

The facility itself becomes the end-game engineering challenge.

---

# Success Criteria

A successful Planetary Transmitter design should make players feel:

"I didn't just build a teleporter.

I engineered an interplanetary beam facility."