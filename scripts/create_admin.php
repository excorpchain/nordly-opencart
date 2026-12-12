<?php
declare(strict_types=1);

if ($argc < 4) {
    fwrite(STDERR, "Usage: php create_admin.php <username> <password> <email>\n");
    exit(1);
}

$username = trim($argv[1]);
$password = $argv[2];
$email = trim($argv[3]);

if ($username === '' || strlen($password) < 6 || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
    fwrite(STDERR, "Invalid username, password (min 6 chars), or email.\n");
    exit(1);
}

require_once '/var/www/html/config.php';

$db = new mysqli(DB_HOSTNAME, DB_USERNAME, DB_PASSWORD, DB_DATABASE, (int)DB_PORT);
if ($db->connect_error) {
    fwrite(STDERR, "DB connection failed: {$db->connect_error}\n");
    exit(1);
}
$db->set_charset('utf8mb4');

$hash = password_hash($password, PASSWORD_DEFAULT);
$stmt = $db->prepare("SELECT user_id FROM `" . DB_PREFIX . "user` WHERE `username` = ? LIMIT 1");
$stmt->bind_param('s', $username);
$stmt->execute();
$res = $stmt->get_result();

if ($row = $res->fetch_assoc()) {
    $uid = (int)$row['user_id'];
    $upd = $db->prepare("UPDATE `" . DB_PREFIX . "user` SET `user_group_id` = 1, `password` = ?, `email` = ?, `status` = 1 WHERE `user_id` = ?");
    $upd->bind_param('ssi', $hash, $email, $uid);
    $upd->execute();
    echo "Updated administrator '$username' (id=$uid).\n";
} else {
    $ins = $db->prepare("INSERT INTO `" . DB_PREFIX . "user` (`username`, `user_group_id`, `password`, `firstname`, `lastname`, `email`, `image`, `status`, `date_added`) VALUES (?, 1, ?, 'Admin', 'NORDLY', ?, '', 1, NOW())");
    $ins->bind_param('sss', $username, $hash, $email);
    $ins->execute();
    echo "Created administrator '$username' (id={$db->insert_id}).\n";
}
