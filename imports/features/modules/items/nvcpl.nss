// --- NVIDIA Control Panel --------------------------------------------------

item(
	title='NVIDIA Control Panel'
	image=icon.nvidia
	where=path.exists($cmd_nvcpl)
	vis=!$mkeyANYM2
	cmd='powershell.exe'
	args='-ExecutionPolicy Bypass -WindowStyle Hidden -File "' + $nvcpl + '" Start "' + $cmd_nvcpl + '"'
	pos=bottom
)

item(
	title='NVCPL - Stop Service'
	image=[\uE29A, #bb2233]
	where=path.exists($cmd_nvcpl)
	vis=$mkeyANYM2
	// admin=$mkeyANYM2
	tip=["Stop NVIDIA Container Service " + $tipANYM2, tip.warning, 1.0]
	cmd='powershell.exe'
	args='-ExecutionPolicy Bypass -WindowStyle Hidden -File "' + $nvcpl + '" Stop'
	pos=bottom
)