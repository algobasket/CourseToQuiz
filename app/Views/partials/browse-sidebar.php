<?php
$sidebarTitle = ($browseActive ?? 'course') === 'quiz' ? 'Quiz categories' : 'Course categories';
?>
<aside class="browse-sidebar browse-sidebar--desktop">
  <div class="browse-sidebar__panel">
    <h2 class="browse-sidebar__title"><?php echo esc($sidebarTitle); ?></h2>
    <?php echo view('partials/browse-sidebar-inner', get_defined_vars()); ?>
  </div>
</aside>