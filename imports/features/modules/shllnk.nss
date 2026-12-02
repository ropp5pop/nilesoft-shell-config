$shl_args = '-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "' + $shllnk + '" -Path ' + sel.path.quote + ' -Action '

menu(title='Symlink / Linker' vis=$mkeySCM1 image=\uE167 )
{
	item(
		type='file|dir' keys='test'
		mode='single'
		title='Pick Link Source'
		image=\uE16F
		cmd=io.file.write('C:\Users\Public\nss_link_source.txt', sel.path)
	)
	
	separator
	
	item(
		title='Drop Symbolic Link'
		type='dir|back'
		mode='single'
		image=\uE167
		window=hidden
		cmd='pwsh.exe'
		args=$shl_args + 'SymbolicLink'
	)
	
	item(
		title='Drop Directory Junction'
		type='dir|back'
		mode='single'
		image=\uE19C
		window=hidden 
		cmd='pwsh.exe'
		args=$shl_args + 'Junction'
	)
	
	item(
		title='Drop Hard Link (Files)'
		type='dir|back'
		mode='single'
		image=\uE160 window=hidden
		cmd='pwsh.exe'
		args=$shl_args + 'HardLink'
	)
}