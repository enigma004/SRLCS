<?php
include '../../include/config.php';

// ADD
if (isset($_POST['add_announcement'])) {
    $title = mysqli_real_escape_string($conn, $_POST['title']);
    $content = mysqli_real_escape_string($conn, $_POST['content']);
    $status = $_POST['status'];
    $mediaName = '';

    if (!empty($_FILES['media']['name'])) {
        $mediaName = time() . '_' . basename($_FILES['media']['name']);
        $target = "../../assets/announcement/" . $mediaName;
        move_uploaded_file($_FILES['media']['tmp_name'], $target);
    }

    $sql = "INSERT INTO tbl_announcement (title, content, media, status, date_entry)
          VALUES ('$title','$content','$mediaName','$status',NOW())";
    mysqli_query($conn, $sql);
    header("Location: admin-announcement.php");
    exit();
}

// UPDATE
if (isset($_POST['update_announcement'])) {
    $id = $_POST['announcement_id'];
    $title = mysqli_real_escape_string($conn, $_POST['title']);
    $content = mysqli_real_escape_string($conn, $_POST['content']);
    $status = $_POST['status'];

    $mediaPart = '';
    if (!empty($_FILES['media']['name'])) {
        $mediaName = time() . '_' . basename($_FILES['media']['name']);
        $target = "../../assets/announcement/" . $mediaName;
        move_uploaded_file($_FILES['media']['tmp_name'], $target);
        $mediaPart = ", media='$mediaName'";
    }

    $sql = "UPDATE tbl_announcement SET title='$title',content='$content',status='$status' $mediaPart WHERE announcement_id='$id'";
    mysqli_query($conn, $sql);
    header("Location: admin-announcement.php");
    exit();
}

// DELETE
if (isset($_POST['delete_announcement'])) {
    $id = $_POST['announcement_id'];
    $sql = "DELETE FROM tbl_announcement WHERE announcement_id='$id'";
    mysqli_query($conn, $sql);
    header("Location: admin-announcement.php");
    exit();
}
