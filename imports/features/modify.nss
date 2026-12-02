modify(mode=mode.multiple vis=$mkeyANY
  where=this.id(
    id.cast_to_device,
    id.rotate_left,
    id.rotate_right,
    id.map_network_drive,
    id.disconnect_network_drive,
    id.format,
    id.eject
  )
  pos=1 menu=title.more_options)

// Menu - View
modify(find="View" vis=$mkeyANYM1 && !$mkeySC pos=indexof(str.replace("Open Path", '&', ''), 1))
modify(find="Group by|Sort by" vis=$mkeyANYM1 menu="view" sep=before)

// Menu - Pin/Unpin
modify(find="pin*" menu="Pin/Unpin" pos="top")
modify(find="unpin*" menu="Pin/Unpin" pos="bottom")

// Menu - Manage
modify(where=this.name=='scan with microsoft defender' menu='Manage' sep=both)
modify(find='Send To|Locksmith' menu='Manage')

// Menu - Display
modify(find='Personalize' menu="Display" sep=after)
modify(where=this.name=='display settings' menu="Display")

// Run as Admin
modify(find='Run as Administrator' where=!str.contains('|.exe|.lnk|.bat|.cmd|.msi|.ps1|', '|' + sel.file.ext + '|') vis=Hidden)