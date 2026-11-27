// --- New 'Edit with' items -------------------------------------------------
item(title='Edit with VSCodium' type='file' vis=$mkeyANYM1
  where=sel.file.ext != '.lnk' && path.exists($cmd_vscodium)
  image pos=1 sep=before
  cmd=$cmd_vscodium
  args='"@sel.path"')

item(title='Edit with Notepad++' type='file' vis=$mkeyANYM1
  where=sel.file.ext != '.lnk' && path.exists($cmd_npp)
  image pos=2 sep=after
  cmd=$cmd_npp
  args='"@sel.path"')