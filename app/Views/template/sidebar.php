<?php if (in_array(session()->get('rolename'), ['admin'], true)) : ?>
<aside class="admin-sidebar d-none d-md-flex flex-column">
  <?= view('template/admin-nav') ?>
</aside>
<?php endif; ?>
