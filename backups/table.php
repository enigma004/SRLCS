<form action="" style="" class="p-2">
    <div style="width:60%" class="d-flex flex-rows my-2">
        <span style="width:40%;">Date Grade Added</span>
        <input type="date" class="form-control">
    </div>
    <div style="width:60%" class="d-flex flex-rows my-2">
        <span style="width:40%;">Grade Period</span>
        <select name="term" id="term" class="form-control">
            <option value="MidTerm">MidTerm</option>
            <option value="Finals">Finals</option>
        </select>
    </div>
    <div style="width: 100%; overflow: auto;">

        <table class="table table-bordered">
            <thead>
                <tr>

                    <th>
                        <h6>CP NO.</h6>
                    </th>
                    <th>
                        <h6>Student #</h6>
                    </th>
                    <th>
                        <h6>Last</h6>
                    </th>
                    <th>
                        <h6>First</h6>
                    </th>

                    <th>
                        <h6>M.I.</h6>
                    </th>
                    <th>
                        <h6>Attendance</h6>
                    </th>
                    <th>
                        <h6>P</h6>
                    </th>
                    <th>
                        <h6>L</h6>
                    </th>
                    <th>
                        <h6> A</h6>
                    </th>
                    <th>
                        <h6>T</h6>
                    </th>
                    <th>
                        <h6>STATUS</h6>
                    </th>
                    <th>
                        <h6>Quizes</h6>
                    </th>
                    <th>
                        <small>Assigment/Seatwork/Lab Activity</small>
                    </th>
                    <th>
                        <h6>Recitation</h6>
                    </th>
                    <th>
                        <h6>Behavior</h6>
                    </th>
                    <th>
                        <h6>Major Exam</h6>
                    </th>
                    <th>
                        <h6>Total Grades</h6>
                    </th>

                </tr>
            </thead>
            <tbody>




                <tr>
                    <td><?php echo $rowloadstudent['contact'] ?></td>
                    <td><?php echo $rowloadstudent['student_id'] ?></td>
                    <td><?php echo $rowloadstudent['lname'] ?></td>
                    <td><?php echo $rowloadstudent['fname'] ?></td>
                    <td><?php echo $rowloadstudent['mname'] ?></td>
                    <td class="d-flex flex-row">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">
                        <input type="text" class="form-control mx-1" name="attendance[]" id="attendance"
                            style="width: 50px">


                    </td>
                    <td>
                        <input type="text" class="form-control mx-1" name="P" id="P" style="width: 50px">
                    </td>
                    <td>
                        <input type="text" class="form-control mx-1" name="L" id="L" style="width: 50px">
                    </td>
                    <td>
                        <input type="text" class="form-control mx-1" name="A" id="A" style="width: 50px">
                    </td>
                    <td>
                        <input type="text" class="form-control mx-1" name="T" id="T" style="width: 50px">
                    </td>
                    <td>
                        NO STATUS YET
                    </td>
                    <td class="d-flex flex-row">
                        <div class="d-flex align-items-center justify-content-center flex-column">
                            <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                            <input type="text" class="form-control mx-1" name="quizes[]" id="Quizes"
                                style="width: 60px">
                        </div>
                        <div class="d-flex align-items-center justify-content-center flex-column">
                            <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                            <input type="text" class="form-control mx-1" name="quizes[]" id="Quizes"
                                style="width: 60px">
                        </div>
                        <div class="d-flex align-items-center justify-content-center flex-column">
                            <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                            <input type="text" class="form-control mx-1" name="quizes[]" id="Quizes"
                                style="width: 60px">
                        </div>
                        <div class="d-flex align-items-center justify-content-center flex-column">
                            <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                            <input type="text" class="form-control mx-1" name="quizes[]" id="Quizes"
                                style="width: 60px">
                        </div>
                        <div class="d-flex align-items-center justify-content-center flex-column">
                            <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                            <input type="text" class="form-control mx-1" name="quizes[]" id="Quizes"
                                style="width: 60px">
                        </div>
                        <div class="d-flex align-items-center justify-content-center flex-column">
                            <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                            <input type="text" class="form-control mx-1" name="quizes[]" id="Quizes"
                                style="width: 60px">
                        </div>
                    </td>
                    <td>
                        <div class="d-flex align-items-start justify-content-start flex-column">
                            <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                            <input type="text" class="form-control mx-1" name="ALS" id="ALS">
                        </div>
                    </td>
                    <td>
                        <div class="d-flex align-items-start justify-content-start flex-column">
                            <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                            <input type="text" class="form-control mx-1" name="Recitation" id="Recitation">
                        </div>
                    </td>
                    <td>
                        <div class="d-flex align-items-start justify-content-start flex-column">
                            <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                            <input type="text" class="form-control mx-1" name="Behavior" id="Behavior">
                        </div>
                    </td>
                    <td>
                        <div class="d-flex align-items-center justify-content-center flex-column">
                            <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                            <input type="text" class="form-control mx-1" name="Majorexam" id="Majorexam">
                        </div>
                    </td>
                    <td>
                        <span class="total-grade">0</span>

                    </td>
                </tr>
            </tbody>
        </table>
    </div>
    <div class="d-flex flex-row">
        <button class="btn btn-success my-2 mx-2">Add entry Grade</button>
        <button class="btn btn-warning my-2 mx-2">Reset Sheet</button>
    </div>
</form>








<?php while ($rowloadstudent = $qryloadstudent->fetch_array()) { ?>
    <?php while ($rowloadstudent = $qryloadstudent->fetch_array()) { ?>

        <?php
        $sql_get_data = "SELECT * FROM student_grades WHERE student_id = '" . $rowloadstudent['student_id'] . "'";
        $result_get_data = $conn->query($sql_get_data);
        $row_student_data = $result_get_data->fetch_assoc();
        if ($result_get_data->num_rows > 0) {

            $quiz_scores = json_decode($row_student_data['quiz_scores'], true);
            $attendance = json_decode($row_student_data['attendance_records'], true);
            $assignment_score = $row_student_data['assignment_score'];
            $recitation_score = $row_student_data['recitation_score'];
            $behavior_score = $row_student_data['behavior_score'];

            $major_exam_score = $row_student_data['major_exam_score'];
            $total_grade = $row_student_data['total_grade'];

        }
        ?>

        <tr class="student-row" data-student-id="<?php echo $rowloadstudent['student_id'] ?>">
            <td class="contact-no">
                <input type="text" name="contact" hidden value="<?php echo $rowloadstudent['contact'] ?>">
                <?php echo $rowloadstudent['contact'] ?>
            </td>
            <td class="student-id">
                <input type="text" name="student_id[]" hidden value="<?php echo $rowloadstudent['student_id'] ?>">
                <?php echo $rowloadstudent['student_id'] ?>
            </td>
            <td class="lname">
                <input type="text" name="lname[]" hidden value="<?php echo $rowloadstudent['lname'] ?>">
                <?php echo $rowloadstudent['lname'] ?>
            </td>
            <td class="fname">
                <input type="text" name="fname[]" hidden value="<?php echo $rowloadstudent['fname'] ?>">
                <?php echo $rowloadstudent['fname'] ?>
            </td>
            <td class="mname">
                <input type="text" name="mname[]" hidden value="<?php echo $rowloadstudent['mname'] ?>">
                <?php echo $rowloadstudent['mname'] ?>
            </td>
            <td>
                <div class="d-flex flex-row attendance-container">
                    <?php if ($result_get_data->num_rows > 0) { ?>
                        <?php foreach ($attendance as $value_attendance) { ?>
                            <input type="text" name="attendance[<?php echo $rowloadstudent['student_id'] ?>][]"
                                class="form-control attendance-input mx-1" data-type="attendance" maxlength="1" style="width:70px"
                                value="<?php echo htmlspecialchars($value_attendance); ?>">
                        <?php } ?>
                    <?php } else { ?>

                        <input type="text" name="attendance[<?php echo $rowloadstudent['student_id'] ?>][]"
                            class="form-control attendance-input mx-1" data-type="attendance" maxlength="1" style="width:70px">
                        <input type="text" name="attendance[<?php echo $rowloadstudent['student_id'] ?>][]"
                            class="form-control attendance-input mx-1" data-type="attendance" maxlength="1" style="width:70px">
                        <input type="text" name="attendance[<?php echo $rowloadstudent['student_id'] ?>][]"
                            class="form-control attendance-input mx-1" data-type="attendance" maxlength="1" style="width:70px">
                        <input type="text" name="attendance[<?php echo $rowloadstudent['student_id'] ?>][]"
                            class="form-control attendance-input mx-1" data-type="attendance" maxlength="1" style="width:70px">
                        <input type="text" name="attendance[<?php echo $rowloadstudent['student_id'] ?>][]"
                            class="form-control attendance-input mx-1" data-type="attendance" maxlength="1" style="width:70px">
                        <input type="text" name="attendance[<?php echo $rowloadstudent['student_id'] ?>][]"
                            class="form-control attendance-input mx-1" data-type="attendance" maxlength="1" style="width:70px">

                    <?php } ?>
                </div>
            </td>
            <td>
                <input type="text" name="present[<?php echo $rowloadstudent['student_id'] ?>]"
                    class="form-control attendance-summary" data-type="present" readonly style="width:70px">
            </td>
            <td>
                <input type="text" name="late[<?php echo $rowloadstudent['student_id'] ?>]"
                    class="form-control attendance-summary" data-type="late" readonly style="width:70px">
            </td>
            <td>
                <input type="text" name="absent[<?php echo $rowloadstudent['student_id'] ?>]"
                    class="form-control attendance-summary" data-type="absent" readonly style="width:70px">
            </td>
            <td>
                <input type="text" name="total_attendance[<?php echo $rowloadstudent['student_id'] ?>]"
                    class="form-control attendance-total" readonly style="width:70px">
            </td>
            <td class="attendance-status">NO STATUS YET</td>
            <td>
                <div class="d-flex flex-row quiz-container">
                    <?php if ($result_get_data->num_rows > 0) { ?>
                        <?php if (is_array($quiz_scores)) { ?>
                            <?php foreach ($quiz_scores as $value): ?>
                                <div class="mx-2 d-flex flex-rows align-items-center border border-dark">
                                    <input type="number" name="quiz[<?php echo $rowloadstudent['student_id'] ?>][]"
                                        class="form-control grade-input quiz-score" max="100" min="0" style="width:70px"
                                        value="<?php echo htmlspecialchars($value); ?>">
                                    <span class="mx-1">/</span>
                                    <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                                </div>
                            <?php endforeach; ?>

                        <?php } ?>


                    <?php } else { ?>
                        <div class="mx-2 d-flex flex-rows align-items-center border border-dark">
                            <input type="number" name="quiz[<?php echo $rowloadstudent['student_id'] ?>][]"
                                class="form-control grade-input quiz-score" max="100" min="0" style="width:70px">
                            <span class="mx-1">/</span>
                            <input type="text" class="over form-control" value="100" style="width: 60px" readonly>
                        </div>

                </td>
            <?php } ?>

            </div>
            </td>
            <td>
                <?php if ($result_get_data->num_rows > 0) { ?>
                    <div class="d-flex flex-column align-items-center">
                        <input type="text" class="form-control grade-input" value="100" readonly>
                        <input type="number" name="assignment[<?php echo $rowloadstudent['student_id'] ?>]"
                            class="form-control grade-input assignment-score" max="100" min="0"
                            value="<?php echo $assignment_score ?>">
                    </div>
                <?php } else { ?>
                    <div class="d-flex flex-column align-items-center">
                        <input type="text" class="form-control grade-input" value="100" readonly>
                        <input type="number" name="assignment[<?php echo $rowloadstudent['student_id'] ?>]"
                            class="form-control grade-input assignment-score" max="100" min="0">
                    </div>
                <?php } ?>
            </td>
            <td>
                <?php if ($result_get_data->num_rows > 0) { ?>
                    <div class="d-flex flex-column align-items-center">
                        <input type="text" class="form-control grade-input" value="100" readonly>
                        <input type="number" name="recitation[<?php echo $rowloadstudent['student_id'] ?>]"
                            class="form-control grade-input recitation-score" max="100" min="0"
                            value="<?php echo $recitation_score ?>">
                    </div>
                <?php } else { ?>
                    <div class="d-flex flex-column align-items-center">
                        <input type="text" class="form-control grade-input" value="100" readonly>
                        <input type="number" name="recitation[<?php echo $rowloadstudent['student_id'] ?>]"
                            class="form-control grade-input recitation-score" max="100" min="0">
                    </div>
                <?php } ?>
            </td>
            <td>
                <?php if ($result_get_data->num_rows > 0) { ?>
                    <div class="d-flex flex-column align-items-center" style="width:70px">
                        <input type="text" class="form-control grade-input" value="100" readonly style="width:70px">
                        <input type="number" name="behavior[<?php echo $rowloadstudent['student_id'] ?>]"
                            value="<?php echo $behavior_score ?>" class="form-control grade-input behavior-score" max="100" min="0"
                            style="width:70px">
                    </div>
                <?php } else { ?>
                    <div class="d-flex flex-column align-items-center" style="width:70px">
                        <input type="text" class="form-control grade-input" value="100" readonly style="width:70px">
                        <input type="number" name="behavior[<?php echo $rowloadstudent['student_id'] ?>]"
                            class="form-control grade-input behavior-score" max="100" min="0" style="width:70px">
                    </div>
                <?php } ?>
            </td>
            <td>
                <?php if ($result_get_data->num_rows > 0) { ?>
                    <div class="d-flex flex-column align-items-center">
                        <input type="text" class="form-control grade-input" value="100" readonly style="width:70px">
                        <input type="number" name="major_exam[<?php echo $rowloadstudent['student_id'] ?>]"
                            value="<?php echo $major_exam_score ?>" class="form-control grade-input major-exam-score" max="100"
                            min="0" style="width:70px">
                    </div>
                <?php } else { ?>
                    <div class="d-flex flex-column align-items-center">
                        <input type="text" class="form-control grade-input" value="100" readonly style="width:70px">
                        <input type="number" name="major_exam[<?php echo $rowloadstudent['student_id'] ?>]"
                            class="form-control grade-input major-exam-score" max="100" min="0" style="width:70px">
                    </div>
                <?php } ?>
            </td>
            <td>
                <span class="total-grade">0</span>
                <input type="text" class="total-grade2" hidden name="total_grade[]">
            </td>
        </tr>

    <?php } ?>
<?php } ?>