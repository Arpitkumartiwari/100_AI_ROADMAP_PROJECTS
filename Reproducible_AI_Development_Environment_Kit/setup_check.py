import sys

try:
    import jupyter_core
    import matplotlib
    import numpy
    import pandas
    import sklearn
except ModuleNotFoundError as e:
    print(f"Missing Module : {e.name}")
    print("Run: python -m pip install -r requirements.txt")
    sys.exit(1)

print(f"Python Version : {sys.version}")
print(f"numpy version : {numpy.__version__}")
print(f"matplotlib version : {matplotlib.__version__}")
print(f"pandas version : {pandas.__version__}")
print(f"sklearn version : {sklearn.__version__}")
print(f"jupyter_core version : {jupyter_core.__version__}")
print("All System Checks are Passed")