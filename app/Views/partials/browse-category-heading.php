<?php
$allLabel = $allLabel ?? 'All courses';
$selectedCategory = trim((string) ($_GET['category'] ?? ''));
$browseHeading = $allLabel;

if ($selectedCategory !== '') {
    foreach (($categories ?? []) as $category) {
        if ((string) ($category['category_name'] ?? '') !== $selectedCategory) {
            continue;
        }
        $title = trim((string) ($category['category_title'] ?? ''));
        if ($title !== '') {
            $browseHeading = $title;
        }
        break;
    }
}
?>
<h1 class="browse-heading"><?php echo esc($browseHeading); ?></h1>
