<#
.SYNOPSIS
    Creates a Spec Kit-based Dark Software Factory monorepo.

.DESCRIPTION
    Generates the directory structure for an AI-powered
    application using:
      - GitHub Spec Kit conventions
      - GitHub Copilot
      - Monorepo architecture
      - Python backend
      - Web frontend
      - AI services
      - Docker
      - GitHub Actions

    Does not require administrator privileges.

.EXAMPLE
    .\New-DarkFactoryProject.ps1

.EXAMPLE
    .\New-DarkFactoryProject.ps1 -ProjectName "my-ai-project"

.EXAMPLE
    .\New-DarkFactoryProject.ps1 `
        -ProjectName "ai-commitment-tracker" `
        -BasePath "C:\Projects"
#>

param(
    [string]$ProjectName = "ai-commitment-tracker",

    [string]$BasePath = (Get-Location).Path
)

$ErrorActionPreference = "Stop"

# ---------------------------------------
# 1. Validate parameters
# ---------------------------------------

if ($ProjectName -notmatch '^[a-zA-Z0-9][a-zA-Z0-9_-]*$') {
    throw "ProjectName must contain only letters, numbers, hyphens or underscores."
}

$ProjectRoot = Join-Path $BasePath $ProjectName

Write-Host ""
Write-Host "========================================"
Write-Host " Dark Software Factory Project Generator"
Write-Host "========================================"
Write-Host ""
Write-Host "Project: $ProjectName"
Write-Host "Location: $ProjectRoot"
Write-Host ""

# ---------------------------------------
# 2. Define directory structure
# ---------------------------------------

$Directories = @(

    # GitHub and Copilot
    ".github"
    ".github/instructions"
    ".github/prompts"
    ".github/workflows"

    # Spec Kit
    ".specify"
    ".specify/memory"
    ".specify/scripts"
    ".specify/templates"

    # Feature specifications
    "specs"
    "specs/001-commitment-detection"
    "specs/001-commitment-detection/contracts"
    "specs/001-commitment-detection/checklists"

    # Documentation
    "docs"
    "docs/architecture"
    "docs/architecture/decisions"
    "docs/architecture/diagrams"
    "docs/requirements"
    "docs/development"
    "docs/operations"

    # Applications
    "apps"
    "apps/web"
    "apps/web/src"
    "apps/web/src/components"
    "apps/web/src/pages"
    "apps/web/src/features"
    "apps/web/src/hooks"
    "apps/web/src/services"
    "apps/web/public"
    "apps/web/tests"

    "apps/api"
    "apps/api/src"
    "apps/api/src/api"
    "apps/api/src/domain"
    "apps/api/src/services"
    "apps/api/src/repositories"
    "apps/api/src/integrations"
    "apps/api/tests"

    # AI services
    "services"
    "services/commitment-extraction"
    "services/commitment-extraction/src"
    "services/commitment-extraction/prompts"
    "services/commitment-extraction/schemas"
    "services/commitment-extraction/evaluations"
    "services/commitment-extraction/tests"

    "services/commitment-monitoring"
    "services/commitment-monitoring/src"
    "services/commitment-monitoring/tests"

    "services/notification-worker"
    "services/notification-worker/src"
    "services/notification-worker/tests"

    # Shared packages
    "packages"
    "packages/shared-types"
    "packages/shared-config"
    "packages/api-contracts"

    # Enterprise integrations
    "integrations"
    "integrations/microsoft-graph"
    "integrations/outlook"
    "integrations/teams"
    "integrations/planner"

    # Infrastructure
    "infra"
    "infra/docker"
    "infra/terraform"
    "infra/terraform/modules"
    "infra/terraform/environments"
    "infra/terraform/environments/dev"
    "infra/terraform/environments/test"
    "infra/terraform/environments/prod"
    "infra/scripts"

    # Testing
    "tests"
    "tests/integration"
    "tests/e2e"
    "tests/security"
    "tests/performance"
    "tests/fixtures"

    # AI evaluations
    "evaluations"
    "evaluations/datasets"
    "evaluations/benchmarks"
    "evaluations/reports"

    # Dark Factory
    "factory"
    "factory/agents"
    "factory/workflows"
    "factory/policies"
    "factory/templates"

    # Automation scripts
    "scripts"
)

# ---------------------------------------
# 3. Create directories
# ---------------------------------------

foreach ($Directory in $Directories) {

    $FullPath = Join-Path $ProjectRoot $Directory

    if (-not (Test-Path -LiteralPath $FullPath)) {

        New-Item `
            -ItemType Directory `
            -Path $FullPath `
            -Force | Out-Null

        Write-Host "[CREATED] $Directory" -ForegroundColor Green
    }
    else {
        Write-Host "[EXISTS]  $Directory" -ForegroundColor DarkGray
    }
}

# ---------------------------------------
# 4. Define initial files
# ---------------------------------------

$Files = @(

    # Root
    "README.md"
    "AGENTS.md"
    "CONTRIBUTING.md"
    ".gitignore"
    ".editorconfig"
    ".env.example"
    "Makefile"
    "docker-compose.yml"

    # GitHub Copilot
    ".github/copilot-instructions.md"
    ".github/instructions/backend.instructions.md"
    ".github/instructions/frontend.instructions.md"
    ".github/instructions/testing.instructions.md"

    ".github/prompts/implement-feature.prompt.md"
    ".github/prompts/review-code.prompt.md"
    ".github/prompts/generate-tests.prompt.md"

    # CI/CD
    ".github/workflows/ci.yml"
    ".github/workflows/security.yml"
    ".github/workflows/deploy.yml"

    # Spec Kit constitution
    ".specify/memory/constitution.md"

    # Initial feature specification
    "specs/001-commitment-detection/spec.md"
    "specs/001-commitment-detection/plan.md"
    "specs/001-commitment-detection/research.md"
    "specs/001-commitment-detection/data-model.md"
    "specs/001-commitment-detection/quickstart.md"
    "specs/001-commitment-detection/tasks.md"

    "specs/001-commitment-detection/contracts/extraction-response.schema.json"
    "specs/001-commitment-detection/checklists/requirements.md"

    # Documentation
    "docs/architecture/overview.md"
    "docs/architecture/integrations.md"
    "docs/requirements/product-requirements.md"
    "docs/requirements/roadmap.md"
    "docs/development/setup.md"
    "docs/development/coding-standards.md"
    "docs/operations/deployment.md"
    "docs/operations/monitoring.md"
    "docs/operations/runbook.md"

    # Frontend
    "apps/web/package.json"
    "apps/web/Dockerfile"

    # Backend
    "apps/api/pyproject.toml"
    "apps/api/src/main.py"
    "apps/api/Dockerfile"

    # Factory
    "factory/README.md"

    "factory/agents/architect.md"
    "factory/agents/developer.md"
    "factory/agents/tester.md"
    "factory/agents/reviewer.md"
    "factory/agents/security.md"

    "factory/workflows/feature-development.md"
    "factory/workflows/bug-fixing.md"
    "factory/workflows/release.md"

    "factory/policies/autonomy.md"
    "factory/policies/quality-gates.md"
    "factory/policies/escalation.md"

    "factory/templates/task.md"
    "factory/templates/handoff.md"

    # PowerShell automation
    "scripts/bootstrap.ps1"
    "scripts/test.ps1"
    "scripts/lint.ps1"
    "scripts/build.ps1"
)

# ---------------------------------------
# 5. Create files without overwriting
# ---------------------------------------

foreach ($File in $Files) {

    $FullPath = Join-Path $ProjectRoot $File

    if (-not (Test-Path -LiteralPath $FullPath)) {

        New-Item `
            -ItemType File `
            -Path $FullPath | Out-Null

        Write-Host "[CREATED] $File" -ForegroundColor Cyan
    }
    else {
        Write-Host "[EXISTS]  $File" -ForegroundColor DarkGray
    }
}

# ---------------------------------------
# 6. Initialize essential content
# ---------------------------------------

$ReadmePath = Join-Path $ProjectRoot "README.md"

if ((Get-Item $ReadmePath).Length -eq 0) {

    @"
# $ProjectName

AI-powered Commitment Tracking System.

## Architecture

- Specification-Driven Development
- GitHub Copilot
- Python Backend
- Web Frontend
- AI Commitment Extraction
- Microsoft Graph Integrations
- Docker Deployment

## Project Structure

- specs/: Feature specifications
- apps/: Applications
- services/: AI and background services
- integrations/: External systems
- factory/: AI development orchestration
- tests/: Automated testing
- evaluations/: AI quality evaluation
- infra/: Infrastructure as Code

## Development Workflow

1. Specify
2. Plan
3. Implement
4. Test
5. Evaluate
6. Review
7. Deploy
"@ | Set-Content -Path $ReadmePath -Encoding UTF8
}

# ---------------------------------------
# 7. Initialize Copilot instructions
# ---------------------------------------

$CopilotPath = Join-Path `
    $ProjectRoot ".github/copilot-instructions.md"

if ((Get-Item $CopilotPath).Length -eq 0) {

    @"
# GitHub Copilot Instructions

This repository follows Specification-Driven Development.

## Development Rules

1. Read the applicable feature specification before implementation.
2. Follow the project constitution.
3. Implement only approved requirements.
4. Create automated tests for new functionality.
5. Maintain traceability between requirements and code.
6. Do not introduce undocumented architectural changes.
7. Validate security requirements.
8. Never expose credentials or sensitive information.
9. Run quality checks before proposing completion.
10. Document assumptions and unresolved decisions.
"@ | Set-Content -Path $CopilotPath -Encoding UTF8
}

# ---------------------------------------
# 8. Initialize agent instructions
# ---------------------------------------

$AgentsPath = Join-Path $ProjectRoot "AGENTS.md"

if ((Get-Item $AgentsPath).Length -eq 0) {

    @"
# AI Agent Instructions

## Project

$ProjectName

## Operating Principles

- Specifications are the source of truth for feature behavior.
- Follow .specify/memory/constitution.md.
- Review specs/<feature>/spec.md before coding.
- Follow specs/<feature>/tasks.md for implementation.
- Run tests before declaring a task complete.
- Never commit secrets.
- Do not bypass security or quality gates.
- Request human approval for consequential actions.

## Development Sequence

1. Read specification.
2. Review implementation plan.
3. Select approved task.
4. Implement minimal change.
5. Run relevant tests.
6. Review code.
7. Report results and unresolved issues.
"@ | Set-Content -Path $AgentsPath -Encoding UTF8
}

# ---------------------------------------
# 9. Initialize constitution
# ---------------------------------------

$ConstitutionPath = Join-Path `
    $ProjectRoot ".specify/memory/constitution.md"

if ((Get-Item $ConstitutionPath).Length -eq 0) {

    @"
# Project Constitution

## Principle I: Specification First

All features must have approved specifications.

## Principle II: Testability

Every functional requirement must be verifiable.

## Principle III: Security by Design

All integrations must enforce least privilege.

## Principle IV: Traceability

Implementation must be traceable to requirements.

## Principle V: Human Oversight

AI-generated commitments and consequential status changes
require appropriate human validation.

## Principle VI: Reproducibility

Builds, tests, and deployments must be repeatable.

## Governance

Changes to these principles require documented review
and approval.
"@ | Set-Content -Path $ConstitutionPath -Encoding UTF8
}

# ---------------------------------------
# 10. Initialize .gitignore
# ---------------------------------------

$GitignorePath = Join-Path $ProjectRoot ".gitignore"

if ((Get-Item $GitignorePath).Length -eq 0) {

    @"
.env
.env.*
!.env.example

__pycache__/
*.pyc
.pytest_cache/
.venv/

node_modules/
dist/
build/
coverage/

.terraform/
*.tfstate
*.tfstate.*

.vscode/
.idea/

*.log
"@ | Set-Content -Path $GitignorePath -Encoding UTF8
}

# ---------------------------------------
# 11. Final summary
# ---------------------------------------

Write-Host ""
Write-Host "========================================"
Write-Host " Project structure created successfully"
Write-Host "========================================"
Write-Host ""

Write-Host "Project location:" -ForegroundColor Yellow
Write-Host $ProjectRoot

Write-Host ""
Write-Host "Directories defined: $($Directories.Count)"
Write-Host "Files defined:       $($Files.Count)"

Write-Host ""
Write-Host "Next steps:"
Write-Host "1. Open project in VS Code"
Write-Host "2. Initialize Git"
Write-Host "3. Install and initialize GitHub Spec Kit"
Write-Host "4. Review project constitution"
Write-Host "5. Create the first feature specification"
Write-Host ""

Write-Host "Done." -ForegroundColor Green