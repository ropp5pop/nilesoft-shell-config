
// --- New menu - New --------------------------------------------------------

	item(title='Folder (ymd_HM)'  cmd=io.dir.create('@(dt)')  image=icon.new_folder)
	sep()
	item(title='.txt'		cmd=io.file.create('@(dt).txt')   image=icon.new_file)
	item(title='.json'	cmd=io.file.create('@(dt).json')	image=icon.new_file)
	
	item(title='.xml'		cmd=io.file.create('@(dt).xml')		image=icon.new_file)
	item(title='.ps1'		cmd=io.file.create('@(dt).ps1')		image=icon.new_file)
	item(title='New AHK v2 Script' image
	cmd='cmd.exe'args='/c echo #Requires AutoHotkey v2.0 > "@sel.path\NewScript.ahk"')
