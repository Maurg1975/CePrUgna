"""Crea uno ZIP locale con i rapporti Gowin del progetto CePrUgna UART."""
import argparse
import hashlib
from pathlib import Path
import re
import sys
from zipfile import ZipFile, ZIP_DEFLATED


# Gowin può dividere il rapporto .tr.html in indice, sommario e contenuto.
RAPPORTO = re.compile(
    r'(?:\.(?:rptx?|tr|log|timing|sta)(?:\.html?|\.txt|\.xml)?'
    r'|_tr_(?:cata|content)\.html?)$', re.I)


def raccogli(fpga):
    fpga = fpga.resolve()
    if not (fpga / 'CePrUgna_UART.gprj').is_file():
        raise ValueError('Indica la cartella FPGA che contiene CePrUgna_UART.gprj.')

    rapporti = []
    for fase in ('gwsynthesis', 'pnr'):
        cartella = fpga / 'impl' / fase
        for file in sorted(cartella.rglob('*')):
            if (RAPPORTO.search(file.name) and file.is_file()
                    and file.resolve().is_relative_to(fpga)):
                rapporti.append(file)
        if not any(f.is_relative_to(cartella) for f in rapporti):
            print(f'Attenzione, mancano i rapporti in impl/{fase}.')
    if not rapporti:
        raise ValueError('Nessun rapporto trovato. Controlla la cartella impl del progetto compilato.')

    for file in rapporti:
        if file.name.lower().endswith('.tr.html'):
            contenuto = file.with_name(file.with_suffix('').stem + '_tr_content.html')
            if contenuto not in rapporti and re.search(rb'<frame\b', file.read_bytes(), re.I):
                print(f'Attenzione, {file.name} è solo un indice. Manca {contenuto.name}.')

    # Identifica la revisione locale senza ricopiare il codice o il bitstream.
    impronte = []
    for file in sorted(fpga.glob('rtl/*.v')) + [fpga / 'uart.cst', fpga / 'uart.sdc']:
        if file.is_file() and file.resolve().is_relative_to(fpga):
            digest = hashlib.sha256(file.read_bytes()).hexdigest()
            impronte.append(f'{digest}  {file.relative_to(fpga).as_posix()}')
    uscita = fpga / 'Gowin-UART.zip'
    with ZipFile(uscita, 'x', compression=ZIP_DEFLATED) as z:
        for file in rapporti:
            z.write(file, file.relative_to(fpga).as_posix())
        z.writestr('SHA256-sorgenti.txt', '\n'.join(impronte) + '\n')
    return uscita, len(rapporti)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('fpga', type=Path, nargs='?', default=Path.cwd(),
                        help='Cartella del progetto Gowin compilato')
    try:
        archivio, numero = raccogli(parser.parse_args().fpga)
    except FileExistsError:
        sys.exit('Gowin-UART.zip esiste già. Spostalo prima di ripetere la raccolta.')
    except (OSError, ValueError) as errore:
        sys.exit(str(errore))
    print(f'Creato {archivio} con {numero} file di rapporto.')
    print('Controlla i log prima di condividerli. Possono riportare percorsi locali.')
