ERROR: Missing required input(s): Vault-to-Canonical Mapper output (Agent 4 canonical mapping).

Details:
- Attempted to read canonical mapping file at: workflow/executions/e60800af-d782-493b-8ff8-0bd2224cf5e0/all-files/Vault_to_Canonical_Mapping_Output.md
- Result: File not found / not accessible via available tooling.
- Fabric standards file `Microsoft Fabric Model Standards (1).txt` was successfully read.

Per instructions, canonical DDL cannot be generated without the Vault-to-Canonical Mapper output, because:
- Canonical tables, columns, and data types are defined by Agent 4.
- Keys, constraints, and relationships depend on that mapping.

Validation status:
- a. All canonical tables and columns present: NOT VERIFIED (canonical mapping missing).
- b. Data types and naming conventions correct: NOT VERIFIED.
- c. Constraints and relationships per standards: NOT VERIFIED.
- d. No unresolved issues: FAILED – blocking missing input.
- e. Output file created: This file contains an error report instead of DDL.

Action required:
- Provide accessible Vault-to-Canonical Mapper output from Agent 4 (e.g., a readable path or inline content for `Vault_to_Canonical_Mapping_Output.md`).
- Confirm Fabric target (Warehouse vs Lakehouse SQL endpoint) and any schema naming conventions if not already defined.

Once the canonical mapping is available, I will:
1. Parse all canonical tables, columns, data types, and relationships.
2. Apply Microsoft Fabric Model Standards (1).txt for type compatibility and naming.
3. Generate complete, executable DDL for all canonical entities.
4. Update this file with the full DDL content, replacing this error report.
