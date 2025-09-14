<?php
$password = "123";
$hash = md5($password);

echo "Original: " . $password . "<br>";
echo "MD5 Hash: " . $hash;
?>