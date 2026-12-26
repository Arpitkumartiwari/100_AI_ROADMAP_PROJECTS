# Failures

## Failure 1: Template file created in the wrong place
- What went wrong: `git\.gitconfig.template` was created in the project root as `git.gitconfig.template`, leaving the `git` folder empty.
- Why it happened: the path separator and leading dot in the file name were flattened when the structure command was typed.
- Fix: moved the file into `git\` with `Move-Item` and verified with a recursive listing.
- Test added: recursive file listing with lengths before every commit, so wrongly placed or empty files are caught.

## Failure 2: Real install would overwrite the real Git identity
- What went wrong: running the installer on the source machine would replace the real `.gitconfig` with the placeholder template.
- Fix: real install is intentionally not run on the source machine; dry-run plus a temp-folder copy test prove the script instead.
