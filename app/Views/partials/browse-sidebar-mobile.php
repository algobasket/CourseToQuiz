<?php
$offcanvasId = $offcanvasId ?? 'browseSidebarOffcanvas';
$sidebarTitle = ($browseActive ?? 'course') === 'quiz' ? 'Quiz filters' : 'Course categories';
?>
<div class="browse-sidebar-mobile d-lg-none mb-3">
  <button class="btn btn-outline-primary w-100 browse-sidebar-mobile__toggle" type="button"
    data-bs-toggle="offcanvas" data-bs-target="#<?php echo esc($offcanvasId); ?>" aria-controls="<?php echo esc($offcanvasId); ?>">
    <i class="fa fa-th-list" aria-hidden="true"></i> Categories &amp; filters
  </button>
</div>
<div class="offcanvas offcanvas-start browse-sidebar-offcanvas" tabindex="-1" id="<?php echo esc($offcanvasId); ?>"
  aria-labelledby="<?php echo esc($offcanvasId); ?>Label">
  <div class="offcanvas-header">
    <h2 class="offcanvas-title h5" id="<?php echo esc($offcanvasId); ?>Label"><?php echo esc($sidebarTitle); ?></h2>
    <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
  </div>
  <div class="offcanvas-body p-0">
    <div class="browse-sidebar__panel border-0 shadow-none">
      <?php echo view('partials/browse-sidebar-inner', get_defined_vars()); ?>
    </div>
  </div>
</div>