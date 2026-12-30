"""Explicit path and readiness policy for the public verification archive."""

from __future__ import annotations

from pathlib import Path, PurePosixPath


ROOT_FILES = {
    ".gitattributes", ".gitignore", ".zenodo.json", "CITATION.cff",
    "CONTRIBUTING.md", "LICENSE", "LICENSE-CC-BY-4.0.md",
    "MANUSCRIPT_INTERFACE.md", "codemeta.json",
    "PUBLIC_SCOPE.md", "README.md", "comparator.json",
    "lake-manifest.json", "lakefile.toml", "lean-toolchain",
    "verify_all.sh",
}

SCRIPT_FILES = {
    "check_axiom_report.py", "check_comparator_report.py",
    "check_environment.sh", "check_framework_consistency.py",
    "check_frozen_interface.py", "check_module_coverage.py",
    "check_placeholders.sh", "check_project_report.py",
    "check_public_tree.py", "check_release_scope.py",
    "check_tool_versions.py", "common.sh", "finalize_v200_records.py",
    "freeze_prd_v2_interface.py", "make_release_manifest.py",
    "prepare_v120_freeze.sh", "record_tool_versions.sh",
    "build_claim_certificate_index.py",
    "check_catalogue_charge_inputs.py",
    "check_paper_aggregate_claim_map.py",
    "release_scope_policy.py", "setup_nanoda.sh", "strict_verify.sh",
    "sync_paper_lean_map.py", "verify_lean.sh", "verify_nanoda.sh",
    "verify_public.sh",
}

SUPPLEMENT_FILES = {
    "calculations-lock.json", "interval-certificates-lock.json",
    "interval-requirements-lock.txt", "lean-lock.md", "package-lock.json",
    "RELEASE_IDENTITY.md", "reproduce.ps1", "reproduce.py", "reproduce.sh",
    "requirements-lock.txt", "run_interval_certificates.ps1",
    "run_interval_certificates.py", "run_interval_certificates.sh",
    "run_retained.ps1", "run_retained.sh", "texlive-lock.txt",
}

VERIFICATION_FILES = {
    "README.md", "axiom-policy.json", "challenge-paper-map.tsv",
    "framework-requirements.json", "paper-lean-map.json",
    "paper-lean-map.tsv", "prd-v2-interface.json", "supply-chain.json",
    "claim-certificate-index.json", "claim-certificate-index.tsv",
    "paper-aggregate-claim-map.tsv", "v2-finite-core-axioms.lean",
    "RELATIONAL_RECONSTRUCTION_MAP.md", "V2_BREATHING_MODE_STABILIZER.md",
    "V2_CLAIM_LEAN_CROSSWALK.md", "V2_EXPANSION_AXIOM_REPORT.md",
    "V2_EXPANSION_LOCAL_CHECKS.json", "V2_FINAL_LOCAL_CHECKS.json",
    "V2_FINITE_CORE_AXIOM_AUDIT.md", "V2_HEXAGONAL_MODE_PAIRING.md",
    "V2_SCALAR_SPIN2_INTERTWINER.md", "V2_SEMANTIC_MAPPING_REVIEW.md",
    "V2_TRIALITY_INTERTWINER.md",
}

REPORT_FILES = {
    "STATEMENT_DECLARATION_TABLE.md", "AGGREGATE_CLAIM_SCOPE.md",
    "AXIOMS_AND_REMARKS.md", "FORMAL_SCOPE_DIFFERENCES.md",
    "HEADLINE_CLAIM_SCOPE.md", "SEMANTIC_SCOPE_NOTES.md",
}

COMMUNITY_FILES = {
    ".devcontainer/devcontainer.json",
    ".github/ISSUE_TEMPLATE/config.yml",
    ".github/ISSUE_TEMPLATE/error-or-gap.yml",
    ".github/ISSUE_TEMPLATE/reproduction-report.yml",
    ".github/pull_request_template.md",
}

REQUIRED_FILES = {
    "PUBLIC_SCOPE.md", "README.md", "lean-toolchain", "lakefile.toml",
    "lake-manifest.json", "report/STATEMENT_DECLARATION_TABLE.md",
    "verification/paper-lean-map.tsv", "verification/prd-v2-interface.json",
    "supplement/reproducibility/calculations-lock.json",
    "scripts/check_public_tree.py", "scripts/check_release_scope.py",
}

# These describe an internal review rather than a distributed proof or
# calculation.  The corresponding mathematical scope belongs in the paper.
BLOCKED_PUBLIC_PATHS = {
    "supplement/reproducibility/diagnostics/finite_completion_provenance.md",
    "supplement/reproducibility/diagnostics/final_completion_audit_provenance.md",
    "supplement/reproducibility/diagnostics/source_selection_boundary.md",
    "supplement/reproducibility/diagnostics/lean_build_path.md",
    "supplement/reproducibility/diagnostics/continuation_interface_tests.md",
    "supplement/reproducibility/diagnostics/finite_results_consistency.md",
    "supplement/reproducibility/diagnostics/matter_extension_consistency.md",
    "supplement/reproducibility/diagnostics/discrete_rellich_provenance.md",
    "supplement/reproducibility/diagnostics/finite_ward_tail_provenance.md",
    "supplement/reproducibility/diagnostics/matched_villain_crosscheck_provenance.md",
    "supplement/reproducibility/diagnostics/periodic_d4_hodge_provenance.md",
    "supplement/reproducibility/diagnostics/matched_villain_crosscheck_record_1023.log",
}


def allowed(relative: PurePosixPath) -> bool:
    parts = relative.parts
    if not parts or any(part in {"", ".", ".."} for part in parts):
        return False
    name = relative.as_posix()
    if name in BLOCKED_PUBLIC_PATHS:
        return False
    if name in COMMUNITY_FILES:
        return True
    if len(parts) == 1:
        return name in ROOT_FILES
    if parts[0] == "lean":
        return relative.suffix == ".lean"
    if parts[0] == "certificates":
        return len(parts) >= 3
    if parts[0] == "numerics":
        return len(parts) >= 3 and parts[1] in {
            "scripts_and_inputs", "outputs_and_logs",
        }
    if parts[0] == "supplement" and parts[1] == "reproducibility":
        if len(parts) == 3:
            return parts[2] in SUPPLEMENT_FILES
        return len(parts) >= 4 and parts[2] in {
            "diagnostics", "finite_source_retention", "interval_inputs",
            "model_diagnostics",
        }
    if parts[0] == "scripts" and len(parts) == 2:
        return parts[1] in SCRIPT_FILES
    if parts[0] == "report" and len(parts) == 2:
        return parts[1] in REPORT_FILES
    if parts[0] == "verification":
        return (len(parts) == 2 and parts[1] in VERIFICATION_FILES) or (
            len(parts) >= 3 and parts[1] == "generated"
            and relative.suffix == ".lean"
        )
    if parts[0] == "verification-records":
        return len(parts) >= 3 and parts[1] == "v2.0.0"
    if parts[0] == "tools" and len(parts) == 2:
        return parts[1] in {
            "nanoda-lock.json", "nanoda_verify.sh", "nanoda_verify.sh.example",
        }
    if parts[0] == ".github" and len(parts) == 3:
        return parts[1:] == ("workflows", "strict-verification.yml")
    return False


def issues(root: Path, candidates: list[Path]) -> list[str]:
    relative_names = {path.relative_to(root).as_posix() for path in candidates}
    found = [
        f"out-of-scope file: {name}"
        for name in sorted(relative_names)
        if not allowed(PurePosixPath(name))
    ]
    found.extend(
        f"missing required release file: {name}"
        for name in sorted(REQUIRED_FILES - relative_names)
    )
    for name, marker in (
        ("README.md", "v2.0.0 development branch"),
        ("MANUSCRIPT_INTERFACE.md", "PENDING_PRD_V2_SOURCE_FREEZE"),
    ):
        if name in relative_names and marker.lower() in (
            root / name
        ).read_text(encoding="utf-8").lower():
            found.append(f"unfrozen release description: {name}")
    return found
