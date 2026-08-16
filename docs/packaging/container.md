# Security-clean container candidate

This fork branch starts from `webgisdeveloper/sds-middleware` commit
`e1a18a0fcbafe70c7a79327d03b8be905721ab04`, the newest source in the Indiana
University fork network when the branch was created. It is a candidate, not a
published SDS release.

The container uses digest-pinned Python 3.14.7 and uv images, installs the
frozen runtime dependency set, runs as numeric user `10001:10001`, and remains
functional with a read-only root filesystem, dropped Linux capabilities, and
`no-new-privileges`. The dependency lock was refreshed because the former lock
contained packages with fixable High findings.

The security middleware now trusts forwarding headers only from a local proxy,
does not treat arbitrary private addresses as authenticated localhost traffic,
and compares client secrets in constant time. The `/config` response exposes
only non-sensitive operational fields. Configuration samples contain obvious
placeholders rather than usable-looking secrets.

Run the local checks with:

```bash
make test
make image
make test-image
```

The pinned scanner reports one NVD CPE match for CVE-2026-15308 against Python
3.14.7. `security/python-3.14.7.openvex.json` marks that match fixed because the
official CPython 3.14 backport commit
`07efb08123ba9367a7107325adb9d5626dca1ca9` is an ancestor of the signed
`v3.14.7` tag commit `823f0323ee6ec1402088b73bce1a38473cac36dc`.
The VEX record is narrow and leaves every other scanner match visible.
