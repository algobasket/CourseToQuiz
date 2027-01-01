<main class="admin-main" role="main">
<?php if ($section == 'list') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Membership</p>
      <h1>Subscription plan</h1>
      <p class="admin-page-lead">Plans offered on the public membership page.</p>
    </div>
    <a href="<?php echo base_url(); ?>admin/subscription/create_plan" class="btn btn-primary">Create New</a>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <div class="table-responsive">
    <table class="table align-middle">
      <thead>
        <tr>
          <th>#</th>
          <th>Plan name</th>
          <th>Details</th>
          <th>Status</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($list as $key => $item) { ?>
          <tr>
            <td><?php echo $key + 1; ?></td>
            <td><?php echo esc($item['plan_title']); ?></td>
            <td>
              <?php
                $json = json_decode($item['json'] ?? '{}', true) ?: [];
                foreach ($json as $jkey => $j) {
                    if (is_array($j)) {
                        echo esc($jkey) . ': ' . esc(implode(', ', $j)) . '<br>';
                    } else {
                        echo esc($jkey) . ': ' . esc((string) $j) . '<br>';
                    }
                }
              ?>
            </td>
            <td><?php echo esc($item['status_name']); ?></td>
            <td>
              <div class="admin-actions">
                <a href="<?php echo base_url(); ?>admin/subscription/update_plan/<?php echo $item['id']; ?>" class="btn btn-outline-primary btn-sm">Edit</a>
                <a href="<?php echo base_url(); ?>admin/subscription/delete_plan/<?php echo $item['id']; ?>" class="btn btn-outline-danger btn-sm">Delete</a>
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
      <p class="admin-page-kicker">Membership</p>
      <h1>Create plan</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/subscription/plans" class="btn btn-outline-secondary">Back to plans</a>
  </div>
  <?php echo form_open('admin/subscription/create_plan'); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Plan title</label>
      <input type="text" name="plan_title" placeholder="Plan Title" class="form-control" autocomplete="off" required>
    </div>
    <div class="mb-3">
      <label class="form-label">JSON detail</label>
      <textarea class="form-control" style="height:200px" name="json"><?php
        $json = [
            'monthly' => '24',
            'currency' => 'USD',
            'features' => [
                '10 Real Quiz',
                'Unlimited Test Quiz',
                'Preparation Notes',
                'Video Notes',
            ],
        ];
        echo jsonPreetify($json);
      ?></textarea>
    </div>
    <div class="mb-3">
      <label class="form-label">Status</label>
      <select class="form-select" name="status">
        <option value="1">Active</option>
        <option value="0">Disable</option>
      </select>
    </div>
    <div class="admin-form-actions">
      <input type="submit" name="create" value="Create Subscription" class="btn btn-primary">
    </div>
  </div>
  <?php echo form_close(); ?>
<?php } elseif ($section == 'update') { ?>
  <?php foreach ($one as $item) { } ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Membership</p>
      <h1>Update plan</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/subscription/plans" class="btn btn-outline-secondary">Back to plans</a>
  </div>
  <?php echo form_open('admin/subscription/update_plan/' . service('uri')->getSegment(4)); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Plan name</label>
      <input type="text" name="plan_title" value="<?php echo esc($item['plan_title']); ?>" class="form-control">
    </div>
    <div class="mb-3">
      <label class="form-label">JSON detail</label>
      <textarea class="form-control" style="height:200px" name="json"><?php echo esc($item['json']); ?></textarea>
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
