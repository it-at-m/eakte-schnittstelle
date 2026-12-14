# 010 - Group Outbound Adapters by External System

Status: Accepted
Date: 2026-12-03

## Context

The gateway accesses the Fabasoft Gov Suite through two required protocols, SOAP and WebDAV, which need to share FSC-specific logic. This raises the question of how to organize the adapters for that case.

- **By external system:** Group SOAP and WebDAV under FSC and share FSC-specific logic.
- **By technology:** Separate SOAP and WebDAV adapters, duplicate some logic, and move relevant shared concepts into the core.

## Decision

Group outbound adapters by external system, with separate SOAP and WebDAV packages under FSC.
Place shared FSC-specific logic in their common parent to avoid duplication without leaking external-system details into the core.
Adapters implement application ports and must not depend on each other.

## Consequences

- Shared FSC logic stays outside the core without duplication.
- The FSC parent couples the SOAP and WebDAV technologies through shared logic; adapters are organized by external system rather than by technology.
- Care is needed to keep the shared package focused and prevent cross-dependencies.
