// --- Open Path -------------------------------------------------------------
sep()
import $items + 'openpath.nss'
sep()
import $items + 'editwith.nss'
sep()
import $mods  + 'viewpreset.nss'

import $mods  + 'shllnk.nss'
  import $mods + 'everything.nss'
import $items + 'terminal.nss'

import $items	+ 'saveclipboard.nss'

  import $mods + 'advprefs.nss'

// --- Modules ---------------------------------------------------------------
import $mods + 'devutil.nss'
sep()
import $mods + 'onedrive.nss'

// --- Menus -----------------------------------------------------------------
menu(mode="multiple" title="Pin/Unpin" image=icon.pin vis=$mkeySC)
{
}



// --- New menu - Manage -----------------------------------------------------
menu(title='Manage' type='file|dir|drive|namespace|back' mode="multiple" 
  // where=sel.count<1
  image=\uE253)
{
  

  item(type='file|dir|back.dir|drive' title='Take Ownership' image=[\uE194, #bb2233] admin vis=$mkeyANY
    cmd args='/K takeown /f "@sel.path" @if(sel.type==1,null,"/r /d y") && icacls "@sel.path" /grant *S-1-5-32-544:F @if(sel.type==1,"/c /l","/t /c /l /q")')
  
  item(where=!wnd.is_desktop title=title.folder_options image=icon.folder_options cmd=command.folder_options pos=bottom)
}


// --- New menu - Tools ------------------------------------------------------
menu(title='Tools' type='file|dir|drive|namespace|back' mode="multiple"
  image=[\uE0F6, #ffbb22] vis=$mkeySC)
{
  import $items + 'rename.nss'
  

}

menu(mode="multiple" title=title.more_options image=icon.more_options sep=above)
{
}



sep
// --- New menu - New --------------------------------------------------------
menu(mode="single" type='back' title='New'  image=[\uE17A, #4cc2ff] vis=!$mkeyANYM1)
{
  import $mods + 'create.nss'
  import $items + 'shortcut.nss'
}
sep()

// --- New module - 7-Zip ----------------------------------------------------
import $mods + '7zip.nss'


// --- New menu - Display ----------------------------------------------------
menu(mode="single" type='desktop' title='Display' pos="9" image=[\uE203, #338822] sep=before)
{
  import $items + 'nvcpl.nss'
}


// --- New item - Restart Explorer -------------------------------------------
item(title="Restart Explorer" cmd=command.restart_explorer vis=$mkeySC pos=bottom sep=before image=[\uE29A, #bb2233])

item(title=str.res('ieframe.dll', -17985) where=wnd.is_titlebar type='*' image=\uE1B1
  tip=str.res('ieframe.dll', -9531)
  pos=indexof(str.replace(title.close, '&', ''))
  cmd=key.send(key.F11))

menu(title=title.windows where=wnd.is_titlebar type='*' pos=indexof(str.replace(title.close, '&', '')) sep='both' image=\uE1FB)
{
  item(title=title.cascade_windows cmd=command.cascade_windows)
  item(title=title.Show_windows_stacked cmd=command.Show_windows_stacked)
  item(title=title.Show_windows_side_by_side cmd=command.Show_windows_side_by_side)
  sep
  item(title=title.minimize_all_windows keys='Win+M' cmd=command.minimize_all_windows)
  item(title=title.restore_all_windows keys='Win+Shift+M' cmd=command.restore_all_windows)
}
