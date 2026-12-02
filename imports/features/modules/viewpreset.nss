// --- Explorer view presets -------------------------------------------------
// --- Columns/widths are defined in views.ini
$vp_args = '-NoProfile -STA -ExecutionPolicy Bypass -WindowStyle Hidden -File "' + $viewps + '" -Ini "' + $views_ini + '"'

menu(title='View preset' type='back.drive|back.dir' where=!wnd.is_desktop image=icon.details vis=$mkeyANYM1)
{
  item(
    title='Main'
    keys='[ CapsLock + 1 ]'
    window=hidden
    cmd='powershell.exe'
    args=$vp_args + ' -Hwnd ' + wnd.handle + ' -Preset Main'
  )
  
  item(
    title='Media'
    keys='[ CapsLock + 2 ]'
    window=hidden
    cmd='powershell.exe'
    args=$vp_args + ' -Hwnd ' + wnd.handle + ' -Preset Media'
  )

  item(
    title='Video'
    keys='[ CapsLock + 3 ]'
    window=hidden
    cmd='powershell.exe'
    args=$vp_args + ' -Hwnd ' + wnd.handle + ' -Preset Video'
  )

  item(
    title='Image'
    keys='[ CapsLock + 4 ]'
    window=hidden
    cmd='powershell.exe'
    args=$vp_args + ' -Hwnd ' + wnd.handle + ' -Preset Image'
  )
}