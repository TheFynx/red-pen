# Getting started

Connect a repository to Reeve, open a PR, and apply your first change.

For a local trial without cloud resources, start with the [local demos](../examples/README.md#local-demos). If you have write access to `reeve-test`, take the [guided PR tour](../examples/README.md#guided-pr-tour) first.

## Prerequisites

- A GitHub repository with Actions enabled and a working Pulumi, Terraform, or OpenTofu project.
- The state backend and workload credentials that project already uses.
- A persistent bucket for Reeve locks, plans, run history, and audit entries.
- A reviewer other than the PR author, and an approver policy that fits your repository.

The Reeve bucket and the state backend serve different purposes. Keep your existing state backend. Reeve artifacts do not replace Terraform or Pulumi state.

## 1. Install the CLI

Download a binary from [Releases](https://github.com/reeveops/reeve/releases) and verify it against the signed `checksums.txt`.

Or build from source:

```bash
git clone https://github.com/reeveops/reeve
cd reeve
git checkout d31c814640689c2f2e1b0d02d2bc11a80a94faab
mise trust
mise run build
export PATH="$PWD/bin:$PATH"
```

Requires [mise](https://mise.jdx.dev/) and the Go toolchain in this repository. See [versions and binaries](github-actions.md#versions-and-binaries) to keep CLI and workflow versions aligned. An older stable CLI can lack the workflow scaffolding in the next step.

## 2. Scaffold configuration

From your infrastructure repository:

```bash
reeve init --workflow-ref d31c814640689c2f2e1b0d02d2bc11a80a94faab
```

The wizard asks for your engine and approval policy. Inspect the generated `.reeve/` directory and workflow before committing.

One `.reeve/` directory configures one engine. For several engines, use [separate roots](github-actions.md#multiple-roots).

Reeve keeps your existing configuration unless you pass `--force`, which creates backups. It never overwrites an existing workflow.

To skip the wizard, add `--non-interactive`. It turns on the approval and check defaults and leaves optional integrations unconfigured. It also detects HCL as Terraform. For OpenTofu, set `engine.type` to `tofu` and select `opentofu_version` in the caller.

## 3. Connect your bucket

Replace the scaffold filesystem bucket in `.reeve/shared.yaml`:

```yaml
bucket:
  type: gcs
  name: YOUR_REEVE_BUCKET
```

A filesystem bucket works only for a local trial or a test inside one job. Separate Actions runs need shared persistent storage.

See [bucket provisioning](self-hosting.md#bucket-provisioning) for S3, GCS, Azure Blob, or R2. See [authentication](auth.md#which-credentials-go-where) for credential wiring.

Bucket credentials and engine credentials are separate:

- For a GCS bucket, set `gcp_workload_identity_provider` and `gcp_service_account` in the shared workflow.
- For an AWS, Azure, or R2 bucket, follow [bucket authentication](github-actions.md#bucket-authentication). An AWS provider in `auth.yaml` alone does not authenticate the S3 client of the controller.
- For the engine, use the workload bindings in `.reeve/auth.yaml` and, for Pulumi, `engine.state.auth_provider`.

## 4. Validate

```bash
reeve lint
reeve stacks
reeve rules explain api/prod
```

Replace `api/prod` with a reference from `reeve stacks`. The first part is the project (an infrastructure directory). The second is the stack (a Pulumi stack, or a Terraform or OpenTofu workspace). The pattern `*/prod` matches the production stacks of all projects.

Check that your production patterns match the intended stacks. Check that the approver list names real users or teams.

Compare the generated `.github/workflows/reeve.yml` with the [canonical caller](github-actions.md#gitops-caller). Select one engine version. Add your bucket authentication inputs and permissions.

If you use the standard `reeve / Reeve` required check, keep the job ID `reeve`. If you add federation after scaffolding, add `id-token: write` yourself, because `init` does not overwrite an existing workflow.

Optional: preview the PR comment locally. This skips GitHub, but it uses real engine and backend access. It can contact cloud services and write artifacts.

```bash
reeve plan-run --sha "$(git rev-parse HEAD)" --run-number 1
```

If your CI providers require GitHub OIDC, use [local auth bindings](auth.md#local-development).

## 5. Open a PR

Commit the configuration and workflow through your normal review process. The workflow must be on the default branch, or GitHub does not deliver the `issue_comment` events.

Then open a new PR that changes one infrastructure value. A PR that changes only documentation can correctly select no stacks.

Expect a successful Actions preview and a Reeve comment listing affected stacks and changes:

![A Reeve preview for two stacks](images/preview.jpg)

[About this screenshot](images/README.md).

No comment? See [troubleshooting](operations.md#troubleshooting).

## 6. Apply

If the PR is a draft, mark it ready for review. Have a different, authorized reviewer approve the current commit, then comment:

```text
/reeve apply
```

Read the stack results in the Reeve comment to confirm the apply succeeded. Do not rely on a green Actions job. A blocked apply can exit successfully without changing infrastructure.

On a public repository, configure an approver list or CODEOWNERS. Do not rely on an approval count alone.

Reeve uses the saved plan by default. If the plan artifact is missing or unreadable, Reeve can create a fresh plan at apply time. Before you rely on an exact plan, read [saved plans and freshness](pull-requests.md#saved-plans-and-freshness).

## Next steps

- [PR workflow](pull-requests.md): commands, approvals, merge-triggered apply, and plan behavior.
- [Maintenance](operations.md#scheduled-maintenance): lock reaping and artifact retention.
- [Notifications](notifications.md), [drift](drift.md), and [policies](policy-hooks.md): optional capabilities.
- [Examples](../examples/README.md): configurations and the E2E test harness.

## Common issues

| Problem | Cause | Fix |
|---------|-------|-----|
| No PR comment | Workflow not on the default branch | Merge the workflow first, then open the infrastructure PR |
| Blocked apply | Approval or preview gate not met | Read the block reason in the Reeve comment |
| Fresh plan at apply time | Plan artifact missing or unreadable | See [saved plans](pull-requests.md#saved-plans-and-freshness) |
| Multiple engines in one repo | One `.reeve/` per engine | Use [separate roots](github-actions.md#multiple-roots) |
| OpenTofu detected as Terraform | `--non-interactive` defaults to HCL | Set `engine.type` to `tofu` in config |
