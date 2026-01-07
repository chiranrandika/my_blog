<?php include 'header.php'; 

if(isset($_GET['id'])) {
    $id = intval($_GET['id']);
    $sql = "SELECT * FROM articles WHERE id=$id";
    $result = $conn->query($sql);
    $row = $result->fetch_assoc();
}
?>

<?php if(isset($row) && $row): ?>
    
    <h1 style="font-size: 2.5em; color: var(--primary-color);"><?php echo $row['title']; ?></h1>
    <p class="meta" style="font-size: 1.1em;">
        Published by <b><?php echo $row['author_name']; ?></b> on <?php echo date('F j, Y, g:i a', strtotime($row['created_at'])); ?>
    </p>
    <hr style="border: none; height: 1px; background: #ddd; margin: 20px 0;">
    
    <?php if(!empty($row['image_path'])): ?>
        <img src="<?php echo $row['image_path']; ?>" style="width:100%; max-height:500px; object-fit:cover; border-radius: 8px; margin-bottom: 30px; box-shadow: 0 5px 15px rgba(0,0,0,0.1);">
    <?php endif; ?>
    
    <div style="font-size: 1.2em; line-height: 1.8; color: #444;">
        <?php echo nl2br($row['content']); ?>
    </div>
    
    <br><br>
    <a href="index.php" class="btn" style="background-color: #666;">&larr; Back to Home Articles</a>

<?php else: ?>
    <div style="text-align: center; padding: 50px;">
        <h2>Article not found!</h2>
        <a href="index.php" class="btn">Go Home</a>
    </div>
<?php endif; ?>

<?php include 'footer.php'; ?>