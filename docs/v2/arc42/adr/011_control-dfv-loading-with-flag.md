# 011 - Control DfV loading with a flag

Status: Accepted
Date: 2026-12-14

## Context

The API needs to support reading DfV (German: Definition für Verfahren) attributes, which may vary between resource
instances. For returning the correct type of each attribute the type needs to be known, which needs to be loaded in the gateway.
This loading logic can only be applied for DfV attributes so the list input of attributes to load from [ADR004](./004_DfV-prefetch-vs-explicit-attributes.md) is not suitable.

Loading DfV data has a performance cost, so there must still be a simple way to disable it when DfV attributes are not needed.

The alternatives are:

- Keep the behavior from ADR 004: prefetch DfV by default, with an attribute list to disable prefetching and select explicit attributes.
- Use a `load-dfv` flag to enable or disable DfV loading.
- Always load DfV, with no option to disable it.

## Decision

Use a `load-dfv` flag to control DfV loading for reads. The flag replaces the previous DfV attribute-list input. 
When enabled, DfV value types are loaded. 
When disabled, DfV data is not loaded for the read, reducing performance overhead.
The default value should be `false` because of performance optimization.

## Consequences

- There is a simple way to define if DfV attributes should be loaded or not.
- By default, no DfV attributes are loaded, which improves performance.
- There is no way anymore to load additional custom attributes.
