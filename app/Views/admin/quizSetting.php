<main class="admin-main" role="main">
<?php if ($section == 'list') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Settings</p>
      <h1>Quiz settings</h1>
      <p class="admin-page-lead">Timing and attempt options for quizzes.</p>
    </div>
    <a href="<?php echo base_url(); ?>admin/setting/quiz/create" class="btn btn-primary">Add New Quiz Setting</a>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <div class="table-responsive">
    <table class="table align-middle">
      <thead>
        <tr>
          <th>#</th>
          <th>Setting name</th>
          <th>JSON</th>
          <th>Created / updated</th>
          <th>Status</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <?php if (is_array($list) && count($list) > 0) {
            $i = 1;
            foreach ($list as $r) { ?>
          <tr>
            <td><?php echo $i; ?></td>
            <td><?php echo esc($r['setting_name']); ?></td>
            <td><?php echo esc(substr($r['json_data'], 0, 50)); ?>… <a href="<?php echo base_url(); ?>admin/setting/quiz/view/<?php echo $r['id']; ?>">Show</a></td>
            <td><?php echo esc(date('d, M Y', strtotime($r['created']))); ?><br><?php echo esc(date('d, M Y', strtotime($r['updated']))); ?></td>
            <td><?php echo esc(getStatusName($r['status'])); ?></td>
            <td>
              <div class="admin-actions">
                <a href="<?php echo base_url(); ?>admin/setting/quiz/view/<?php echo $r['id']; ?>" class="btn btn-outline-secondary btn-sm">View</a>
                <a href="<?php echo base_url(); ?>admin/setting/quiz/edit/<?php echo $r['id']; ?>" class="btn btn-outline-primary btn-sm">Edit</a>
                <a href="<?php echo base_url(); ?>admin/setting/quiz/delete/<?php echo $r['id']; ?>" class="btn btn-outline-danger btn-sm">Delete</a>
              </div>
            </td>
          </tr>
        <?php $i++; }
        } else { ?>
          <tr><td colspan="6" class="admin-empty">No quiz settings yet.</td></tr>
        <?php } ?>
      </tbody>
    </table>
  </div>
<?php } elseif ($section == 'create') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Settings</p>
      <h1>Create quiz setting</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/setting/quiz" class="btn btn-outline-secondary">Back</a>
  </div>
  <div class="admin-form-card">
    <?php echo form_open('admin/setting/quiz/create'); ?>
    <div class="mb-3">
      <label class="form-label">Quiz setting name</label>
      <input type="text" class="form-control" placeholder="Enter Quiz Setting Name" name="setting_name">
    </div>
    <div class="mb-3">
      <label class="form-label">JSON</label>
      <?php $array = ['quiz_timeout_in_minute' => '30', 'instant_quiz_result' => '', 'max_free_quiz_per_day_per_user' => '']; ?>
      <textarea class="form-control" name="json_data" style="height:150px"><?php echo json_encode($array, JSON_PRETTY_PRINT); ?></textarea>
    </div>
    <div class="mb-3">
      <label class="form-label">Status</label>
      <select class="form-select" name="status">
        <?php foreach ($status as $s) { ?>
          <option value="<?php echo $s['id']; ?>"><?php echo esc($s['status_name']); ?></option>
        <?php } ?>
      </select>
    </div>
    <input type="submit" class="btn btn-primary" value="Submit" name="create">
    <?php echo form_close(); ?>
  </div>
<?php } elseif ($section == 'edit') { foreach ($one as $r) {} ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Settings</p>
      <h1>Edit quiz setting</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/setting/quiz" class="btn btn-outline-secondary">Back</a>
  </div>
  <div class="admin-form-card">
    <?php echo form_open('admin/setting/quiz/edit/' . service('uri')->getSegment(5)); ?>
    <div class="mb-3">
      <label class="form-label">Quiz setting name</label>
      <input type="text" class="form-control" name="setting_name" value="<?php echo esc($r['setting_name']); ?>">
    </div>
    <div class="mb-3">
      <label class="form-label">JSON</label>
      <textarea class="form-control" name="json_data" style="height:150px"><?php echo esc($r['json_data']); ?></textarea>
    </div>
    <div class="mb-3">
      <label class="form-label">Status</label>
      <select class="form-select" name="status">
        <?php foreach ($status as $s) { ?>
          <option value="<?php echo $s['id']; ?>" <?php echo (($r['status'] ?? '') == $s['id']) ? 'selected' : ''; ?>><?php echo esc($s['status_name']); ?></option>
        <?php } ?>
      </select>
    </div>
    <input type="submit" class="btn btn-primary" value="Submit" name="edit">
    <?php echo form_close(); ?>
  </div>
<?php } elseif ($section == 'view') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Settings</p>
      <h1>Quiz setting detail</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/setting/quiz" class="btn btn-outline-secondary">Back</a>
  </div>
  <div class="admin-form-card">
    <pre class="admin-json"><?php echo esc(json_encode($one[0], JSON_PRETTY_PRINT)); ?></pre>
  </div>
<?php } ?>
</main>
