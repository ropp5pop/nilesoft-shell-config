// --- Terminal --------------------------------------------------------------

menu(title='Terminal...' expanded=1 parent='Manage' )
{
	sep
  item(
    title='Terminal (cmd)'
		image='cmd.exe'
		sep=before
    admin=$mkeyANYM2
		tip=$tipADMIN
    where=package.exists("WindowsTerminal")
    cmd="wt.exe"
    args=`-p "cmd" -d "@if(sel.type==1, sel.parent, sel.path)\."`)

  item(
    title='Terminal (pwsh)'
		image=$cmd_pwsh
		sep=after
    admin=$mkeyANYM2
		tip=$tipADMIN
    where=package.exists("WindowsTerminal") && path.exists($cmd_pwsh)
    cmd="wt.exe"
    args=`-p "PowerShell" -d "@if(sel.type==1, sel.parent, sel.path)\."`)
  sep
}