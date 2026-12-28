# Catalogo API · Unified 3.6.0 + EDITOR 0.10.0 RC1

26 spazi dei nomi, 37 versioni di libreria e 697 operazioni pubbliche conteggiate per versione. Il catalogo legge le dichiarazioni. Per il comportamento e le dipendenze consulta [le interfacce](../../90_DOCUMENTATION/UI.md) e la [matrice di compatibilità](../../09_LIBRARIES/COMPATIBILITY.md).

Dalla cartella Project puoi verificare il catalogo, eseguire i test ed esportare il risultato fuori dalla distribuzione.

```
python 02_TOOLCHAIN/API_CATALOG/api_catalog.py check --suite .
python -B 02_TOOLCHAIN/API_CATALOG/test_api_catalog.py
python 02_TOOLCHAIN/API_CATALOG/api_catalog.py build --suite . --output ../API_CATALOG
```
