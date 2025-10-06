<?php
require_once '../includes/auth.php';
require_once '../config/database.php';
require_once '../includes/functions.php';
requireAdmin(); // only admin should access

$message = "";

// Handle form submission
if (isset($_POST['update_tax'])) {
    $rate = (float) $_POST['tax_rate'] / 100; // convert % to decimal
    setSetting('tax_rate', $rate);
    $message = "✅ Tax updated successfully!";
}
?>

<?php include '../includes/header.php'; ?>
<div class="container mt-4">
    <h2><i class="fas fa-gear"></i>System Settings</h2>

    <?php if ($message): ?>
        <div class="alert alert-success"><?php echo $message; ?></div>
    <?php endif; ?>

    <form method="POST" class="card p-3" style="max-width:400px;">
        <div class="mb-3">
            <label class="form-label">Tax Rate (%)</label>
            <input type="number" step="0.01" name="tax_rate"
                   class="form-control"
                   value="<?php echo getSetting('tax_rate', 0.10) * 100; ?>">
        </div>
        <button type="submit" name="update_tax" class="btn btn-primary">Save</button>
    </form>
</div>
<?php include '../includes/footer.php'; ?>
