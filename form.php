<?php include 'header.php'; 

$msg = "";
if (isset($_POST['submit'])) {
    $title = $conn->real_escape_string($_POST['title']);
    $author = $conn->real_escape_string($_POST['author']);
    $content = $conn->real_escape_string($_POST['content']);
    $image = $_FILES['image']['name'];
    
    $target = "uploads/" . basename($image);
    $image_path_to_db = !empty($image) ? $target : "";

    $uploadOk = 1;
    if(!empty($image)) {
        if (!move_uploaded_file($_FILES['image']['tmp_name'], $target)) {
            $uploadOk = 0;
            $msg = "<p style='color:red;'>Image upload failed!</p>";
        }
    }

    if($uploadOk) {
        $sql = "INSERT INTO articles (title, author_name, content, image_path) VALUES ('$title', '$author', '$content', '$image_path_to_db')";
        if ($conn->query($sql) === TRUE) {
            $msg = "<div style='background:#d4edda; color:#155724; padding:15px; border-radius:5px; margin-bottom:20px;'>Article Published Successfully! <a href='index.php'>View it now.</a></div>";
        } else {
            $msg = "<p style='color:red;'>Database Error: " . $conn->error . "</p>";
        }
    }
}
?>

<h2 style="color: var(--primary-color); text-align: center;">Publish Your Story</h2>
<p style="text-align: center; color: #777;">Share your thoughts with others.</p>
<?php echo $msg; ?>

<div style="max-width: 700px; margin: auto;">
<form action="form.php" method="POST" enctype="multipart/form-data">
    <label style="font-weight: bold;">Article Title</label>
    <input type="text" name="title" required placeholder="Ex: Risk of AI">

    <label style="font-weight: bold;">Your Name</label>
    <input type="text" name="author" required placeholder="Ex: Chiran Randika">

    <label style="font-weight: bold;">Upload a Cover Photo (Optional)</label>
    <input type="file" name="image" style="padding: 10px; background: #f9f9f9;">

    <label style="font-weight: bold;">Content</label>
    <textarea name="content" rows="12" required placeholder="Write your full article here..."></textarea>

    <button type="submit" name="submit" class="btn" style="width: 100%; font-size: 1.1em;">Publish Article</button>
</form>
</div>

<?php include 'footer.php'; ?>