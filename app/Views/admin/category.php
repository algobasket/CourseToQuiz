<main class="admin-main" role="main">
<?php if ($section == 'list') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Catalog</p>
      <h1>Category</h1>
      <p class="admin-page-lead">Course categories used across browse and quiz pages.</p>
    </div>
    <a href="<?php echo base_url(); ?>admin/category/create_category" class="btn btn-primary">Create New</a>
  </div>
  <div class="table-responsive">
    <table class="table align-middle">
      <thead>
        <tr>
          <th>#</th>
          <th>Category title</th>
          <th>Category name</th>
          <th>Parent id</th>
          <th>Created</th>
          <th>Trending</th>
          <th>Status</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <?php $i = 1; foreach ($list as $item) { ?>
          <tr>
            <td><?php echo $i; ?></td>
            <td><?php echo esc($item['category_title']); ?></td>
            <td><?php echo esc($item['category_name']); ?></td>
            <td><?php echo esc($item['parent_id']); ?></td>
            <td><?php echo esc($item['created']); ?></td>
            <td><?php echo is_trending($item) ? 'Yes' : 'No'; ?></td>
            <td><span class="admin-status <?php echo getStatusBgClassName($item['status']) === 'bg-success' ? 'admin-status--ok' : (getStatusBgClassName($item['status']) === 'bg-warning' ? 'admin-status--warn' : 'admin-status--bad'); ?>"><?php echo ucfirst(getStatusName($item['status'])); ?></span></td>
            <td>
              <div class="admin-actions">
                <a href="<?php echo base_url(); ?>admin/category/update_category/<?php echo $item['id']; ?>" class="btn btn-outline-primary btn-sm">Edit</a>
                <a href="<?php echo base_url(); ?>admin/category/delete/<?php echo $item['id']; ?>" class="btn btn-outline-danger btn-sm">Delete</a>
              </div>
            </td>
          </tr>
        <?php $i++; } ?>
      </tbody>
    </table>
  </div>
<?php } elseif ($section == 'create') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Catalog</p>
      <h1>Create category</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/category" class="btn btn-outline-secondary">Back to categories</a>
  </div>
  <?php echo form_open('admin/category/create_category'); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Category title</label>
      <input type="text" placeholder="Category Title" name="title" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Category name</label>
      <input type="text" placeholder="Category Name" name="name" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Parent id</label>
      <select name="parent_id" class="form-select">
        <option disabled selected>Select Parent ID</option>
        <option value="0">0</option>
        <?php foreach ($list as $item) { ?>
          <option value="<?php echo $item['id']; ?>"><?php echo esc($item['category_title']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Status</label>
      <select class="form-select" name="status">
        <option value="1">Active</option>
        <option value="0">Disable</option>
      </select>
    </div>
    <div class="mb-3">
      <div class="form-check">
        <input class="form-check-input" type="checkbox" name="trending" value="1" id="categoryTrendingCreate">
        <label class="form-check-label" for="categoryTrendingCreate">Trending</label>
      </div>
      <p class="admin-help">Show a Trending ribbon on public cards for this category.</p>
    </div>
    <div class="admin-form-actions">
      <input type="submit" name="create" value="Create" class="btn btn-primary">
    </div>
  </div>
  <?php echo form_close(); ?>
<?php } elseif ($section == 'update') { ?>
  <?php foreach ($one as $item) { } ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Catalog</p>
      <h1>Update category</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/category" class="btn btn-outline-secondary">Back to categories</a>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <?php echo form_open('admin/category/update_category/' . service('uri')->getSegment(4)); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Category title</label>
      <input type="text" name="title" value="<?php echo esc($item['category_title']); ?>" class="form-control">
    </div>
    <div class="mb-3">
      <label class="form-label">Category name</label>
      <input type="text" name="name" value="<?php echo esc($item['category_name']); ?>" class="form-control">
    </div>
    <div class="mb-3">
      <label class="form-label">Parent id</label>
      <select name="parent_id" class="form-select">
        <option value="0" <?php echo ((string) $item['parent_id'] === '0') ? 'selected' : ''; ?>>0</option>
        <?php foreach ($list as $parent) { ?>
          <option value="<?php echo $parent['id']; ?>" <?php echo ((string) $item['parent_id'] === (string) $parent['id']) ? 'selected' : ''; ?>><?php echo esc($parent['category_title']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Status</label>
      <select class="form-select" name="status">
        <option value="1" <?php echo ($item['status'] == 1) ? 'selected' : ''; ?>>Active</option>
        <option value="0" <?php echo ($item['status'] == 0) ? 'selected' : ''; ?>>Disable</option>
      </select>
    </div>
    <div class="mb-3">
      <div class="form-check">
        <input class="form-check-input" type="checkbox" name="trending" value="1" id="categoryTrendingUpdate" <?php echo is_trending($item) ? 'checked' : ''; ?>>
        <label class="form-check-label" for="categoryTrendingUpdate">Trending</label>
      </div>
      <p class="admin-help">Show a Trending ribbon on public cards for this category.</p>
    </div>
    <div class="admin-form-actions">
      <input type="submit" name="update" value="Update" class="btn btn-primary">
    </div>
  </div>
  <?php echo form_close(); ?>
<?php } ?>
</main>
