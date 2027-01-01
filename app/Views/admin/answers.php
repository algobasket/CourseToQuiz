<main class="admin-main" role="main">
<?php if ($section == 'list') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Quiz bank</p>
      <h1>Options</h1>
      <p class="admin-page-lead">Answer choices attached to CourseToQuiz questions.</p>
    </div>
    <a href="<?php echo base_url(); ?>admin/answer/create_answer" class="btn btn-primary">Create New</a>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <div class="table-responsive">
    <table class="table align-middle">
      <thead>
        <tr>
          <th>#</th>
          <th>Answer option</th>
          <th>Correct</th>
          <th>Question</th>
          <th>Created</th>
          <th>Updated</th>
          <th>Status</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <?php $i = 1; foreach ($list as $item) { ?>
          <tr>
            <td><?php echo $i; ?></td>
            <td><?php echo esc($item['option_title']); ?></td>
            <td><span class="admin-status <?php echo ($item['is_answer'] == 1) ? 'admin-status--ok' : 'admin-status--bad'; ?>"><?php echo ($item['is_answer'] == 1) ? 'Yes' : 'No'; ?></span></td>
            <td><?php echo esc($item['question_title']); ?></td>
            <td><?php echo esc($item['created'] ?? ''); ?></td>
            <td><?php echo esc($item['updated'] ?? ''); ?></td>
            <td><span class="admin-status <?php echo getStatusBgClassName($item['status']) === 'bg-success' ? 'admin-status--ok' : (getStatusBgClassName($item['status']) === 'bg-warning' ? 'admin-status--warn' : 'admin-status--bad'); ?>"><?php echo ucfirst(getStatusName($item['status'])); ?></span></td>
            <td>
              <div class="admin-actions">
                <a href="<?php echo base_url(); ?>admin/answer/update_answer/<?php echo $item['id']; ?>" class="btn btn-outline-primary btn-sm">Edit</a>
                <a href="<?php echo base_url(); ?>admin/answer/delete/<?php echo $item['id']; ?>" class="btn btn-outline-danger btn-sm">Delete</a>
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
      <p class="admin-page-kicker">Quiz bank</p>
      <h1>Create answer</h1>
      <p class="admin-page-lead">Add an option for an existing question.</p>
    </div>
    <a href="<?php echo base_url(); ?>admin/answer" class="btn btn-outline-secondary">Back to options</a>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <?php echo form_open('admin/answer/create_answer'); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Question</label>
      <select name="question_id" class="form-select">
        <option disabled selected>Select Question</option>
        <?php foreach ($question as $q) { ?>
          <option value="<?php echo $q['id']; ?>"><?php echo esc($q['question_title']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Category</label>
      <select name="category_id" class="form-select">
        <option disabled selected>Select Category</option>
        <?php foreach ($category as $c) { ?>
          <option value="<?php echo $c['id']; ?>"><?php echo esc($c['category_title']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Course</label>
      <select name="course_id" class="form-select">
        <option disabled selected>Select Course</option>
        <?php foreach ($courses as $course) { ?>
          <option value="<?php echo $course['id']; ?>"><?php echo esc($course['course_title']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Answer</label>
      <textarea class="form-control" name="answer"></textarea>
      <div class="mt-2">
        <label class="me-3"><input type="radio" name="option_type" value="random" checked> Random options</label>
        <label><input type="radio" name="option_type" value="specific"> Specific options</label>
      </div>
    </div>
    <div class="mb-3 form-check">
      <input class="form-check-input" type="checkbox" name="is_answer" id="is_answer">
      <label class="form-check-label" for="is_answer">This answer is correct</label>
    </div>
    <div class="mb-3">
      <label class="form-label">Status</label>
      <select class="form-select" name="status">
        <option value="1">Active</option>
        <option value="0">Disable</option>
      </select>
    </div>
    <div class="admin-form-actions">
      <input type="submit" name="create_answer" value="Create Answer Option" class="btn btn-primary">
    </div>
  </div>
  <?php echo form_close(); ?>
<?php } elseif ($section == 'update') { ?>
  <?php foreach ($one as $item) { } ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Quiz bank</p>
      <h1>Update answer</h1>
      <p class="admin-page-lead"><?php echo esc($item['question_title'] ?? ''); ?></p>
    </div>
    <a href="<?php echo base_url(); ?>admin/answer" class="btn btn-outline-secondary">Back to options</a>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <?php echo form_open('admin/answer/update_answer/' . service('uri')->getSegment(4)); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Question</label>
      <p class="mb-0"><?php echo esc($item['question_title']); ?></p>
    </div>
    <div class="mb-3">
      <label class="form-label">Option title</label>
      <input type="text" name="title" value="<?php echo esc($item['option_title']); ?>" class="form-control">
    </div>
    <div class="mb-3 form-check">
      <input class="form-check-input" type="checkbox" name="is_answer" id="is_answer" <?php echo ($item['is_answer'] == 1) ? 'checked' : ''; ?>>
      <label class="form-check-label" for="is_answer">This answer is correct</label>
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
</main>
