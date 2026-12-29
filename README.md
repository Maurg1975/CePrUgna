# CePrUgna 3.8.0 RC1

**Double-click [CePrUgna.html](CePrUgna.html) to start.** If you downloaded the ZIP, extract it first. The virtual computer runs in a modern browser, even offline.

This [Virtual release candidate](Project/COLLAUDO380_RC1.md) includes [FILES 0.10.0](Project/08_APPLICATIONS/FILES/RELEASE_STATUS.md). Files and Development now both include the EDITOR 0.10.0 library. Open a text resource in **Files** and press **E** to edit it. When you exit, Files shows the last saved resource, even if you saved a copy under the same name.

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

**Back up your work before switching versions.** Choose **Archive → Export backup** in your current client. The browser may use different storage for another profile, location or website. Restoring a backup replaces the entire archive. If you see “Memory only”, export your work before closing the page.

[Project files and tests](Project/README.md) · [CePr manual in Italian](Project/11_GUIDE/MANUALE_CEPR.html) · [Licenses by component in Italian](Project/LICENZE.md) · [Notices](Project/NOTICE)

## Author

Maurizio Galeone
Creator and lead developer of CePrUgna.