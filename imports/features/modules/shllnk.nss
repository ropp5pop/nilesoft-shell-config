$shl_args = '-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "' + $shllnk + '" -Path ' + sel.path.quote + ' -Action '

menu(title='Symlink / Linker' vis=$mkeySCM1 image=\uE167)
{
  item(
    type='file|dir'
    mode='single'
    title='Pick Link Source'
    image=\uE16F
    cmd=io.file.write('C:\Users\Public\nss_link_source.txt', sel.path)
  )
  
  separator
  
  item(type='dir|back' mode='single' title='Drop Symbolic Link' image=\uE167 window=hidden
    cmd='pwsh.exe' args=$shl_args + 'SymbolicLink')
  
  item(type='dir|back' mode='single' title='Drop Directory Junction' image=\uE19C window=hidden 
    cmd='pwsh.exe' args=$shl_args + 'Junction')
  
  item(type='dir|back' mode='single' title='Drop Hard Link (Files)'  image=\uE160 window=hidden 
    cmd='pwsh.exe' args=$shl_args + 'HardLink')
}