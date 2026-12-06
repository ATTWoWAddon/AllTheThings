# GitHub SSH Login Guide

This guide helps you connect to GitHub with an SSH key so you can clone, pull, and push repositories. A registered public key identifies your account; your client uses the protected private key to prove possession. Authentication is separate from repository permissions and commit signing.

**Post-quantum cryptography (PQC) advisory · 7 December 2026.** Inventory standalone Ed25519 and ECDSA P-256 keys used for SSH authentication. Plan to replace high-impact keys first. Avoid new long-lived dependencies on either scheme where a supported alternative exists. The [5 December research statement](https://openai.com/index/joint-statement-recent-advances-cryptography/) disclosed mathematical weaknesses in some deployed cryptography without identifying the affected algorithms or giving revised security estimates. See the [PQC appendix](#appendix--post-quantum-cryptography-pqc) before choosing a new key or retiring an existing one.

**Step-by-step draft · macOS and Windows 11 · Setup and SSH policy sources rechecked November 11, 2026**

**Recommendation — Use separate SSH key pairs (linked public and private keys) for login and commit signing.** Separate keys let you revoke and rotate each independently and manage their intended uses separately. This is a recommendation, not a GitHub requirement. For commit signing, see the companion [**GitHub Commit Signing Guide**](github-commit-signing.md).

These are setup instructions, not a record of changes to your keys or account settings. Examples follow official documentation; the workflow and 1Password import were not tested for this guide. Replace uppercase placeholders with your values. See the [SSH login terminology appendix](#appendix--ssh-login-terminology) for definitions.

Using **Sourcetree**? Configure your chosen key route below, then follow the [Sourcetree SSH guide](github-ssh-sourcetree.md) for client selection, account settings, remote URLs, and GUI verification.

## Choose one key source

Choose once. Read the key-choice guidance and check the tools below, then open only your selected route, complete it in order, and continue to the shared completion steps. Native ssh-agent (a background program that handles key-use requests), macOS Keychain (the system's protected credential store), global defaults, and GitHub's command-line interface (CLI) are optional conveniences.

```mermaid
flowchart TD
  Start[Review key choice and check tools] --> Source{Choose one key source}
  Source -->|New local key| New[Route A: prepare, register, configure]
  Source -->|Existing local key| Existing[Route B: confirm, register, configure]
  Source -->|1Password| Manager[Route C: select, register, configure integration]
  New --> Verify[Shared Step 1: verify host and account]
  Existing --> Verify
  Manager --> Verify
  Verify --> Read[Step 2: confirm URL and test read access]
  Read --> Publish[Step 3: push only when you intend to publish]
```

| Your key source | Follow this route |
| --- | --- |
| You need a new local key pair. | [Route A — New local key](#route-a--new-local-key) |
| You already have a suitable local private key and matching public key. | [Route B — Existing local key](#route-b--existing-local-key) |
| You want an SSH Key item held in 1Password. | [Route C — 1Password](#route-c--1password) |

Local-file routes use the private file directly and require no agent. Route C requires 1Password's supported agent/client integration and keeps the private key in 1Password.

### Key choice for this workflow

**For new GitHub keys held in 1Password, this guide recommends a dedicated RSA-4096 key for authentication.** If you also sign commits with 1Password, generate a second RSA-4096 key for signing. Separate keys let you rotate or revoke either role independently. RSA-4096 is the largest RSA option that 1Password currently documents. It is a classical choice while hybrid signature support is pending. [Route C](#route-c--1password) shows how to select it, and the [size comparison](#ssh-public-key-and-signature-sizes) shows the cost in bytes.

The local-file examples use Ed25519 for compatibility. If you are avoiding standalone Ed25519 and ECDSA P-256 while planning migration, the [SSH key reference](#appendix--ssh-key-types-and-sizes) includes an RSA 4096 example and ECDSA P-384 parameters for compatible tools. Both are interim classical options for authentication.

ECDSA is available for local-file use with compatible tools; 1Password does not support it. ~~DSA~~ (`ssh-dss`) is unsupported by GitHub; do not generate it for SSH use. See the [key reference](#appendix--ssh-key-types-and-sizes) for sizes, strength comparisons, and the RSA generation command.

An `ssh-rsa` public-key prefix identifies RSA, not SHA-1. Use `rsa-sha2-256` or `rsa-sha2-512` for authentication ([RSA distinction](https://github.blog/changelog/2026-09-22-security-improvements-for-ssh/)). Policy history and future dates are in the [SSH policy appendix](#appendix--github-ssh-key-policy-and-migration-dates).

### Install or confirm the SSH client

GitHub access needs an SSH **client**, not an SSH server. Installing a client does not create keys or register them with GitHub. Follow the instructions for your operating system, then continue to your chosen key route.

#### macOS

macOS includes Apple's OpenSSH tools. Open **Terminal** and check both the selected client and the built-in client:

```sh
command -v ssh
ssh -V
/usr/bin/ssh -V
command -v ssh-keygen
```

If these commands succeed, no separate SSH installation is needed. Keep the built-in tools updated through macOS Software Update. Do not enable **Remote Login** or start `sshd`; those enable incoming server access, which this guide does not need.

**Optional newer client:** if you already use [Homebrew](https://brew.sh/) and need a newer OpenSSH release, install its separate package:

```sh
brew install openssh
"$(brew --prefix openssh)/bin/ssh" -V
```

This does not replace `/usr/bin/ssh`. Check `command -v ssh` again rather than assuming your terminal, Git, and GUI all selected the new package. Apple's Keychain options belong to Apple's tools; see [client selection](#appendix--client-compatibility-and-organization-access) and [optional Keychain setup](#optional-a--macos-ssh-agent-and-keychain).

Sources: [Apple Terminal SSH connections](https://support.apple.com/guide/terminal/connect-to-servers-trml1018/mac), [macOS updates](https://support.apple.com/en-us/108382), [Homebrew OpenSSH package](https://formulae.brew.sh/formula/openssh), [Homebrew command options](https://docs.brew.sh/Manpage).

#### Windows 11

Open **PowerShell** and check for an existing client:

```powershell
Get-Command ssh.exe, ssh-keygen.exe -All
ssh -V
```

If the tools are available, inspect their paths before installing another copy. Git for Windows can supply a different SSH client from Windows itself.

To add the Windows client through Settings, search the Start menu for **Optional features**, choose **View features**, search for **OpenSSH Client**, select it, and follow the prompts to add it. Depending on the Windows 11 version, Optional features appears under **System** or **Apps** in Settings.

Alternatively, open **Windows PowerShell as administrator** and check the capability:

```powershell
Get-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0
```

Only if its state is `NotPresent`, install the client:

```powershell
Add-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0
```

Check the returned `RestartNeeded` value and restart if requested. Run the capability check again to confirm `State : Installed`, then open a new, normal-permission PowerShell window and verify the Windows client directly:

```powershell
& "$env:WINDIR/System32/OpenSSH/ssh.exe" -V
Get-Command ssh.exe, ssh-keygen.exe -All
```

`0.0.1.0` identifies the Windows capability, not the installed OpenSSH version. Use `ssh -V` to identify the selected client; Windows servicing and separately installed packages may provide different versions. If feature installation fails on a managed computer, follow the organization's update policy rather than changing Windows Update or security settings.

Do not install **OpenSSH Server**, start `sshd`, or add an inbound SSH firewall rule for this workflow. An agent is optional for local keys. Git for Windows, WSL, and GUIs may select other clients; see [client selection](#appendix--client-compatibility-and-organization-access) before relying on a successful terminal check.

Sources: [Microsoft OpenSSH installation](https://learn.microsoft.com/en-us/windows-server/administration/openssh/openssh_install_firstuse), [Windows optional features](https://learn.microsoft.com/en-us/windows/client-management/client-tools/add-remove-hide-features), [SSH in Windows Terminal](https://learn.microsoft.com/en-us/windows/terminal/tutorials/ssh).

#### Confirm Git separately

In the terminal you will use for the repository:

```sh
git --version
ssh -V
```

**Expected result:** Git and the intended SSH client are available. Installing OpenSSH does not install Git. If Git is missing, follow its [official installation instructions](https://git-scm.com/install/); SSH commit signing also requires the versions noted in the [signing guide](github-commit-signing.md#step-a1--check-tools-and-commit-identity).

## Route A — New local key

### A1 — Prepare the key pair

Inspect existing filenames before creating a new key. If `~/.ssh` does not exist yet, the listing command may report that; create it with the next command. Do not print private-key contents.

macOS:

```sh
command -v ssh
ls -al "$HOME/.ssh"
mkdir -p "$HOME/.ssh"
```

PowerShell:

```powershell
Get-Command ssh, ssh-keygen
Get-ChildItem -Force "$HOME/.ssh"
New-Item -ItemType Directory -Force "$HOME/.ssh" | Out-Null
```

For the Ed25519 compatibility example, generate the pair and view its public fingerprint in either shell. For RSA 4096, use the [alternative command and filename](#appendix--ssh-key-types-and-sizes).

```sh
ssh-keygen -t ed25519 -C "YOUR_EMAIL_OR_LABEL" -f "$HOME/.ssh/id_ed25519_github"
ssh-keygen -lf "$HOME/.ssh/id_ed25519_github.pub"
```

Choose a strong passphrase and cancel any overwrite prompt. `id_ed25519_github` is private; `.pub` is public. Protect the private file from other users; do not weaken permissions to silence an error. `-C` is only a label; it need not be a verified GitHub email. Commit email is a separate setting.

**Expected result:** a usable protected private file and its matching public file.

Source: [GitHub key generation](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent).

### A2 — Register the public Authentication key

Copy only the public key:

```sh
# macOS: PUBLIC key only
pbcopy < "$HOME/.ssh/id_ed25519_github.pub"
```

```powershell
# PowerShell: PUBLIC key only
Get-Content "$HOME/.ssh/id_ed25519_github.pub" | Set-Clipboard
```

Open [GitHub SSH key settings](https://github.com/settings/keys), choose **New SSH key**, give it a device/purpose title, select **Authentication key**, and paste the whole public-key line. Never upload the private file.

**Expected result:** your public key is an Authentication key on the intended GitHub account.

Source: [adding SSH keys](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account).

### A3 — Configure direct-file use for SSH and Git

Merge this into `~/.ssh/config` on macOS or `$HOME\.ssh\config` in PowerShell. The filename has no `.txt` suffix. Preserve existing configuration and reconcile any existing GitHub/1Password entry instead of appending duplicate settings.

```sshconfig
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519_github
  IdentitiesOnly yes
  IdentityAgent none
```

`IdentityFile` selects the **private file**, not `.pub`, in this direct-file route. `IdentityAgent none` disables agent use for this host; it does not bypass host verification. An encrypted file needs its passphrase, potentially on every connection. The host entry selects this identity without repeating `-i`. Other matching `Host` or `Include` entries can add identities; review the [effective client configuration](#appendix--client-compatibility-and-organization-access).

**Expected result:** the intended local private file is selected. Continue directly to [Shared completion — Step 1](#step-1--verify-the-host-and-test-your-account).

Source: [SSH configuration](https://man.openbsd.org/ssh_config).

## Route B — Existing local key

### B1 — Confirm the existing key pair

Confirm the private path, matching public key and fingerprint, safe permissions, and available passphrase. Do not generate or overwrite a key. In every example in this route, replace `id_ed25519_github` and its `.pub` path with your actual existing paths; the examples do not rename your files.

macOS:

```sh
command -v ssh
ls -al "$HOME/.ssh"
```

PowerShell:

```powershell
Get-Command ssh, ssh-keygen
Get-ChildItem -Force "$HOME/.ssh"
```

View the public fingerprint after replacing the example path:

```sh
ssh-keygen -lf "$HOME/.ssh/id_ed25519_github.pub"
```

Do not print private-key contents or weaken permissions to silence an error.

**Expected result:** the suitable existing key pair is reused unchanged. If it is not already registered as an Authentication key on the intended account, current upload rules require RSA keys to be at least 3072 bits. Previously registered RSA 2048 keys are not automatically invalidated, but new uploads or registration for another role must meet the current minimum. See the [SSH policy appendix](#appendix--github-ssh-key-policy-and-migration-dates).

### B2 — Register the public Authentication key

Copy only the public key, using its actual path:

```sh
# macOS: PUBLIC key only
pbcopy < "$HOME/.ssh/id_ed25519_github.pub"
```

```powershell
# PowerShell: PUBLIC key only
Get-Content "$HOME/.ssh/id_ed25519_github.pub" | Set-Clipboard
```

If this public key is already an **Authentication key** on the intended account, confirm its fingerprint and skip uploading it again. Otherwise, open [GitHub SSH key settings](https://github.com/settings/keys), choose **New SSH key**, give it a device/purpose title, select **Authentication key**, and paste the whole public-key line. Never upload the private file.

**Expected result:** your public key is an Authentication key on the intended GitHub account.

Source: [adding SSH keys](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account).

### B3 — Configure direct-file use for SSH and Git

Merge this into `~/.ssh/config` on macOS or `$HOME\.ssh\config` in PowerShell, substituting the actual private-key path. The filename has no `.txt` suffix. Preserve existing configuration and reconcile any existing GitHub/1Password entry instead of appending duplicate settings.

```sshconfig
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519_github
  IdentitiesOnly yes
  IdentityAgent none
```

`IdentityFile` selects the **private file**, not `.pub`, in this direct-file route. `IdentityAgent none` disables agent use for this host; it does not bypass host verification. An encrypted file needs its passphrase, potentially on every connection. The host entry selects this identity without repeating `-i`. Other matching `Host` or `Include` entries can add identities; review the [effective client configuration](#appendix--client-compatibility-and-organization-access).

**Expected result:** the intended existing private file is selected. Continue directly to [Shared completion — Step 1](#step-1--verify-the-host-and-test-your-account).

Source: [SSH configuration](https://man.openbsd.org/ssh_config).

## Route C — 1Password

### C1 — Select or create the manager-held key

**New authentication key.** In the unlocked [1Password desktop app](https://www.1password.dev/ssh/manage-keys#generate-an-ssh-key), open an agent-enabled vault and select **New Item → SSH Key → Add Private Key → Generate a New Key**. If your version offers **RSA, 4096 bits**, choose it, generate the key, and save the item as `GitHub authentication`. If the size is unclear, the following [1Password CLI command](https://www.1password.dev/cli/ssh-keys#generate-an-ssh-key) selects it explicitly (version 2.20.0 or later).

```sh
op item create --category ssh --title "GitHub authentication" --ssh-generate-key "RSA,4096"
```

Use one generation method per item. Record the authentication item's public fingerprint. For commit signing, create a separate RSA-4096 item named `GitHub signing` using the [signing guide](github-commit-signing.md#path-a-manager--use-1password). Confirm that the two fingerprints differ and keep both private keys in 1Password.

**Existing authentication key.** You can continue using a registered RSA-3072 key with SHA-2 if your policy permits. GitHub's 3072-bit minimum applies to new RSA uploads in either role. For a registered Ed25519 key, prioritize rotation of keys that can write or deploy. Keep a working login while you register and test its replacement. See the [PQC migration guidance](#appendix--post-quantum-cryptography-pqc) and the [supported import formats](#appendix--ssh-key-types-and-sizes) if you already have an SSH key outside 1Password.

### C2 — Register the public Authentication key

Copy only the authentication item's **public key** field. If it is already an **Authentication key** on the intended account, confirm its fingerprint and skip uploading it again. Otherwise, open [GitHub SSH key settings](https://github.com/settings/keys), choose **New SSH key**, give it a device/purpose title, select **Authentication key**, and paste the whole public-key line. If you also created a signing item, register its public key as a **Signing key**.

**Expected result:** the item's public key is an Authentication key on the intended GitHub account.

Source: [adding SSH keys](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account).

### C3 — Configure 1Password's SSH client integration

Enable 1Password's SSH agent and configure your SSH client using the [official supported setup](https://www.1password.dev/ssh/agent). Replace conflicting direct-file/`IdentityAgent none` settings with the intended manager configuration; do not start a competing native agent. Confirm Git uses the same SSH client/integration.

If the agent offers several keys, save the authentication item's **public** key in a local `.pub` file. Set `IdentityFile` to that public file and `IdentitiesOnly yes` for your GitHub host or alias, keeping the [1Password agent configured](https://www.1password.dev/ssh/agent/advanced). In the account test below, add `-v` to `ssh -T` and use your configured host. Confirm that the accepted fingerprint matches the authentication item and approve only the intended client request.

**Expected result:** SSH and Git request the intended manager-held key through 1Password. Continue directly to [Shared completion — Step 1](#step-1--verify-the-host-and-test-your-account).

## Shared completion — All three routes

Your chosen source is now registered and configured. Complete these steps without changing key source.

### Step 1 — Verify the host and test your account

Complete any required organization authorization for the registered key using **Configure SSO** (single sign-on, organization-managed login). See the [organization-access reference](#appendix--client-compatibility-and-organization-access) for identity-provider and access restrictions.

Before accepting a first-use host prompt, compare its fingerprint with [GitHub's official fingerprints](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints). On an unexpected host-key change, stop and investigate. Do not disable host checking or delete `known_hosts` to hide the warning.

```sh
ssh -T git@github.com
```

The username for GitHub.com is `git`; your key determines the GitHub account. **Expected result:** GitHub identifies your expected username and reports successful authentication with no shell access. **Exit code 1 is normal for this successful GitHub test.** It proves account authentication, not access to a particular repository.

Source: [GitHub test result](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection).

### Step 2 — Confirm the repository URL and test read access

Run inside the intended local repository. To create a new copy first, use the [clone reference](#appendix--client-compatibility-and-organization-access).

```sh
git remote -v
git remote get-url --all origin
git remote get-url --push --all origin
```

Hypertext Transfer Protocol Secure (HTTPS, encrypted web transport) looks like `https://github.com/OWNER/REPO.git`; SSH looks like `git@github.com:OWNER/REPO.git`. Adding a key does not switch an HTTPS remote automatically. `origin` and `upstream` are labels, not guaranteed destinations.

Only if you deliberately want to switch this remote:

```sh
git remote set-url origin git@github.com:OWNER/REPO.git
```

Recheck fetch and push URLs: a separately configured `pushurl` may still differ. Then test:

```sh
git ls-remote origin
git fetch origin
```

**Expected result:** `ls-remote` reads the accessible refs, and fetch completes. An empty repository may have no refs. Fetch updates local remote-tracking information; it does not merge into your work branch or change the remote.

Sources: [remote management](https://docs.github.com/en/get-started/git-basics/managing-remote-repositories), [fetch](https://git-scm.com/docs/git-fetch).

### Step 3 — Push only when you intend to publish

You can stop after read-access testing. To publish, review the changes, exact destination, branch rules, and authorization first:

```sh
git push --no-follow-tags -u origin YOUR_BRANCH
```

**Expected result:** the reviewed branch update is accepted, subject to repository permissions and rules. `--no-follow-tags` prevents `push.followTags` from adding annotated tags to this push. A push can trigger continuous integration (CI, automated checks), notifications, or deployments. Reading a public repository does not imply write access; successful SSH authentication does not bypass SSO, required signatures, reviews, or branch protection. Do not test publishing by pushing to a shared main branch.

Sources: [push](https://git-scm.com/docs/git-push), [protected branches](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches).

## Security checklist

- Never commit, paste into chat, or upload a private key to GitHub.
- Keep passphrases out of scripts and command-line arguments.
- Verify host fingerprints; do not disable host checking.
- Redact unnecessary usernames, paths, hosts, and sensitive details before sharing diagnostic logs.
- Give keys clear device/purpose names. Revoke and replace affected keys if a device is lost or a key may be compromised.
- Treat authentication, commit signing, repository authorization, and permission to publish as separate checks.

## Appendix — SSH key types and sizes

**Key sizes and 1Password guidance checked 7 December 2026.**

| Key type | Guidance for authentication |
| --- | --- |
| Ed25519 | Supported classical option used in the setup examples. |
| RSA | Use a dedicated RSA-4096 authentication key when creating a new 1Password item for GitHub. Create a separate RSA-4096 key for commit signing. |
| ECDSA | P-384 is a classical alternative for local keys with compatible tools. 1Password does not support ECDSA SSH keys. |
| ~~DSA~~ (`ssh-dss`) | DSA SSH keys are unsupported by GitHub; do not generate them for SSH use. |

Sources: [GitHub SSH key guidance](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent), [supported RSA/ECDSA keys](https://github.blog/changelog/2026-09-22-security-improvements-for-ssh/).

**Importing a key into 1Password.** Check the [1Password import requirements](https://www.1password.dev/ssh/manage-keys#key-import-errors) before importing an existing Ed25519 or RSA key. RSA imports need a public exponent of at least 65537. ECDSA SSH keys require a different storage option. GitHub applies its own upload rules after import. Import was not tested for this guide.

SHA-2 (Secure Hash Algorithm 2) is a family of hash functions; SHA-1 (Secure Hash Algorithm 1) is an older hash function.

### SSH public key and signature sizes

The same algorithm and parameters give the same public-key size for SSH login and SSH commit signing. At login the client signs an [SSH authentication request](https://www.rfc-editor.org/rfc/rfc4252.html#section-7). For a commit, Git stores an OpenSSH signature envelope (`SSHSIG`) containing both the public key and the SSH signature. The table shows binary sizes before Base64 encoding. It excludes private-key files, SSH packet framing, and Git's text headers.

| SSH key | Historical classical strength (bits) | SSH public key (bytes) | SSH authentication signature (bytes) | Git SSHSIG (bytes) |
| --- | ---: | ---: | ---: | ---: |
| RSA-3072 | 128 | 407 | 404 | 850 |
| RSA-4096 | 152 | 535 | 532 | 1,106 |
| ECDSA P-256 (note 1) | 128 | 104 | ≤101 | ≤244 |
| ECDSA P-384 | 192 | 136 | ≤133 | ≤308 |
| ECDSA P-521 | 256 | 172 | ≤167 | ≤378 |
| Ed25519 (note 2) | 128 | 51 | 83 | 173 |

1. **ECDSA P-256.** Treat 128 bits as a historical estimate when choosing a new key. [Chrome (3 December)](https://blog.google/security/keeping-https-connections-safe-in-chrome/) and [Edge (4 December)](https://blogs.windows.com/msedgedev/2026/12/04/post-quantum-certificate-changes-coming-to-microsoft-edge/) plan to stop trusting HTTPS certificate chains that contain a P-256 certification authority (CA) key by 15 March 2027. Both also advise sites to migrate their own P-256 server keys. The vendors give no revised bit strength. Their deadline applies to CA keys in web certificate chains. For a new long-lived local SSH key that must use ECDSA, prefer P-384 where supported.
2. **Standalone Ed25519.** [Filippo Valsorda’s assessment](https://words.filippo.io/nsa-advisory/) of the NSA advisory is that P-256 and Ed25519 are likely weaker than their historical estimates suggest. [Mozilla (3 December)](https://blog.mozilla.org/en/mozilla/post-quantum-transition/) plans to prefer P-384 over X25519 and P-256 when hybrid TLS key exchange is unavailable. Mozilla also flags Curve25519 use in Firefox components. Its TLS decision concerns key exchange and gives no revised strength for Ed25519 signatures. The [5 December research statement](https://openai.com/index/joint-statement-recent-advances-cryptography/) names neither signature scheme and gives no new bit estimate for either. For new GitHub keys in 1Password, use separate RSA-4096 authentication and signing keys as a classical interim choice.

The RSA rows cover the sizes offered by 1Password that meet [GitHub's minimum for new SSH authentication and signing keys](https://github.blog/changelog/2026-09-22-security-improvements-for-ssh/). The local checks used OpenSSH 10.6p2 and keys without certificates. The Git envelopes used the `git` namespace and SHA-512. RSA used public exponent 65537 and `rsa-sha2-512`. ECDSA public keys used uncompressed points.

The two integers in each ECDSA signature vary in encoded length, so those signature columns give upper bounds. Ed25519's raw 32-byte public key and 64-byte signature become 51 and 83 bytes after SSH encoding. See the [RSA](https://www.rfc-editor.org/rfc/rfc8332.html#section-3), [ECDSA](https://www.rfc-editor.org/rfc/rfc5656.html#section-3.1), [Ed25519](https://www.rfc-editor.org/rfc/rfc8709.html#section-4), and [SSHSIG](https://github.com/openssh/openssh-portable/blob/V_10_6_P2/PROTOCOL.sshsig) formats.

### Choosing a key size

The guide targets at least 128 bits of classical security for new keys. The strength column uses published estimates from [NIST's RSA modulus table](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-56Br2.pdf#page=48) and [elliptic-curve table](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-186.pdf#page=18). All six options are classical. See the [PQC appendix](#appendix--post-quantum-cryptography-pqc) when choosing long-lived keys.

Moving from RSA-3072 to RSA-4096 adds 256 bytes to each binary Git SSHSIG. For a local ECDSA key, `ssh-keygen -t ecdsa` accepts `-b 256`, `-b 384`, or `-b 521`. Ed25519 has a fixed size. See the [OpenSSH key size options](https://man.openbsd.org/ssh-keygen.1#b).

For the RSA alternative in Route A:

```sh
ssh-keygen -t rsa -b 4096 -C "YOUR_EMAIL_OR_LABEL" -f "$HOME/.ssh/id_rsa_github"
```

Use this instead of the Ed25519 generation command. Replace `id_ed25519_github` with `id_rsa_github` throughout Route A, including `.pub` paths.

## Appendix — Client compatibility and organization access

### Local paths and client selection

On macOS, key files are normally under `/Users/YOU/.ssh`; in PowerShell `$HOME/.ssh` normally maps under `C:/Users/YOU`.

Inspect the effective configuration without connecting:

```sh
ssh -G git@github.com
```

Check `hostname`, `user`, `identityfile`, `identitiesonly`, and `identityagent`. Most SSH options use the first value found, but `IdentityFile` entries accumulate across matching `Host` and `Include` sections. `IdentitiesOnly yes` restricts agent-supplied extras; it does not limit the connection to one identity when several identity files are configured. Reconcile unintended entries instead of assuming `-i` or a new host block overrides them all.

Instead of a host entry, you can pass equivalent SSH options through `git -c core.sshCommand=...`; use one consistent selection method. To test a local private file explicitly in an interactive terminal:

```sh
ssh -o IdentityAgent=none -o IdentitiesOnly=yes -i "$HOME/.ssh/id_ed25519_github" -T git@github.com
```

The `-i` path is the private file, not `.pub`. Use the actual path for an existing key or RSA key. Keep the host-fingerprint checks from shared Step 1.

If Git for Windows selects a different SSH binary, inspect its configuration and use a verified executable where necessary, for example:

```powershell
git config --local core.sshCommand "C:/Windows/System32/OpenSSH/ssh.exe"
```

Run `--local` inside the intended repository. It affects transport, not signing. Windows Subsystem for Linux (WSL, a Linux environment on Windows) and graphical user interfaces (GUIs, graphical applications) can have different clients or prompt support. Fix the client/prompt or use an optional supported agent rather than removing the key passphrase.

Sources: [SSH identity options](https://man.openbsd.org/ssh), [SSH configuration](https://man.openbsd.org/ssh_config), [Windows SSH client conflicts](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent).

### Organization authorization

For an organization using SSO, authorize the key with **Configure SSO** if required. You may first need an identity-provider login, and Internet Protocol (IP) allow-list restrictions may also apply.

Source: [SSO authorization](https://docs.github.com/en/enterprise-cloud@latest/authentication/authenticating-with-single-sign-on/authorizing-an-ssh-key-for-use-with-single-sign-on).

### Clone a new local copy

```sh
git clone git@github.com:OWNER/REPO.git
```

Enter the cloned folder and continue at shared Step 2. Confirm the fetch/push destination before relying on `origin`.

Source: [clone](https://git-scm.com/docs/git-clone).

## Appendix — Optional convenience tools

### Optional A — macOS ssh-agent and Keychain

Only choose this if you want agent-backed key use. Remove `IdentityAgent none` from the relevant host entry, or deliberately select your desired agent. If no agent is reachable:

```sh
eval "$(ssh-agent -s)"
```

Load the key without storing its passphrase in Keychain:

```sh
/usr/bin/ssh-add "$HOME/.ssh/id_ed25519_github"
ssh-add -l
```

If you also want Keychain to save the passphrase, use this alternative instead:

```sh
/usr/bin/ssh-add --apple-use-keychain "$HOME/.ssh/id_ed25519_github"
```

For that choice, add `AddKeysToAgent yes` and `UseKeychain yes` to the host entry. Use Apple's tools; Monterey 12+ uses `--apple-use-keychain`, while older macOS used `-K`. `UseKeychain` is Apple-specific; another client may require `IgnoreUnknown UseKeychain` before it or use the intended Apple client.

**Expected result:** your chosen agent can use the key with fewer repeated unlock prompts. Keychain storage is a separate optional decision.

Source: [GitHub macOS agent instructions](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent).

### Optional B — Windows native ssh-agent

Choose this only if you want the native agent. Do not alter company-managed services without understanding their policy. Remove the deliberate `IdentityAgent none` host setting before agent use.

Administrator PowerShell:

```powershell
Get-Service -Name ssh-agent | Set-Service -StartupType Manual
Start-Service ssh-agent
```

Normal PowerShell:

```powershell
ssh-add "$HOME/.ssh/id_ed25519_github"
ssh-add -l
```

**Expected result:** the intended key is loaded in the agent used by your SSH client. Manual startup may require starting the service after reboot. Git for Windows, WSL, and GUIs may use different clients/agents; verify them individually. `UseKeychain` is not a Windows option. An SSH server is unnecessary for GitHub client access.

Sources: [Microsoft key management](https://learn.microsoft.com/en-us/windows-server/administration/openssh/openssh_keymanagement), [GitHub agent conflicts](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent).

### Optional C — Global defaults and GitHub CLI

This guide uses repository-local Git settings. Linked Git worktrees normally share [repository-local settings](https://git-scm.com/docs/git-worktree#_configuration_file). Choose `--global` only when you intentionally want a user-wide default, accounting for local/conditional overrides. GitHub CLI is not required for browser-based public-key registration. Selecting Route C is an alternative key-source workflow, not an additional convenience layer everyone must configure.

## Appendix — Troubleshooting

- **Permission denied (publickey):** Check that the SSH username is `git`, the public key is an Authentication key on the correct account, and the selected private file is readable with correct permissions. For the optional agent route, also inspect `ssh-add -l`. Use `ssh -vT git@github.com` to inspect key selection.
- **SSH test works but repository not found / push denied:** Check `OWNER/REPO`, account permissions, organization SSO, and separate fetch/push URLs. Account authentication is not repository authorization.
- **PowerShell works but Git or a GUI fails:** Compare `Get-Command ssh` with `git config --show-origin --get core.sshCommand`. Windows OpenSSH, Git Bash, WSL, and GUI clients can use different agents.
- **Wrong account or too many authentication failures:** Select the intended `IdentityFile`; native-key configurations can use `IdentitiesOnly yes`. Multiple accounts typically need host aliases and corresponding remote URLs. Changing `user.email` does not switch the SSH account.
- **Repeated passphrase prompts:** Repeated prompts are expected with direct encrypted-file use. If you chose an agent, check that the client uses it and that Keychain or 1Password is available. Do not weaken the key's passphrase protection as a shortcut.

Sources: [GitHub SSH troubleshooting](https://docs.github.com/en/authentication/troubleshooting-ssh/error-permission-denied-publickey), [SSH client configuration](https://man.openbsd.org/ssh_config).

## Appendix — GitHub SSH key policy and migration dates

**Checked 11 November 2026.** These policy dates add no setup steps.

DSA SSH keys have been unsupported by GitHub since 15 March 2022. [GitHub SSH key support](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent).

**Published schedule:** the **14 October 2026** minimum of 3072 bits for new RSA SSH uploads, in either role, is now past. For RSA/SHA-1 authentication and `diffie-hellman-group-exchange-sha256`, the **4 November** brownout date has passed; the next is **9 December 2026**, with removal scheduled for **13 January 2027**. This reports GitHub's [schedule](https://github.blog/changelog/2026-09-22-security-improvements-for-ssh/), not an independent deployment test. The upload requirement does not apply to OpenPGP keys.

## Appendix — Post-quantum cryptography (PQC)

**Advisory reviewed 7 December 2026.**

The [NSA's December advisory](https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/) calls for an inventory of SSH credentials on US national security systems. Its list covers standalone Ed25519 and ECDSA P-256. The [5 December research statement](https://openai.com/index/joint-statement-recent-advances-cryptography/) gives no new security strength for either scheme. [NIST](https://www.nist.gov/pqc/nist-statement-implications-recent-research-cryptographic-security) urges organizations to accelerate PQC migration, starting with critical systems. See the [signing guide's assessment](github-commit-signing.md#appendix--post-quantum-cryptography-pqc) for the evidence behind the curve-specific concern. [GitHub's published SSH policy](https://github.blog/changelog/2026-09-22-security-improvements-for-ssh/) gives no retirement date for either key type.

**SSH transport.** A key-encapsulation mechanism such as ML-KEM establishes a shared secret. GitHub announced [`sntrup761x25519-sha512` in September 2025](https://github.blog/engineering/platform-security/post-quantum-security-for-ssh-access-on-github/) and [scheduled `mlkem768x25519-sha256` for 14 October 2026](https://github.blog/changelog/2026-09-22-security-improvements-for-ssh/) on github.com and non-US data-residency endpoints. Check the negotiated key exchange in the SSH client's verbose output and keep host-key verification enabled. Even with hybrid key exchange, host and user authentication and Git commit signatures can still use classical keys.

**Signature support.** [OpenSSH 10.6](https://www.openssh.org/txt/release-10.6) supports `ssh-mldsa44-ed25519`, a hybrid signature combining ML-DSA with Ed25519. An ordinary `ssh-ed25519` key has no ML-DSA component. Use a patched client. [OpenSSH 10.6p2](https://www.openssh.org/txt/release-10.6p2) added support for its use in CA signatures. On 4 December 2026, [1Password targeted Q1 2027](https://1password.com/blog/what-nsas-post-quantum-guidance-means-for-1password-customers) for hybrid SSH signatures. [GitHub's Git Systems team](https://github.com/orgs/community/discussions/214623#discussioncomment-20144230) said it was tracking the same key type for SSH authentication and Git signing, without a rollout date. Verify support at both ends before rotating a manager-held key.

**Migration.** Review keys with write or deployment access first. When a supported PQ or hybrid authentication key is available, register it alongside the current key. Verify the host fingerprint. Test login and repository access with the new key explicitly selected, and confirm that you can recover access before removing the old registration.

## Appendix — SSH login terminology

This reference explains terms used in this SSH login guide. It adds no required steps or tools.

| Term | Plain-English meaning |
| --- | --- |
| Key pair | Two mathematically linked parts: a public key and a private key. |
| Public key | The shareable half used to check signatures. Register it with GitHub for the intended key role. |
| Private key | The protected half used to sign or prove key possession. Keep it private; never upload it to GitHub. |
| Passphrase | A secret that unlocks a protected private key. It is separate from a GitHub account password. |
| Fingerprint | A short digest identifying a public key. Compare it through a trusted source before trusting the key. |
| Authentication | Proving which account a connection belongs to. GitHub SSH authentication does not provide website login or a remote shell. |
| Authorization | Permission to access a repository or perform an action. Authentication alone does not grant this permission. |
| Signing / signature | Using a private key to attach a cryptographic check to specific data. SSH uses signatures to prove possession of host and user keys. |
| Verification | Checking a signature with its public key and applicable identity/trust rules. Host-key verification checks the server identity; it does not grant repository access. |
| Authentication key | The GitHub registration role for an SSH key used to access repositories. |
| SSH / OpenSSH | Secure Shell is the connection protocol. OpenSSH supplies the SSH client and key tools used here. |
| HTTPS | Hypertext Transfer Protocol Secure: another encrypted Git transport. |
| Agent / ssh-agent | A background service that performs key operations for clients. Native ssh-agent is optional for these direct local-file routes. |
| Keychain | macOS credential storage that can remember a key's passphrase. This is optional and separate from using an SSH agent. |
| 1Password | An external key manager with SSH-agent integration. Its supported integration is required only when choosing that key-source route. |
| Key size / security strength | Parameter length versus estimated resistance to attacks. Compare security strength across algorithms, not raw key lengths. |
| RSA | Rivest–Shamir–Adleman: a public-key algorithm usable for authentication and signing. Its key format does not determine its signature hash. |
| ~~DSA~~ | Digital Signature Algorithm: a legacy signature scheme. GitHub stopped supporting DSA SSH keys on 15 March 2022. |
| ECDSA | Elliptic Curve Digital Signature Algorithm: a classical signature scheme whose curve determines its parameters, distinct from Ed25519. |
| Ed25519 | A signature scheme in the Edwards-curve Digital Signature Algorithm family; the example key type in this guide. |
| SHA-1 / SHA-2 | Secure Hash Algorithm 1 is a hash algorithm; Secure Hash Algorithm 2 is a family. RSA/SHA-2 uses SHA-256/512; an `ssh-rsa` public-key prefix alone does not imply SHA-1. |
| QC | Quantum computing: computation using quantum-mechanical effects. A sufficiently capable fault-tolerant quantum computer could forge classical RSA, ECDSA, and EdDSA signatures. |
| PQ / PQC | Post-quantum / post-quantum cryptography: methods designed to resist quantum-computer attacks, without requiring a quantum computer to use them. |
| Hybrid | A combination of classical and post-quantum methods. Hybrid key exchange and hybrid signatures serve different purposes. |
| KEX | Key exchange: the SSH process that establishes session secrets to protect a connection. It is separate from authentication signatures. |
| KEM | Key-encapsulation mechanism: public-key algorithms that let two parties establish a shared secret. It is not a digital signature. |
| ML-KEM | Module-Lattice-Based Key-Encapsulation Mechanism: a post-quantum KEM used in the named hybrid SSH key exchange. |
| ML-DSA | Module-Lattice-Based Digital Signature Algorithm: a post-quantum signature scheme. OpenSSH client support does not establish GitHub acceptance. |
| SSO / IP | Single sign-on connects organization login to an identity provider. Internet Protocol addresses may also be subject to access restrictions. |
| CLI / GUI | Command-line interface / graphical user interface: different ways to run tools; they may select different clients. |
| WSL | Windows Subsystem for Linux: a Linux environment on Windows that can have its own clients and agents. |
| CI | Continuous integration: automated checks that repository events may trigger. |
| URL | Uniform Resource Locator: an address. |

Standards terminology: [NIST ML-KEM](https://csrc.nist.gov/pubs/fips/203/final), [NIST ML-DSA](https://csrc.nist.gov/pubs/fips/204/final).

DSA SSH support: [GitHub SSH-key retirement](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent).
