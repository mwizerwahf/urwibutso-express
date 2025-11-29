<?php
// admin/logout.php
session_start();
session_destroy();
header('Location: /urwibutso_exx/index.php');
exit;
