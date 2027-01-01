<?php
$browseActive = $browseActive ?? 'course';
$stats = browseCourse();
$currentCategory = (string) (@$_GET['category'] ?? '');
?>
<aside class="browse-sidebar">
  <div class="browse-sidebar__panel">
    <h2 class="browse-sidebar__title">Explore</h2>
  <ul class="list-group list-group-flush browse-sidebar__list">
    <li class="list-group-item browse-sidebar__item<?php echo $browseActive === 'course' && $currentCategory === '' ? ' active' : ''; ?> openMenu"
      data-href="<?php echo base_url(); ?>browse-course">
      <span class="browse-sidebar__label">All courses</span>
      <span class="browse-sidebar__meta"><?php echo (int) $stats['total_course']; ?>+ available</span>
    </li>
    <li class="list-group-item browse-sidebar__item<?php echo $browseActive === 'quiz' ? ' active' : ''; ?> openMenu"
      data-href="<?php echo base_url(); ?>browse-quiz">
      <span class="browse-sidebar__label">Take a quiz</span>
      <span class="browse-sidebar__meta"><?php echo (int) $stats['total_quiz']; ?>+ quizzes</span>
      <span class="badge text-bg-primary rounded-pill"><?php echo (int) $stats['total_quiz']; ?></span>
    </li>
    <?php foreach ($categories as $category) : ?>
      <?php
      $catName = (string) $category['category_name'];
      $isActive = $currentCategory === $catName;
      ?>
    <li class="list-group-item browse-sidebar__item<?php echo $isActive ? ' active' : ''; ?> openMenu"
      data-href="<?php echo base_url(); ?>browse-course/?category=<?php echo esc($catName); ?>">
      <span class="browse-sidebar__label"><?php echo esc($category['category_title']); ?></span>
      <span class="browse-sidebar__meta">
        <span class="badge text-bg-secondary"><?php echo (int) getNoOfQuizInsideCategory($category['id']); ?>+</span> quiz questions
      </span>
      <span class="badge text-bg-info rounded-pill"><?php echo (int) getNoOfCourseInsideCategory($category['id']); ?></span>
    </li>
    <?php endforeach; ?>
  </ul>
  </div>
</aside>