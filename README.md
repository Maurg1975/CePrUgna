# CePrUgna 3.9.0 STABLE · Virtual + USB

**[Open CePrUgna in your browser](https://maurg1975.github.io/CePrUgna/CePrUgna.html)** · [Download CePrUgna 3.9.0 (ZIP)](https://github.com/Maurg1975/CePrUgna/archive/refs/tags/v3.9.0.zip) · [Release notes](https://github.com/Maurg1975/CePrUgna/releases/tag/v3.9.0)

**Back up your work before switching.** In your current client, choose **Archive and backup → Export backup**. A new location or browser profile may use a separate archive.

For offline use, extract the complete ZIP and open **CePrUgna.html**. The same offline client runs the virtual computer and connects to a Tang Nano 20K. No installation is required. To start without a board, select **Quick guide → Try HELLO**.

**Connection** below the logo or in **Tools** switches between **Virtual** (the default) and **UART** over USB. To use a Tang Nano 20K, open the client in desktop Chrome or Edge. Save your work and choose **Disconnect** if a session is active. Select **UART → Connect**, choose the serial port, press **S2** and wait for `READY`. Choose **Boot included OS** or **Load .bin file**. At the OS prompt, choose **Open terminal**. See the [USB guide in Italian](Project/12_TRANSPORT/README_CURRENT.md).

For first-time board programming, open [CePrUgna_UART.gprj](Project/02_HARDWARE/TANG_NANO_20K/UART/CePrUgna_UART.gprj) in Gowin. The [board guide](Project/02_HARDWARE/TANG_NANO_20K/UART/LEGGIMI.txt) covers synthesis and the two diagnostics. The tested UART configuration works without reprogramming. See the [3.9.0 validation report](Project/COLLAUDO390.md) for hardware coverage.

## Working in Virtual

[FILES 0.10.0](Project/08_APPLICATIONS/FILES/RELEASE_STATUS.md) and Development both include EDITOR 0.10.0. Open a text resource in **Files** and press **E** to edit it. When you exit, Files shows the last saved resource, even if you saved a copy under the same name.

The header shows the current resource ID and name. **F2** shows **SAVED** after a save. If you press F2 again without editing, **UNCHANGED** confirms that the ID stayed the same. **F3** saves a separate copy, even with the same name.

Paste multiple lines into **Text** and use **Insert** or **F2** to keep line breaks. The first Esc protects text that is still in the field.

To run your first program, choose **Guide → Try HELLO**. You should see “Hello from CePr!” followed by Step 0, Step 1 and Step 2. When the shell prompt returns, choose **Home**.

| To… | Choose |
|---|---|
| Explore shell commands | Start terminal, then type `HELP` |
| Write a document | Editor. Press F2 to save |
| Write and build CePr programs | Development |
| Load a saved CPM5 or CPM6 module | Development → A, then select a module and press Enter |
| Open and organize resources | Files |
| Find games and demos | All modules |

In **Development**, tap a command once or type its letter and press Enter. **All sources** (Tab) lists CePr, workspaces, text and assembly together. **Edit** and **Build** ask for a source if needed. Under **Project**, choose **Mode** or **Save output** to see the available options.

In **Project**, open **Linked libraries** (Tab) to unlink one package by ID. When you return to Development in the same session, **Resume** (F4) restores the previous source, project and options after checking the IDs. For a module already in memory, choose **Use resident** or confirm replacement with the selected archive ID. **Run** appears when the module provides a RUN command without arguments.

Restoring a backup replaces the entire archive. If you see “Memory only”, export your work before closing the page.

[Project files and tests](Project/README.md) · [CePr manual in Italian](Project/11_GUIDE/MANUALE_CEPR.html) · [Licenses by component in Italian](Project/LICENZE.md) · [Notices](Project/NOTICE)

## Author

Maurizio Galeone
Creator and lead developer of CePrUgna.
