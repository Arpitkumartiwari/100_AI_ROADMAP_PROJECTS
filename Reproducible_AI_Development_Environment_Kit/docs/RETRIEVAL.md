# Retrieval

This project has no retrieval or RAG component yet. The equivalent check here is: can the environment find and import every required package?

## Example
Question: "Is scikit-learn available, and which version?"
How the script answers it: `setup_check.py` imports `sklearn` (the import name differs from the package name `scikit-learn`) and prints `sklearn version : 1.10.0`. If the import fails, the script names the missing module and prints the install command instead of a traceback.

Retrieval documentation will become a full section in later RAG projects, where a user question must find the right source document.
