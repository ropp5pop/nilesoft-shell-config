// --- Open Path -------------------------------------------------------------
// Target: what a shortcut points to, otherwise the selection itself
$openpath = if(sel.file.ext == '.lnk', sel.lnk, sel.path)

// Folder, drive, symlink/junction, or shortcut to a folder: open in a new window
item(
  title='Open Path'
  image=icon.open_folder
  type="drive|dir|back"
  where=path.isdirectory($openpath)
  cmd='explorer.exe'
  args='/n,"@openpath"')

// File, or shortcut to a file: show it selected in its folder
item(title='Open File Path'
  image=icon.open_folder
  type="file"
  where=path.isfile($openpath)
  cmd='explorer.exe'
  args='/select,"@openpath"')
