<main class="admin-main" role="main">
<?php if ($section == 'list') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Billing</p>
      <h1>Payments</h1>
      <p class="admin-page-lead">Recent payment and membership records.</p>
    </div>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <div class="table-responsive">
    <table class="table align-middle">
      <thead>
        <tr>
          <th>#</th>
          <th>User</th>
          <th>Amount</th>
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
            <td><?php echo esc($r['fullName'] ?? ''); ?></td>
            <td><?php echo esc($r['amount'] ?? ''); ?></td>
            <td><?php echo esc($r['status_name'] ?? (function_exists('getStatusName') ? getStatusName($r['status'] ?? 0) : ($r['status'] ?? ''))); ?></td>
            <td>
              <div class="admin-actions">
                <a href="<?php echo base_url(); ?>admin/payment/view/<?php echo $r['id']; ?>" class="btn btn-outline-secondary btn-sm">View</a>
                <a href="<?php echo base_url(); ?>admin/payment/edit/<?php echo $r['id']; ?>" class="btn btn-outline-primary btn-sm">Edit</a>
                <a href="<?php echo base_url(); ?>admin/payment/delete/<?php echo $r['id']; ?>" class="btn btn-outline-danger btn-sm">Delete</a>
              </div>
            </td>
          </tr>
        <?php $i++; }
        } else { ?>
          <tr><td colspan="5" class="admin-empty">No payment records yet.</td></tr>
        <?php } ?>
      </tbody>
    </table>
  </div>
<?php } elseif ($section == 'create') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Billing</p>
      <h1>Create payment API</h1>
    </div>
  </div>
  <div class="admin-form-card">
    <?php echo form_open('admin/setting/payment/create'); ?>
    <div class="mb-3">
      <label class="form-label">Gateway name</label>
      <input type="text" class="form-control" placeholder="Enter Gateway Name" name="gateway">
    </div>
    <div class="mb-3">
      <label class="form-label">JSON</label>
      <?php $array = ['api_key' => '', 'api_secret' => '', 'api_client' => '', 'api_user' => '', 'api_pass' => '']; ?>
      <textarea class="form-control" name="json_data"><?php echo json_encode($array, true); ?></textarea>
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
<?php } elseif ($section == 'edit') { ?>
  <?php if (empty($one)) { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Billing</p>
      <h1>Payment not found</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/payment" class="btn btn-outline-secondary">Back to payments</a>
  </div>
  <?php } else { foreach ($one as $r) {} ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Billing</p>
      <h1>Edit payment</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/payment" class="btn btn-outline-secondary">Back to payments</a>
  </div>
  <div class="admin-form-card">
    <?php echo form_open('admin/payment/edit/' . service('uri')->getSegment(4)); ?>
    <div class="mb-3">
      <label class="form-label">User</label>
      <select class="form-select" name="user_id">
        <?php foreach ($user as $u) { ?>
          <option value="<?php echo $u['user_id']; ?>" <?php echo ((string) ($r['user_id'] ?? '') === (string) $u['user_id']) ? 'selected' : ''; ?>><?php echo esc($u['fullName'] . '-' . $u['email']); ?></option>
        <?php } ?>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Amount</label>
      <input type="text" class="form-control" name="amount" value="<?php echo esc($r['amount'] ?? ''); ?>">
    </div>
    <div class="mb-3">
      <label class="form-label">Status</label>
      <select class="form-select" name="status">
        <?php foreach ($status as $s) { ?>
          <option value="<?php echo $s['id']; ?>" <?php echo ((string) ($r['status'] ?? '') === (string) $s['id']) ? 'selected' : ''; ?>><?php echo esc($s['status_name']); ?></option>
        <?php } ?>
      </select>
    </div>
    <input type="submit" class="btn btn-primary" value="Update payment" name="edit">
    <?php echo form_close(); ?>
  </div>
  <?php } ?>
<?php } elseif ($section == 'view') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Billing</p>
      <h1>Payment detail</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/payment" class="btn btn-outline-secondary">Back to payments</a>
  </div>
  <?php if (empty($one)) { ?>
    <p class="admin-page-lead">That payment record is not in the catalog.</p>
  <?php } else { ?>
  <div class="admin-form-card">
    <pre class="admin-json"><?php echo esc(json_encode($one[0], JSON_PRETTY_PRINT)); ?></pre>
  </div>
  <?php } ?>
<?php } ?>
</main>
