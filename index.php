<?php include 'header.php'; ?>

<div class="hero-banner">
    <h1>Welcome to Tech World</h1>
    <p>Discover stories, share ideas, and connect with the Others.</p>
</div>

<h2 style="color: var(--primary-color);">Latest Articles</h2>
<hr style="border: none; height: 2px; background: #eee; margin-bottom: 30px;">

<?php
$sql = "SELECT * FROM articles ORDER BY created_at DESC";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    while($row = $result->fetch_assoc()) {
        echo '<div class="card">';
    
        $img_src = !empty($row['image_path']) ? $row['image_path'] : 'https://source.unsplash.com/800x600/?blog,writing';
        echo '<img src="'.$img_src.'" alt="Article Image">';
        
        echo '<div class="card-content">';
        echo '<h3>'.$row['title'].'</h3>';
        echo '<small class="meta">By <b>'.$row['author_name'].'</b> | '.date('F j, Y', strtotime($row['created_at'])).'</small>';
        echo '<p>'.substr($row['content'], 0, 130).'...</p>';
        echo '<a href="article.php?id='.$row['id'].'" class="btn">Read More</a>';
        echo '</div>';
        echo '</div>';
    }
} else {
    echo "<p style='text-align:center; padding: 50px;'>No articles yet. Be the first to write one!</p>";
}
?>

<?php include 'footer.php'; ?>