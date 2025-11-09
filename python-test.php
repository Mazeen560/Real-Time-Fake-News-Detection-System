<?php

$command = escapeshellcmd('python finalalgo.py');
$output = shell_exec($command);
##echo "result : ".$output;

?>
