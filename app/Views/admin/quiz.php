<main class="admin-main" role="main">
<?php if ($section == 'list') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Assessment</p>
      <h1>Quiz</h1>
      <p class="admin-page-lead">Quiz records linked to each course.</p>
    </div>
    <a href="<?php echo base_url(); ?>admin/quiz/create_quiz" class="btn btn-primary">Create New</a>
  </div>
  <div class="table-responsive">
    <table class="table align-middle">
      <thead>
        <tr>
          <th>#</th>
          <th>Quiz title</th>
          <th>Quiz name</th>
          <th>Course</th>
          <th>Created</th>
          <th>Status</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($list as $key => $item) { ?>
          <tr>
            <td><?php echo $key; ?></td>
            <td><?php echo esc($item['quiz_title']); ?></td>
            <td><?php echo esc($item['quiz_name']); ?></td>
            <td><?php echo esc($item['course_name']); ?></td>
            <td><?php echo esc($item['created']); ?></td>
            <td><?php echo esc($item['status']); ?></td>
            <td>
              <div class="admin-actions">
                <a href="<?php echo base_url(); ?>admin/quiz/update_quiz/<?php echo $item['id']; ?>" class="btn btn-outline-primary btn-sm">Edit</a>
                <a href="<?php echo base_url(); ?>admin/quiz/delete/<?php echo $item['id']; ?>" class="btn btn-outline-danger btn-sm">Delete</a>
              </div>
            </td>
          </tr>
        <?php } ?>
      </tbody>
    </table>
  </div>
<?php } elseif ($section == 'create') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Assessment</p>
      <h1>Create quiz</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/quiz" class="btn btn-outline-secondary">Back to quizzes</a>
  </div>
  <?php echo form_open('admin/quiz/create_quiz'); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Quiz title</label>
      <input type="text" placeholder="Quiz Title" name="title" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Quiz name</label>
      <input type="text" placeholder="Quiz Name" name="name" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">For course</label>
      <select name="parent_id" class="form-select">
        <option disabled selected>Select Course</option>
        <?php foreach ($list as $item) { ?>
          <option value="<?php echo $item['id']; ?>"><?php echo esc($item['course_title']); ?></option>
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
    <div class="admin-form-actions">
      <input type="submit" name="create" value="Create" class="btn btn-primary">
    </div>
  </div>
  <?php echo form_close(); ?>
<?php } elseif ($section == 'update') { ?>
  <?php if (empty($one)) { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Assessment</p>
      <h1>Quiz not found</h1>
      <p class="admin-page-lead">That quiz record is not in the current list.</p>
    </div>
    <a href="<?php echo base_url(); ?>admin/quiz" class="btn btn-outline-secondary">Back to quizzes</a>
  </div>
  <?php } else { ?>
  <?php foreach ($one as $item) { } ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Assessment</p>
      <h1>Update quiz</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/quiz" class="btn btn-outline-secondary">Back to quizzes</a>
  </div>
  <?php echo form_open('admin/quiz/update_quiz/' . service('uri')->getSegment(4)); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Quiz title</label>
      <input type="text" name="title" value="<?php echo esc($item['quiz_title']); ?>" class="form-control">
    </div>
    <div class="mb-3">
      <label class="form-label">Quiz name</label>
      <input type="text" name="name" value="<?php echo esc($item['quiz_name']); ?>" class="form-control">
    </div>
    <div class="mb-3">
      <label class="form-label">Course</label>
      <select name="course_id" class="form-select">
        <?php foreach ($list as $course) { ?>
          <option value="<?php echo $course['id']; ?>" <?php echo (($item['course_id'] ?? '') == $course['id']) ? 'selected' : ''; ?>><?php echo esc($course['course_title']); ?></option>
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
    <div class="admin-form-actions">
      <input type="submit" name="update" value="Update" class="btn btn-primary">
    </div>
  </div>
  <?php echo form_close(); ?>
  <?php } ?>
<?php } ?>
</main>
