# Failures

## Failure 1: Missing package crashed with a traceback
- What went wrong: importing a package that is not installed raised `ModuleNotFoundError` and stopped the script with a long traceback that did not tell a new developer how to fix it.
- Why it happened: imports were at the top of the file with no error handling, so the failure happened before any check could run.
- Fix: all package imports moved inside a `try` block; `except ModuleNotFoundError` prints the missing module name and the install command, then exits with code 1.
- Test added: the negative test in EVALS.md, using a deliberately fake package import.

## Failure 2: Wrong version attribute
- What went wrong: printing `numpy.version` instead of `numpy.__version__`.
- Fix: use `__version__`, which is where Python packages expose their version.
