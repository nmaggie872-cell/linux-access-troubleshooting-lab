# Linux Access Troubleshooting Lab

Independent simulated IT support exercise, not employment or a production incident. AI-assisted lab scaffold; initial execution by ChatGPT in an isolated Linux environment. Personal reproduction pending.

## Problem statement
LAB-001: A user cannot read their own report. The simulated task is blocked by file permissions.

## Environment and prerequisites
Linux, Bash, GNU coreutils, ordinary non-root account. On macOS use a Linux VM or Linux container with a non-root account. No sudo needed inside the lab.

## Reproduction
Run `bash lab.sh` from this directory. The script creates a private temporary directory, writes a sample report, sets mode 000, and cleans up on exit. No existing files are changed.

## Diagnostic process
- `whoami` and `id`: establish effective identity and groups.
- `ls -ld`: inspect parent directory permissions.
- `ls -l`: inspect file owner and mode.
- `cat`: reproduce the read failure.

## Root cause
The test user owns the report, but mode 000 grants no read, write or execute permission to anyone. The parent directory allows owner traversal.

## Resolution
`chmod u=r,go= "$file"` restores owner-only read access (400). No ownership change or broad permission grant is needed.

## Verification
The script checks the file content and exact mode using `stat -c %a`. It exits unsuccessfully if the expected failure or final checks do not hold. See [actual assistant-run transcript](evidence.txt). Run it yourself and record your own results before claiming hands-on completion.

## Troubleshooting checklist
- [ ] Confirm user identity and reported impact.
- [ ] Inspect file and parent directory ownership and permissions.
- [ ] Reproduce the failure as the affected user.
- [ ] Identify minimum required access.
- [ ] Apply the narrow correction and verify content and mode.
- [ ] Document the result and communicate resolution.

## Prevention and lessons learned
Use least privilege, review permissions after deployment, document intended access, and avoid blanket chmod 777. Ownership alone does not guarantee access. Verify with the affected identity rather than root.

## Evidence screenshots (pending personal capture)
- Screenshot 1: identity, initial mode and permission denied.
- Screenshot 2: corrected mode and successful verification.
No screenshots have been captured; the text transcript is genuine assistant-run output.

## Limitations
Single-owner local file scenario only; no ACLs, SELinux, network shares, production systems or actual customer data. Personal reproduction and portfolio deployment remain pending.

## Hands-on Verification

On December 28, 2026, I executed this simulated troubleshooting lab in Google Cloud Shell using a non-root Linux account.

### Verified Results

- Successfully reproduced a file-access error.
- Identified incorrect file permissions.
- Restored owner-only read access.
- Verified permission mode 400.
- Confirmed successful retrieval of file contents.

### Execution Evidence

![Linux troubleshooting verification](lab-verification.webp)

This project is an independent simulated IT support lab, not a production incident.
