<?php
sleep(1);
include '../../include/config.php';
session_start();
$profid = $_SESSION['user_id'];

// Function to round to the nearest valid grade
function roundToValidGrade($grade)
{
    // Grade ranges
    $ranges = [
        [97, 100, 1.00],
        [94, 96, 1.25],
        [91, 93, 1.50],
        [88, 90, 1.75],
        [85, 87, 2.00],
        [82, 84, 2.25],
        [79, 81, 2.50],
        [76, 78, 2.75],
        [75, 75, 3.00],
        [0, 74, 5.00]
    ];

    foreach ($ranges as $range) {
        if ($grade >= $range[0] && $grade <= $range[1]) {
            return number_format($range[2], 2); // Return the grade in the desired format
        }
    }

    return 5.00; // Default to 5.00 if no match is found
}

// Check if the request is valid and retrieve advisory_id
if (isset($_POST['request'])) {
    $request = $_POST['request'];
    $qryloadsubject = $conn->query("Select * from tbl_professor inner join tbl_subjects on tbl_subjects.id=tbl_professor.subject_id inner join tbl_users on tbl_professor.prof_id=tbl_users.id where tbl_professor.subject_id='$request' and tbl_users.id='$profid'") or die($conn->error);
    $rowloadsubject = $qryloadsubject->fetch_array();
    $class_id = $rowloadsubject['class_id'];

    // $sql = "SELECT * FROM tbl_result r RIGHT JOIN tbl_student s ON s.id = r.student_id WHERE s.advisory_id='$request'";
    // $result = mysqli_query($conn, $sql);
    // $count = mysqli_num_rows($result);
    $qryloadstudent = $conn->query("SELECT * FROM `tbl_class_students` inner join tbl_users on tbl_class_students.student_id=tbl_users.id_no where tbl_class_students.class_id='$class_id'") or die($conn->error);
}
?>

<link href="../../assets/css/simple-datatables.css" rel="stylesheet">
<script src="../../assets/js/simple-datatables.js"></script>
<script src="../../assets/js/main.js"></script>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.all.min.js"></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

<table class="table table-bordered table-hover table-striped">
    <thead>
        <tr>
            <th>Student ID</th>
            <th>Last Name</th>
            <th>First Name</th>
            <th>Middle Name</th>

            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <?php while ($rowloadstudent = $qryloadstudent->fetch_array()) { ?>
            <tr id="row_<?php echo $rowloadstudent['id']; ?>">
                <td><?php echo $rowloadstudent['student_id'] ?></td>
                <td><?php echo $rowloadstudent['lname'] ?></td>
                <td><?php echo $rowloadstudent['fname'] ?></td>
                <td><?php echo $rowloadstudent['mname'] ?></td>
                <td>
                    <button type="button" class="btn btn-primary" data-bs-toggle="modal"
                        data-bs-target="#gradeModal_<?php echo $rowloadstudent['id']; ?>">
                        Add Grade
                    </button>
                    <div class="modal fade" id="gradeModal_<?php echo $rowloadstudent['id']; ?>" tabindex="-1"
                        aria-hidden="true">
                        <div class="modal-dialog modal-lg">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h5 class="modal-title">Add Grades for
                                        <?php echo $rowloadstudent['fname'] . ' ' . $rowloadstudent['lname']; ?>
                                    </h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal"
                                        aria-label="Close"></button>
                                </div>
                                <div class="modal-body">
                                    <!-- Category Selection -->
                                    <div class="mb-3">
                                        <label for="category_<?php echo $rowloadstudent['id']; ?>" class="form-label">Select
                                            Category</label>
                                        <select class="form-select" id="category_<?php echo $rowloadstudent['id']; ?>"
                                            onchange="showGradeInput(<?php echo $rowloadstudent['id']; ?>)">
                                            <option value="" selected disabled>Choose category...</option>
                                            <option value="attendance">Attendance</option>
                                            <option value="quiz">Quizzes</option>
                                            <option value="assignment">Assignments/Seatworks/Lab Activity</option>
                                            <option value="recitation">Recitation</option>
                                            <option value="behavior">Behavior</option>
                                            <option value="major_exam">Major Exam</option>
                                        </select>
                                    </div>

                                    <!-- Grade Period Selection -->
                                    <div class="mb-3">
                                        <label for="gradePeriod_<?php echo $rowloadstudent['id']; ?>"
                                            class="form-label">Grade Period</label>
                                        <select class="form-select" id="gradePeriod_<?php echo $rowloadstudent['id']; ?>"
                                            required>
                                            <option value="" selected disabled>Choose period...</option>
                                            <option value="midterm">Midterm</option>
                                            <option value="finals">Finals</option>
                                        </select>
                                    </div>

                                    <!-- Dynamic Grade Input Section -->
                                    <div id="gradeInputSection_<?php echo $rowloadstudent['id']; ?>" style="display: none;">
                                        <div class="row g-3">
                                            <div class="col-md-6"
                                                id="attendanceStatusDiv_<?php echo $rowloadstudent['id']; ?>"
                                                style="display: none;">
                                                <label class="form-label">Attendance Status</label>
                                                <input type="text" class="form-control"
                                                    id="attendanceStatus_<?php echo $rowloadstudent['id']; ?>"
                                                    oninput="updateTotalPoints(<?php echo $rowloadstudent['id']; ?>)">
                                            </div>
                                            <div class="col-md-6">
                                                <label class="form-label">Date</label>
                                                <input type="date" class="form-control"
                                                    id="gradeDate_<?php echo $rowloadstudent['id']; ?>">
                                            </div>
                                            <!-- Removed Title/Description input for Attendance -->
                                            <div class="col-md-3">
                                                <label class="form-label">Total Points</label>
                                                <input type="text" class="form-control"
                                                    id="totalPoints_<?php echo $rowloadstudent['id']; ?>" readonly>
                                            </div>
                                            <div class="col-md-3">
                                                <label class="form-label">Score</label>
                                                <input type="number" class="form-control"
                                                    id="score_<?php echo $rowloadstudent['id']; ?>" min="0">
                                            </div>
                                            <div class="col-12">
                                                <button type="button" class="btn btn-success"
                                                    onclick="addGrade(<?php echo $rowloadstudent['id']; ?>)">
                                                    Add Grade Entry
                                                </button>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Grades List -->
                                    <div class="mt-4">
                                        <h6>Recorded Grades</h6>
                                        <div class="table-responsive">
                                            <table class="table table-sm"
                                                id="gradesTable_<?php echo $rowloadstudent['id']; ?>">
                                                <thead>
                                                    <tr>
                                                        <th>Category</th>
                                                        <th>Score/Total</th>
                                                        <th>Date</th>
                                                        <th>Period</th>
                                                        <th>Actions</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <!-- Grades will be dynamically added here -->
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                                    <button type="button" class="btn btn-primary"
                                        onclick="finalizeGrades(<?php echo $rowloadstudent['id']; ?>)">
                                        Finalize Grades
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <script>
                        function showGradeInput(studentId) {
                            var category = document.getElementById('category_' + studentId).value;
                            var gradeInputSection = document.getElementById('gradeInputSection_' + studentId);
                            var totalPointsInput = document.getElementById('totalPoints_' + studentId);
                            var attendanceStatusDiv = document.getElementById('attendanceStatusDiv_' + studentId);
                            gradeInputSection.style.display = 'block';

                            if (category === 'attendance') {
                                attendanceStatusDiv.style.display = 'block';
                                totalPointsInput.value = 100;
                            } else {
                                attendanceStatusDiv.style.display = 'none';
                                totalPointsInput.value = 100;
                            }
                        }

                        function updateTotalPoints(studentId) {
                            var category = document.getElementById('category_' + studentId).value;
                            var status = document.getElementById('attendanceStatus_' + studentId).value.toLowerCase();
                            var totalScoreInput = document.getElementById('score_' + studentId);

                            if (category === 'attendance') {
                                if (status === 'p') {
                                    totalScoreInput.value = 100;
                                } else if (status === 'l') {
                                    totalScoreInput.value = 50;
                                } else if (status === 'a') {
                                    totalScoreInput.value = 0;
                                }
                            }
                        }
                    </script>



                </td>
            </tr>
        <?php } ?>
    </tbody>
</table>

<script>
    function roundToValidGrade(grade) {
        const ranges = [
            [97, 100, 1.00],
            [94, 96, 1.25],
            [91, 93, 1.50],
            [88, 90, 1.75],
            [85, 87, 2.00],
            [82, 84, 2.25],
            [79, 81, 2.50],
            [76, 78, 2.75],
            [75, 75, 3.00],
            [0, 74, 5.00]
        ];

        for (let range of ranges) {
            if (grade >= range[0] && grade <= range[1]) {
                return range[2].toFixed(2);
            }
        }

        return 5.00;
    }

    function showSuccessAlert(message) {
        Swal.fire({
            icon: 'success',
            title: 'Success',
            text: message,
            confirmButtonText: 'OK'
        });
    }

    function showErrorAlert(message) {
        Swal.fire({
            icon: 'error',
            title: 'Error',
            text: message,
            confirmButtonText: 'OK'
        });
    }

    function submitGrades(id) {
        const midtermInput = document.getElementById(`midterm_${id}`);
        const finalsInput = document.getElementById(`finals_${id}`);

        const midterm = parseFloat(midtermInput.value);
        const finals = parseFloat(finalsInput.value);

        if (isNaN(midterm) || isNaN(finals)) {
            showWarningAlert("Please fill in both grades.");
            return;
        }

        let status = '';
        let finalGrade = 0;

        // Determine the grade status and final grade based on input
        if (midterm && !finals) {
            status = 'INC'; // Incomplete
            finalGrade = '-';
        } else if (!midterm && !finals) {
            status = 'UD'; // Unofficial Drop
            finalGrade = '-';
        } else {
            finalGrade = (midterm * 0.5) + (finals * 0.5);
            finalGrade = roundToValidGrade(finalGrade); // Round the grade to the nearest valid grade

            // Determine the status based on the final grade
            if (parseFloat(finalGrade) >= 3.0) {
                status = 'FAILED';
            } else {
                status = 'PASSED';
            }
        }

        console.log(`Submitting grades for student ${id}: Midterm: ${midterm}, Finals: ${finals}, Final Grade: ${finalGrade}, Status: ${status}`);

        // AJAX call to submit the grades
        $.ajax({
            url: '../../include/server.php',
            type: 'POST',
            data: {
                student_id: id,
                midterm: midterm,
                finals: finals,
                finalGrade: finalGrade,
                status: status,
                _token: '<?php echo $_SESSION["_token"]; ?>' // Token for security
            },
            success: function (data) {
                console.log(`Data saved for student ${id}:`, data);

                // Update the page content with the saved grades
                updateRow(id, finalGrade, status);
                showSuccessAlert("Grades and status updated successfully!");
            },
            error: function (xhr, status, error) {
                console.error("Error occurred while submitting grades:", error);
                showErrorAlert("An error occurred: " + error);
            }
        });
    }

    function updateRow(id, finalGrade, status) {
        const finalGradeCell = document.getElementById(`final_grade_${id}`);
        const statusCell = document.getElementById(`status_${id}`);

        finalGradeCell.innerText = finalGrade === '-' ? '-' : finalGrade;
        statusCell.innerText = status;

        if (status === 'UD') {
            statusCell.style.color = 'orange';
        } else if (status === 'INC') {
            statusCell.style.color = 'blue';
        } else if (status === 'PASSED') {
            statusCell.style.color = 'green';
        } else if (status === 'FAILED') {
            statusCell.style.color = 'red';
        }
    }

    /*     function showGradeInput(studentId) {
            const category = document.getElementById(`category_${studentId}`).value;
            const inputSection = document.getElementById(`gradeInputSection_${studentId}`);
            const attendanceStatusDiv = document.querySelector(`#gradeInputSection_${studentId} .col-md-6:first-child`);

            if (category) {
                inputSection.style.display = 'block';
                // Show/hide attendance status based on category
                if (category === 'attendance') {
                    attendanceStatusDiv.style.display = 'block';
                } else {
                    attendanceStatusDiv.style.display = 'none';
                }
            } else {
                inputSection.style.display = 'none';
            }
        } */

    function addGrade(studentId) {
        const category = document.getElementById(`category_${studentId}`).value;
        const gradePeriod = document.getElementById(`gradePeriod_${studentId}`).value;
        /*      const title = document.getElementById(`gradeTitle_${studentId}`).value; */
        const totalPoints = document.getElementById(`totalPoints_${studentId}`).value;
        const score = document.getElementById(`score_${studentId}`).value;
        const date = document.getElementById(`gradeDate_${studentId}`).value;
        const attendanceStatus = document.getElementById(`attendanceStatus_${studentId}`).value;

        if (!gradePeriod) {
            showErrorAlert('Please select a grade period (Midterm/Finals)');
            return;
        }

        if (category === 'attendance') {
            // Handle attendance differently
            if (!attendanceStatus || !date || !totalPoints || !score) {
                showErrorAlert('Please fill in all required fields');
                return;
            }

            // Validate score against total points
            if (parseInt(score) > parseInt(totalPoints)) {
                showErrorAlert('Score cannot be greater than total points');
                return;
            }

            // Add to table with input scores
            const table = document.getElementById(`gradesTable_${studentId}`).getElementsByTagName('tbody')[0];
            const newRow = table.insertRow();
            newRow.innerHTML = `
            <td>${category}</td>
            <td>${score}/${totalPoints}</td>
            <td>${date}</td>
            <td>${gradePeriod.toUpperCase()}</td>
            <td>
                <button class="btn btn-danger btn-sm" onclick="this.closest('tr').remove()">
                    Delete
                </button>
            </td>
        `;

            // Clear inputs
            document.getElementById(`attendanceStatus_${studentId}`).value = '';
            document.getElementById(`totalPoints_${studentId}`).value = '';
            document.getElementById(`score_${studentId}`).value = '';
            document.getElementById(`gradeDate_${studentId}`).value = '';
        } else {
            // Handle other categories
            if (!category || !totalPoints || !score || !date) {
                showErrorAlert('Please fill in all fields');
                return;
            }

            // Validate score against total points
            if (parseInt(score) > parseInt(totalPoints)) {
                showErrorAlert('Score cannot be greater than total points');
                return;
            }

            // Add to table with raw scores
            const table = document.getElementById(`gradesTable_${studentId}`).getElementsByTagName('tbody')[0];
            const newRow = table.insertRow();
            newRow.innerHTML = `
            <td>${category}</td>
        
            <td>${score}/${totalPoints}</td>
            <td>${date}</td>
            <td>${gradePeriod.toUpperCase()}</td>
            <td>
                <button class="btn btn-danger btn-sm" onclick="this.closest('tr').remove()">
                    Delete
                </button>
            </td>
        `;


            document.getElementById(`totalPoints_${studentId}`).value = '';
            document.getElementById(`score_${studentId}`).value = '';
            document.getElementById(`gradeDate_${studentId}`).value = '';
        }
    }

    function finalizeGrades(studentId) {
        const table = document.getElementById(`gradesTable_${studentId}`);
        const grades = [];

        // Collect all grades from the table
        for (let row of table.getElementsByTagName('tbody')[0].rows) {
            grades.push({
                category: row.cells[0].textContent,
                score: row.cells[1].textContent,
                date: row.cells[2].textContent,
                gradePeriod: row.cells[3].textContent
            });
        }

        if (grades.length === 0) {
            showErrorAlert('Please add at least one grade before finalizing');
            return;
        }

        // Confirm before saving
        Swal.fire({
            title: 'Save Grades?',
            text: 'Are you sure you want to save these grades?',
            icon: 'question',
            showCancelButton: true,
            confirmButtonText: 'Yes, save grades',
            cancelButtonText: 'Cancel'
        }).then((result) => {
            if (result.isConfirmed) {
                // Send to server
                $.ajax({
                    url: '../../include/save_grades.php',
                    type: 'POST',
                    data: {
                        student_id: studentId,
                        grades: JSON.stringify(grades),
                        _token: '<?php echo $_SESSION["_token"]; ?>'
                    },
                    success: function (response) {
                        console.log(response); // Log the raw response here
                        try {
                            const data = JSON.parse(response);
                            if (data.status === 'success') {
                                Swal.fire({
                                    icon: 'success',
                                    title: 'Success!',
                                    text: data.message
                                }).then(() => {
                                    // Clear the grades table
                                    table.getElementsByTagName('tbody')[0].innerHTML = '';
                                    // Close modal
                                    $(`#gradeModal_${studentId}`).modal('hide');
                                });
                            } else {
                                showErrorAlert(data.message || 'Error saving grades');
                            }
                        } catch (e) {
                            console.error('Error parsing response:', e);
                            showErrorAlert('Error processing server response');
                        }
                    },
                    error: function (xhr, status, error) {
                        console.error('AJAX Error:', error);
                        showErrorAlert('Error saving grades: ' + error);
                    }
                });
            }
        });
    }
</script>