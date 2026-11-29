# Acycle release instructions

These instructions apply when the user explicitly asks to **release**, **formally publish**, or **publish and push** an Acycle version. Ordinary development, a local version bump, or a request to prepare a release does not publish the website manifest and does not authorize a push.

For a formal release:

1. Read the version from `code/bin/ac_version.txt`; it is the canonical local version and must not include a leading `v`. If the user names a release version, verify that it matches this file exactly; stop and report any mismatch instead of publishing the wrong version.
2. Update the README version badge and ensure `doc/UpdateLog.txt` has one current entry for the release at the top. Update an existing entry when it already names that version; do not insert a duplicate. Preserve that file's existing line endings outside the changed entry.
3. Run relevant MATLAB tests, including update-check tests when that code changes. Automatic update checks must remain background-only, silent offline, and limited to one attempt per configured interval.
4. Work with the sibling website repository at `../mingsongli.github.io` on its `bootstrap` branch. Synchronize `index.md`, `downloads/index.md`, and `about/index.md` for the released version.
5. Confirm that the new packages and mainland-accessible download links are actually ready. Only then update `../mingsongli.github.io/updates/stable.json`; this manifest is the final release switch seen by installed clients.
6. Validate `stable.json` as JSON. Keep `schema_version` at `1`, store `latest_version` without `v`, use an ISO `YYYY-MM-DD` release date, and keep download/release-note URLs on `https://acycle.org/`. Never use GitHub or `raw.githubusercontent.com` in the automatic update path.
7. Review both worktrees and exclude unrelated user changes. For an explicit formal publish/push request, commit and push the Acycle branch and the website `bootstrap` branch separately, then verify `https://acycle.org/updates/stable.json` and the download page online.

If packages or download links are not ready, stop before changing the public stable version or pushing the website, and report exactly what remains.
