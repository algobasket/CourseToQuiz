<main class="admin-main" role="main">
<?php if ($section == 'list') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Membership</p>
      <h1>Paid subscribers</h1>
      <p class="admin-page-lead">Learners with an active or recorded membership.</p>
    </div>
    <a href="<?php echo base_url(); ?>admin/subscription/paid_subscribers_create" class="btn btn-primary">Create New</a>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <div class="table-responsive">
    <table class="table align-middle">
      <thead>
        <tr>
          <th>#</th>
          <th>User</th>
          <th>Plan</th>
          <th>Start</th>
          <th>Expiry</th>
          <th>Status</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <?php if (empty($list)) { ?>
          <tr><td colspan="7" class="admin-empty">No paid subscribers yet.</td></tr>
        <?php } ?>
        <?php foreach ($list as $key => $item) { ?>
          <tr>
            <td><?php echo $key + 1; ?></td>
            <td><?php echo esc($item['fullName']); ?></td>
            <td><?php echo esc($item['plan_title']); ?></td>
            <td><?php echo esc($item['valid_from']); ?></td>
            <td><?php echo esc($item['valid_upto']); ?></td>
            <td><?php echo esc($item['status_name']); ?></td>
            <td>
              <div class="admin-actions">
                <a href="<?php echo base_url(); ?>admin/subscription/paid_subscribers_update/<?php echo $item['id']; ?>" class="btn btn-outline-primary btn-sm">Edit</a>
                <a href="<?php echo base_url(); ?>admin/subscription/paid_subscribers_delete/<?php echo $item['id']; ?>" class="btn btn-outline-danger btn-sm">Delete</a>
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
      <h1>Create subscriber</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/subscription/paid_subscribers" class="btn btn-outline-secondary">Back to subscribers</a>
  </div>
  <?php echo form_open('admin/subscription/paid_subscribers_create'); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">User</label>
      <select class="form-select" name="user">
        <?php foreach ($user as $u) { ?>
          <option value="<?php echo $u['user_id']; ?>"><?php echo esc($u['fullName'] . '-' . $u['email']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Plan</label>
      <select class="form-select" name="plan">
        <?php foreach ($plan as $p) { ?>
          <option value="<?php echo $p['id']; ?>"><?php echo esc($p['plan_title']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Status</label>
      <select class="form-select" name="status">
        <?php foreach ($status as $s) { ?>
          <option value="<?php echo $s['id']; ?>"><?php echo esc($s['status_name']); ?></option>
        <?php } ?>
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
      <h1>Update subscriber</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/subscription/paid_subscribers" class="btn btn-outline-secondary">Back to subscribers</a>
  </div>
  <?php echo form_open('admin/subscription/paid_subscribers_update/' . service('uri')->getSegment(4)); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">Plan name</label>
      <input type="text" name="plan_title" value="<?php echo esc($item['plan_title'] ?? ''); ?>" class="form-control">
    </div>
    <div class="mb-3">
      <label class="form-label">JSON detail</label>
      <textarea class="form-control" style="height:200px" name="json"><?php echo esc($item['json'] ?? ''); ?></textarea>
    </div>
    <div class="mb-3">
      <label class="form-label">Status</label>
      <select class="form-select" name="status">
        <option value="1" <?php echo (($item['status'] ?? '') == 1) ? 'selected' : ''; ?>>Active</option>
        <option value="0" <?php echo (($item['status'] ?? '') == 0) ? 'selected' : ''; ?>>Disable</option>
      </select>
    </div>
    <div class="admin-form-actions">
      <input type="submit" name="update" value="Update" class="btn btn-primary">
    </div>
  </div>
  <?php echo form_close(); ?>
<?php } ?>
</main>
