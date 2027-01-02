<main class="admin-main" role="main">
<?php if ($section == 'list') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Catalog</p>
      <h1>Courses</h1>
      <p class="admin-page-lead">Published CourseToQuiz courses and their categories.</p>
    </div>
    <a href="<?php echo base_url(); ?>admin/courses/create_course" class="btn btn-primary">Create New</a>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <div class="table-responsive">
    <table class="table align-middle">
      <thead>
        <tr>
          <th>#</th>
          <th>Course title</th>
          <th>Course name</th>
          <th>Category</th>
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
            <td><?php echo esc($item['course_title']); ?></td>
            <td><?php echo esc($item['course_name']); ?></td>
            <td><?php echo esc($item['category_title']); ?></td>
            <td><?php echo esc($item['created']); ?></td>
            <td><?php echo is_trending($item) ? 'Yes' : 'No'; ?></td>
            <td><span class="admin-status <?php echo getStatusBgClassName($item['status']) === 'bg-success' ? 'admin-status--ok' : (getStatusBgClassName($item['status']) === 'bg-warning' ? 'admin-status--warn' : 'admin-status--bad'); ?>"><?php echo ucfirst(getStatusName($item['status'])); ?></span></td>
            <td>
              <div class="admin-actions">
                <a href="<?php echo base_url(); ?>admin/courses/update_course/<?php echo $item['id']; ?>" class="btn btn-outline-primary btn-sm">Edit</a>
                <a href="<?php echo base_url(); ?>admin/courses/delete/<?php echo $item['id']; ?>" class="btn btn-outline-danger btn-sm">Delete</a>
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
      <h1>Create course</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/courses" class="btn btn-outline-secondary">Back to courses</a>
  </div>
  <?php echo form_open_multipart('admin/courses/create_course'); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Course title</label>
      <input type="text" placeholder="Course Title" name="title" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Course name</label>
      <input type="text" placeholder="Course Name" name="name" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Category</label>
      <select name="category_id" class="form-select">
        <option disabled selected>Select Category</option>
        <?php foreach ($list as $item) { ?>
          <option value="<?php echo $item['id']; ?>"><?php echo esc($item['category_title']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Course image</label>
      <p class="admin-help">Choose an external link, an uploaded image, or Google autoload.</p>
      <input type="text" placeholder="Course Image Thumbnail" name="image_link_external" class="form-control mb-2">
      <input type="file" name="image_link_raw" class="form-control mb-2">
      <label><input type="checkbox" name="image_google_autoload"> Google autoload</label>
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
        <input class="form-check-input" type="checkbox" name="trending" value="1" id="courseTrendingCreate">
        <label class="form-check-label" for="courseTrendingCreate">Trending</label>
      </div>
      <p class="admin-help">Show a Trending ribbon on public cards for this course.</p>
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
      <h1>Update course</h1>
    </div>
    <div class="admin-form-actions">
      <a href="<?php echo base_url(); ?>admin/courses/update_course_detail/<?php echo service('uri')->getSegment(4); ?>/chapter_video" class="btn btn-outline-primary">Update course detail</a>
      <a href="<?php echo base_url(); ?>admin/courses" class="btn btn-outline-secondary">Back to courses</a>
    </div>
  </div>
  <?php echo form_open_multipart('admin/courses/update_course/' . service('uri')->getSegment(4)); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Course title</label>
      <input type="text" value="<?php echo esc($item['course_title']); ?>" class="form-control" name="title">
    </div>
    <div class="mb-3">
      <label class="form-label">Course name</label>
      <input type="text" value="<?php echo esc($item['course_name']); ?>" class="form-control" name="name">
    </div>
    <div class="mb-3">
      <label class="form-label">Category</label>
      <select name="category_id" class="form-select">
        <?php foreach ($list as $item2) { ?>
          <option value="<?php echo $item2['id']; ?>" <?php echo ($item2['id'] == $item['category_id']) ? 'selected' : ''; ?>><?php echo esc($item2['category_title']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Course image</label>
      <img src="<?php echo esc($item['image_link']); ?>" class="thumbnail mb-2" alt="">
      <p class="admin-help">Keep the image fields blank to leave the current thumbnail unchanged.</p>
      <input type="text" placeholder="Course Image Thumbnail" name="image_link_external" class="form-control mb-2">
      <input type="file" name="image_link_raw" class="form-control mb-2">
      <label><input type="checkbox" name="image_google_autoload" <?php echo ($item['is_google_autoload'] == 1) ? 'checked' : ''; ?>> Google autoload</label>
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
        <input class="form-check-input" type="checkbox" name="trending" value="1" id="courseTrendingUpdate" <?php echo is_trending($item) ? 'checked' : ''; ?>>
        <label class="form-check-label" for="courseTrendingUpdate">Trending</label>
      </div>
      <p class="admin-help">Show a Trending ribbon on public cards for this course.</p>
    </div>
    <div class="admin-form-actions">
      <input type="submit" name="update" value="Update" class="btn btn-primary">
    </div>
  </div>
  <?php echo form_close(); ?>
<?php } ?>
</main>
