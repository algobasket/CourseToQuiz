<main class="admin-main" role="main">
<?php if ($section == 'list') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Quiz bank</p>
      <h1>Question bank</h1>
      <p class="admin-page-lead">Practice and graded questions for every course.</p>
    </div>
    <a href="<?php echo base_url(); ?>admin/question/create_question" class="btn btn-primary">Create New</a>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <div class="table-responsive">
    <table class="table align-middle">
      <thead>
        <tr>
          <th>#</th>
          <th>Question</th>
          <th>Category</th>
          <th>Real or test</th>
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
            <td><?php echo esc($item['question_title']); ?></td>
            <td><?php echo esc($item['category_title']); ?></td>
            <td><?php echo ($item['real_or_test'] == 1) ? 'Real' : 'Test'; ?></td>
            <td><?php echo esc($item['created'] ?? ''); ?></td>
            <td><?php echo esc($item['updated'] ?? ''); ?></td>
            <td><span class="admin-status <?php echo getStatusBgClassName($item['status']) === 'bg-success' ? 'admin-status--ok' : (getStatusBgClassName($item['status']) === 'bg-warning' ? 'admin-status--warn' : 'admin-status--bad'); ?>"><?php echo getStatusName($item['status']); ?></span></td>
            <td>
              <div class="admin-actions">
                <a href="<?php echo base_url(); ?>admin/question/update_question/<?php echo $item['id']; ?>" class="btn btn-outline-primary btn-sm">Edit</a>
                <a href="<?php echo base_url(); ?>admin/question/delete/<?php echo $item['id']; ?>" class="btn btn-outline-danger btn-sm">Delete</a>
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
      <h1>Create question</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/question" class="btn btn-outline-secondary">Back to questions</a>
  </div>
  <?php echo form_open('admin/question/create_question'); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Question</label>
      <input type="text" placeholder="Question Title" name="title" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Category</label>
      <select name="category_id" class="form-select">
        <option disabled selected>Select Category</option>
        <?php foreach ($category as $item) { ?>
          <option value="<?php echo $item['id']; ?>"><?php echo esc($item['category_title']); ?></option>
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
    <div class="mb-3">
      <label class="form-label">Level</label>
      <select name="level" class="form-select">
        <option value="easy">Easy</option>
        <option value="medium">Medium</option>
        <option value="hard">Hard</option>
        <option value="complex">Complex</option>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Real or test</label>
      <select class="form-select" name="real_or_test">
        <option value="1">Real Quiz Question</option>
        <option value="0">Practise Quiz Question</option>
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
      <input type="submit" name="create" value="Create Only Question" class="btn btn-primary">
      <input type="submit" name="create_answer" value="Create Question With Answers" class="btn btn-outline-primary">
    </div>
  </div>
  <?php echo form_close(); ?>
<?php } elseif ($section == 'update') { ?>
  <?php foreach ($one as $item) { } ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Quiz bank</p>
      <h1>Update question</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/question" class="btn btn-outline-secondary">Back to questions</a>
  </div>
  <?php echo form_open('admin/question/update_question/' . service('uri')->getSegment(4)); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Question</label>
      <input type="text" name="title" value="<?php echo esc($item['question_title']); ?>" class="form-control">
    </div>
    <div class="mb-3">
      <label class="form-label">Category</label>
      <select name="category_id" class="form-select">
        <option disabled>Select Category</option>
        <?php foreach ($category as $c) { ?>
          <option value="<?php echo $c['id']; ?>" <?php echo ($item['category_id'] == $c['id']) ? 'selected' : ''; ?>><?php echo esc($c['category_title']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Course</label>
      <select name="course_id" class="form-select">
        <option disabled>Select Course</option>
        <?php foreach ($courses as $course) { ?>
          <option value="<?php echo $course['id']; ?>" <?php echo ($item['course_id'] == $course['id']) ? 'selected' : ''; ?>><?php echo esc($course['course_title']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3 form-check">
      <input class="form-check-input" type="checkbox" name="real_or_test" id="real_or_test" <?php echo ($item['real_or_test'] == 1) ? 'checked' : ''; ?>>
      <label class="form-check-label" for="real_or_test">Real quiz question</label>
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
