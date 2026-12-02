// --- New 'Edit with' items -------------------------------------------------

menu(title='Edit with...' where=$mkeyANYM1 expanded=1)
{
  // sep
	item(
		title='Edit with VSCodium'
		type='file'
		// vis=$mkeyANYM1
		where=sel.file.ext != '.lnk' && path.exists($cmd_vscodium)
		image
		cmd=$cmd_vscodium
		args='"@sel.path"'
	)
	
	item
	(title='Edit with Notepad++'
		type='file'
		// vis=$mkeyANYM1
		where=sel.file.ext != '.lnk' && path.exists($cmd_npp)
		image
		cmd=$cmd_npp
		args='"@sel.path"'
	)
  // sep
}