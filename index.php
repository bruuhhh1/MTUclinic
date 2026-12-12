<?php include "db.php"; ?>
<!DOCTYPE html>
<html>
<head><title>University Clinic Students</title></head>
<body>
<h2>Students</h2>
<table border="1" cellpadding="6">
<tr><th>Matric No.</th><th>Name</th><th>Department</th><th>Programme</th></tr>
<?php
$result = $conn->query("SELECT matriculation_number, full_name, department_name, programme_name FROM v_student_profile");
while ($row = $result->fetch_assoc()) {
    echo "<tr><td>" . htmlspecialchars($row['matriculation_number']) . "</td>
          <td>" . htmlspecialchars($row['full_name']) . "</td>
          <td>" . htmlspecialchars($row['department_name']) . "</td>
          <td>" . htmlspecialchars($row['programme_name']) . "</td></tr>";
}
?>
</table>
</body>
</html>