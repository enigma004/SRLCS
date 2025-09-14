<?php
include '../../include/config.php';
session_start();

// protect admin page
if (!isset($_SESSION['admin_name']) && (!isset($_SESSION['user_admin']))) {
    header('Location: ../../login.php');
}
$_SESSION['_token'] = bin2hex(random_bytes(32));
$_SESSION['_token-expire'] = time() + 3600;
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Announcements</title>
    <link href="../../assets/image/logo3.png" rel="icon">
    <link href="../../assets/css/font.css" rel="stylesheet">
    <link href="../../assets/css/bootstrap.min.css" rel="stylesheet">
    <link href="../../assets/css/bootstrap-icons.css" rel="stylesheet">
    <link href="../../assets/css/boxicons.min.css" rel="stylesheet">
    <link href="../../assets/css/remixicon.css" rel="stylesheet">
    <link href="../../assets/css/simple-datatables.css" rel="stylesheet">
    <link href="../../assets/font-awesome/all.min.css" rel="stylesheet">
    <link href="../../assets/css/style.css" rel="stylesheet">
</head>

<body>
    <header id="header" class="header fixed-top d-flex align-items-center">
        <div class="d-flex align-items-center justify-content-between">
            <a href="../dashboard/admin.php" class="logo d-flex align-items-center">
                <img src="../../assets/image/logo3.png" alt="">
                <span class="d-none d-lg-block">Admin</span>
            </a>
            <i class="bi bi-list toggle-sidebar-btn"></i>
        </div>

        <nav class="header-nav ms-auto">
            <ul class="d-flex align-items-center">

                <li class="nav-item dropdown pe-3">
                    <?php
                    $id = $_SESSION['user_id'];
                    $query = "SELECT * FROM tbl_users WHERE id ='$id'";
                    $result = mysqli_query($conn, $query);
                    if ($result) {
                        if (mysqli_num_rows($result) > 0) {
                            while ($row = mysqli_fetch_assoc($result)) {
                                ?>
                                            <a class="nav-link nav-profile d-flex align-items-center pe-0" href="#" data-bs-toggle="dropdown">
                                                <img src="../../assets/image-profile/<?php echo $row['image']; ?>" alt="Profile"
                                                    class="rounded-circle">
                                                <span class="d-none d-md-block dropdown-toggle ps-2"><?php echo $row['email'] ?></span>
                                            </a>
                                            <ul class="dropdown-menu dropdown-menu-end dropdown-menu-arrow profile">
                                                <li class="dropdown-header">
                                                    <h6><?php echo $row['email'] ?></h6>
                                                    <span><?php echo $row['role'] ?></span>
                                                </li>

                                                <li>
                                                    <hr class="dropdown-divider">
                                                </li>

                                                <li>
                                                    <a class="dropdown-item d-flex align-items-center" href="../profile/admin-profile.php">
                                                        <i class="bi bi-person"></i>
                                                        <span>My Profile</span>
                                                    </a>
                                                </li>

                                                <li>
                                                    <hr class="dropdown-divider">
                                                </li>

                                                <li>
                                                    <a class="dropdown-item d-flex align-items-center" href="../../include/logout.php">
                                                        <i class="bi bi-box-arrow-right"></i>
                                                        <span>Logout</span>
                                                    </a>
                                                </li>
                                            </ul>
                                        </li>
                                        <?php
                            }
                        }
                    }
                    ?>
            </ul>
        </nav>
    </header>


    <aside id="sidebar" class="sidebar">
        <ul class="sidebar-nav" id="sidebar-nav">
            <li class="nav-item">
                <a class="nav-link collapsed" href="../dashboard/admin.php">
                    <i class="bi bi-grid"></i>
                    <span>Dashboard</span>
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link collapsed" href="../profile/admin-profile.php">
                    <i class="fa fa-id-card"></i>
                    <span>Profile</span>
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link collapsed" href="../gradeReport/admin-grade.php">
                    <i class="fa fa-envelope"></i>
                    <span>Grade Report</span>
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link collapsed" data-bs-target="#users-nav" data-bs-toggle="collapse" href="#">
                    <i class="fa fa-users"></i>
                    <span>Users</span>
                    <i class="bi bi-chevron-down ms-auto"></i>
                </a>

                <ul id="users-nav" class="nav-content collapse " data-bs-parent="#sidebar-nav">
                    <li>
                        <a href="../users/admin-users-stud.php">
                            <i class="fa fa-user-graduate"></i>
                            <span>Students</span>
                        </a>
                    </li>

                    <li>
                        <a href="../users/admin-users-prof.php">
                            <i class="fa fa-user-tie"></i>
                            <span>Professors</span>
                        </a>
                    </li>

                    <li>
                        <a href="../users/admin-users-ad.php">
                            <i class="fa fa-user-gear"></i>
                            <span>Admin</span>
                        </a>
                    </li>

                    <li>
                        <a href="../users/admin-create.php">
                            <i class="fa fa-user-plus"></i>
                            <span>Create Account</span>
                        </a>
                    </li>
                </ul>
            </li>

            <li class="nav-item">
                <a class="nav-link " data-bs-target="#maintenance-nav" data-bs-toggle="collapse" href="#">
                    <i class="bi-gear-wide-connected"></i>
                    <span>Maintenance</span>
                    <i class="bi bi-chevron-down ms-auto"></i>
                </a>

                <ul id="maintenance-nav" class="nav-content collapse show" data-bs-parent="#sidebar-nav">
                    <li>
                        <a href="../sy/admin-sy.php">
                            <i class="fa fa-calendar-days"></i>
                            <span>School Year</span>
                        </a>
                    </li>

                    <li>
                        <a href="../classes/admin-class.php">
                            <i class="ri-file-list-3-fill"></i>
                            <span>Semester</span>
                        </a>
                    </li>

                    <li>
                        <a href="../subject/admin-subject.php">
                            <i class="fa fa-book"></i>
                            <span>Subjects</span>
                        </a>
                    </li>

                    <li>
                        <a href="admin-advisory.php" class="active">
                            <i class="fa fa-user-tie"></i>
                            <span>Faculty</span>
                        </a>
                    </li>
                    <li>
                        <a href="#" class="active">
                            <i class="fa fa-bullhorn"></i>
                            <span>Announcement</span>
                        </a>
                    </li>
                </ul>
            </li>

            <li class="nav-item">
                <a class="nav-link collapsed" href="../../include/logout.php">
                    <i class="fa fa-power-off"></i>
                    <span>Logout</span>
                </a>
            </li>
        </ul>
    </aside>


        <main id="main" class="main">
            <div class="pagetitle">
                <h1>Announcement</h1>
                <nav>
                    <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="../dashboard/admin.php">Home</a></li>
                    <li class="breadcrumb-item">Users</li>
                    <li class="breadcrumb-item active">Students</li>
                    </ol>
                </nav>
            </div>

            <section class="section dashboard">
                <div class="row">
                    <div class="col-lg-10 m-auto">
                        <div class="row">
                            <div class="col-12">
                                <div class="card overflow-auto">
                                    <div class="card-body mt-1">
                                        <h5 class="card-title">Manage <span>| Announcements</span></h5>
                                        <button class="btn btn-info btn-sm my-1 text-white d-flex align-items-center"
                                            data-bs-target="#add_announcement_modal" data-bs-toggle="modal">
                                            <i class="bx bx-plus fs-5 me-1"></i>Announcement
                                        </button>
                                        <?php include '../../include/message.php'; ?>

                                        <table class="table table-borderless table-striped mt-2 datatable">
                                            <thead>
                                                <tr>
                                                    <th>Title</th>
                                                    <th>Description</th>
                                                    <th>Media</th>
                                                    <th>Status</th>
                                                    <th>Posted</th>
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <?php
                                                $query = "SELECT * FROM tbl_announcement ORDER BY date_entry DESC";
                                                $result = mysqli_query($conn, $query);
                                                if ($result && mysqli_num_rows($result) > 0) {
                                                    while ($row = mysqli_fetch_assoc($result)) {
                                                        $id = $row['announcement_id'];
                                                        ?>
                                                                <tr>
                                                                    <td><?php echo htmlspecialchars($row['title']); ?></td>
                                                                    <td style="max-width:300px;white-space:pre-wrap;">
                                                                        <?php echo htmlspecialchars($row['content']); ?>
                                                                    </td>
                                                                    <td>
                                                                        <?php if (!empty($row['media'])): ?>
                                                                                <img src="../../assets/announcement/<?php echo $row['media']; ?>"
                                                                                    width="80" class="img-thumbnail">
                                                                        <?php endif; ?>
                                                                    </td>
                                                                    <td>
                                                                        <span
                                                                            class="badge <?php echo $row['status'] == 'Active' ? 'bg-success' : 'bg-secondary'; ?>">
                                                                            <?php echo $row['status']; ?>
                                                                        </span>
                                                                    </td>
                                                                    <td><?php echo date('D, M d, Y g:i A', strtotime($row['date_entry'])); ?>
                                                                    </td>
                                                                    <td>
                                                                        <a href="#" class="text-info me-3" data-bs-toggle="modal"
                                                                            data-bs-target="#edit_announcement<?php echo $id; ?>">
                                                                            <i class="fa-solid fa-pen-to-square fs-5"
                                                                                title="Edit"></i></a>
                                                                        <a href="#" class="text-danger" data-bs-toggle="modal"
                                                                            data-bs-target="#delete_announcement<?php echo $id; ?>">
                                                                            <i class="fa-solid fa-trash fs-5" title="Delete"></i></a>
                                                                    </td>
                                                                </tr>
                                                                <!-- Edit Modal -->
                                                                <div class="modal fade" id="edit_announcement<?php echo $id; ?>"
                                                                    data-bs-backdrop="false">
                                                                    <div class="modal-dialog modal-lg">
                                                                        <div class="modal-content">
                                                                            <div class="modal-header">
                                                                                <h4 class="modal-title">Edit Announcement</h4>
                                                                            </div>
                                                                            <form action="announcement-function.php" method="POST"
                                                                                enctype="multipart/form-data">
                                                                                <div class="modal-body">
                                                                                    <input type="hidden" name="_token"
                                                                                        value="<?php echo $_SESSION['_token']; ?>">
                                                                                    <input type="hidden" name="announcement_id"
                                                                                        value="<?php echo $id; ?>">
                                                                                    <div class="mb-3">
                                                                                        <label>Title</label>
                                                                                        <input type="text" name="title"
                                                                                            class="form-control"
                                                                                            value="<?php echo htmlspecialchars($row['title']); ?>"
                                                                                            required>
                                                                                    </div>
                                                                                    <div class="mb-3">
                                                                                        <label>Description</label>
                                                                                        <textarea name="content" rows="4"
                                                                                            class="form-control"
                                                                                            required><?php echo htmlspecialchars($row['content']); ?></textarea>
                                                                                    </div>
                                                                                    <!-- <div class="mb-3">
                                                                                        <label>Date</label>
                                                                                        <input type="date" name="date"
                                                                                            class="form-control"
                                                                                            value="<?php echo $row['date']; ?>"
                                                                                            required>
                                                                                    </div> -->
                                                                                    <div class="mb-3">
                                                                                        <label>Status</label>
                                                                                        <select name="status" class="form-control"
                                                                                            required>
                                                                                            <option value="Active" <?php if ($row['status'] == 'Active')
                                                                                                echo 'selected'; ?>>Active</option>
                                                                                            <option value="Inactive" <?php if ($row['status'] == 'Inactive')
                                                                                                echo 'selected'; ?>>Inactive</option>
                                                                                        </select>
                                                                                    </div>
                                                                                    <div class="mb-3">
                                                                                        <label>Replace Media (optional)</label>
                                                                                        <input type="file" name="media"
                                                                                            class="form-control">
                                                                                    </div>
                                                                                </div>
                                                                                <div class="modal-footer">
                                                                                    <button type="submit" name="update_announcement"
                                                                                        class="btn btn-success btn-sm">Update</button>
                                                                                    <button class="btn btn-danger btn-sm" type="button"
                                                                                        data-bs-dismiss="modal">Cancel</button>
                                                                                </div>
                                                                            </form>
                                                                        </div>
                                                                    </div>
                                                                </div>

                                                                <!-- Delete Modal -->
                                                                <div class="modal fade" id="delete_announcement<?php echo $id; ?>"
                                                                    data-bs-backdrop="false">
                                                                    <div class="modal-dialog">
                                                                        <div class="modal-content">
                                                                            <div class="modal-header">
                                                                                <h4 class="modal-title">Delete Announcement</h4>
                                                                            </div>
                                                                            <form action="announcement-function.php" method="POST">
                                                                                <div class="modal-body">
                                                                                    <input type="hidden" name="_token"
                                                                                        value="<?php echo $_SESSION['_token']; ?>">
                                                                                    <input type="hidden" name="announcement_id"
                                                                                        value="<?php echo $id; ?>">
                                                                                    Are you sure you want to delete
                                                                                    <strong><?php echo htmlspecialchars($row['title']); ?></strong>?
                                                                                </div>
                                                                                <div class="modal-footer">
                                                                                    <button type="submit" name="delete_announcement"
                                                                                        class="btn btn-danger btn-sm">Delete</button>
                                                                                    <button class="btn btn-secondary btn-sm"
                                                                                        type="button"
                                                                                        data-bs-dismiss="modal">Cancel</button>
                                                                                </div>
                                                                            </form>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <?php
                                                    }
                                                }
                                                ?>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </main>

        <!-- Add Modal -->
        <div class="modal fade" id="add_announcement_modal" data-bs-backdrop="false">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h4 class="modal-title">Create a new Announcement</h4>
                    </div>
                    <form action="announcement-function.php" method="POST" enctype="multipart/form-data">
                        <div class="modal-body">
                            <input type="hidden" name="_token" value="<?php echo $_SESSION['_token']; ?>">
                            <div class="mb-3">
                                <label>Title</label>
                                <input type="text" name="title" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label>Description</label>
                                <textarea name="content" rows="4" class="form-control" required></textarea>
                            </div>
                            <!-- <div class="mb-3">
                                <label>Date</label>
                                <input type="date" name="date" class="form-control" required>
                            </div> -->
                            <div class="mb-3">
                                <label>Status</label>
                                <select name="status" class="form-control" required>
                                    <option value="Active">Active</option>
                                    <option value="Inactive">Inactive</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label>Media (Image)</label>
                                <input type="file" name="media" class="form-control">
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="submit" name="add_announcement" class="btn btn-success btn-sm">Submit</button>
                            <button class="btn btn-danger btn-sm" type="button" data-bs-dismiss="modal">Cancel</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <a href="#" class="back-to-top d-flex align-items-center justify-content-center"><i
                class="bi bi-arrow-up-short"></i></a>

        <script src="../../assets/js/bootstrap.bundle.min.js"></script>
        <script src="../../assets/js/chart.min.js"></script>
        <script src="../../assets/js/echarts.min.js"></script>
        <script src="../../assets/js/simple-datatables.js"></script>
        <script src="../../assets/js/main.js"></script>
</body>

</html>