$Host.UI.RawUI.WindowTitle = "TG_Kayou_Proxy"
$pool = [runspacefactory]::CreateRunspacePool(1, 50)
$pool.Open()

$l = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, 1080)
$l.Start()

while ($true) {
    $c = $l.AcceptTcpClient()
    $ps = [powershell]::Create()
    $ps.RunspacePool = $pool
    [void]$ps.AddScript({
        param($cl)
        $r = $null
        try {
            $s = $cl.GetStream()
            $b = New-Object byte[] 512
            $n = $s.Read($b, 0, 512)
            if ($n -lt 3 -or $b[0] -ne 5) { return }
            $s.Write([byte[]]@(5, 2), 0, 2)
            $n = $s.Read($b, 0, 512)
            $ul = $b[1]; $u = [Text.Encoding]::ASCII.GetString($b, 2, $ul)
            $pl = $b[2 + $ul]; $p = [Text.Encoding]::ASCII.GetString($b, 3 + $ul, $pl)
            if ($u -ine "User_KayouX" -or $p -ne "kayoux") {
                $s.Write([byte[]]@(1, 1), 0, 2)
                return
            }
            $s.Write([byte[]]@(1, 0), 0, 2)
            $n = $s.Read($b, 0, 512)
            if ($b[3] -eq 1) {
                $ip = "$($b[4]).$($b[5]).$($b[6]).$($b[7])"
                $pt = ($b[8] * 256) + $b[9]
            } elseif ($b[3] -eq 3) {
                $ln = $b[4]
                $ip = [Text.Encoding]::ASCII.GetString($b, 5, $ln)
                $pt = ($b[5 + $ln] * 256) + $b[6 + $ln]
            } else { return }
            $r = [System.Net.Sockets.TcpClient]::new()
            $r.Connect($ip, $pt)
            $rs = $r.GetStream()
            $s.Write([byte[]]@(5, 0, 0, 1, 0, 0, 0, 0, 0, 0), 0, 10)
            $t1 = $s.CopyToAsync($rs)
            $t2 = $rs.CopyToAsync($s)
            [System.Threading.Tasks.Task]::WaitAny(@($t1, $t2))
        } catch {} finally {
            if ($r) { $r.Close() }
            if ($cl) { $cl.Close() }
        }
    }).AddArgument($c)
    [void]$ps.BeginInvoke()
}
