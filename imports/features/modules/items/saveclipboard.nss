// Author: Rubic / RubicBG
// https://github.com/RubicBG/Nilesoft-Shell-Snippets/

item(title='Save Image' keys='.png' type='back.dir|back.drive|desktop' image=\uE147 pos=indexof(str.replace(title.view, '&', ''), -1) tip='Save the image to a file from the clipboard.' sep=both
  where=clipboard.is_bitmap commands {
    cmd-ps=`$filePath = '@path.combine(sel, sys.datetime("ymd-HMS") + '.png')'; Add-Type -AssemblyName System.Windows.Forms; Add-Type -AssemblyName System.Drawing; try { $image = [System.Windows.Forms.Clipboard]::GetImage(); $image.Save($filePath, [System.Drawing.Imaging.ImageFormat]::Png) } catch { Write-Host "Failed to save image to file: $_" }` window='hidden' wait=1,
  cmd=msg.beep, })