<main class="admin-main" role="main">
<?php if ($section == 'list') { ?>
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Accounts</p>
      <h1>Users</h1>
      <p class="admin-page-lead">Learner and admin accounts.</p>
    </div>
    <a href="<?php echo base_url(); ?>admin/user/create_user" class="btn btn-primary">Create New</a>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <div class="table-responsive">
    <table class="table align-middle">
      <thead>
        <tr>
          <th>#</th>
          <th>Name</th>
          <th>Email</th>
          <th>Username</th>
          <th>Role</th>
          <th>Created</th>
          <th>Updated</th>
          <th>Status</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($list as $key => $item) { ?>
          <tr>
            <td><?php echo esc($key); ?></td>
            <td><?php echo esc($item['first_name'] . ' ' . $item['last_name']); ?></td>
            <td><?php echo esc($item['email']); ?></td>
            <td><?php echo esc($item['username']); ?></td>
            <td><?php echo esc($item['rolename']); ?></td>
            <td><?php echo esc($item['created']); ?></td>
            <td><?php echo esc($item['updated']); ?></td>
            <td><span class="admin-status <?php echo getStatusBgClassName($item['status']) === 'bg-success' ? 'admin-status--ok' : (getStatusBgClassName($item['status']) === 'bg-warning' ? 'admin-status--warn' : 'admin-status--bad'); ?>"><?php echo ucfirst(getStatusName($item['status'])); ?></span></td>
            <td>
              <div class="admin-actions">
                <a href="<?php echo base_url(); ?>admin/user/update_user/<?php echo $item['id']; ?>" class="btn btn-outline-primary btn-sm">Edit</a>
                <a href="<?php echo base_url(); ?>admin/user/delete/<?php echo $item['id']; ?>" class="btn btn-outline-danger btn-sm">Delete</a>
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
      <p class="admin-page-kicker">Accounts</p>
      <h1>Create user</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/user" class="btn btn-outline-secondary">Back to users</a>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>
  <?php echo form_open('admin/user/create_user'); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">First name</label>
      <input type="text" oninvalid="this.setCustomValidity('Please Enter Your First Name')" oninput="setCustomValidity('')" placeholder="First Name" name="first_name" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Last name</label>
      <input type="text" oninvalid="this.setCustomValidity('Please Enter Your Last Name')" oninput="setCustomValidity('')" placeholder="Last Name" name="last_name" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Email</label>
      <input type="text" oninvalid="this.setCustomValidity('Please Enter Your Valid Email')" oninput="setCustomValidity('')" placeholder="Email" name="email" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Password</label>
      <input type="text" oninvalid="this.setCustomValidity('Please Enter Your Password')" oninput="setCustomValidity('')" placeholder="Password" name="password" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Username</label>
      <input type="text" oninvalid="this.setCustomValidity('Please Enter Your Username')" placeholder="Username" name="username" class="form-control">
    </div>
    <div class="mb-3">
      <label class="form-label">Role</label>
      <select class="form-select" name="rolename">
        <option value="customer">Customer</option>
        <option value="admin">Admin</option>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Status</label>
      <select class="form-select" name="status">
        <option value="1">Active</option>
        <option value="0">Disable</option>
      </select>
    </div>
    <div class="mb-3 form-check">
      <input class="form-check-input" type="checkbox" name="send_email" id="send_email" checked>
      <label class="form-check-label" for="send_email">Send email</label>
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
      <p class="admin-page-kicker">Accounts</p>
      <h1>Update user</h1>
    </div>
    <a href="<?php echo base_url(); ?>admin/user" class="btn btn-outline-secondary">Back to users</a>
  </div>
  <?php echo form_open('admin/user/update_user/' . service('uri')->getSegment(4)); ?>
  <div class="admin-form-card">
    <div class="mb-3">
      <label class="form-label">First name</label>
      <input type="text" value="<?php echo esc($item['first_name']); ?>" oninvalid="this.setCustomValidity('Please Enter Your First Name')" oninput="setCustomValidity('')" placeholder="First Name" name="first_name" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Last name</label>
      <input type="text" value="<?php echo esc($item['last_name']); ?>" oninvalid="this.setCustomValidity('Please Enter Your Last Name')" oninput="setCustomValidity('')" placeholder="Last Name" name="last_name" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Email</label>
      <input type="text" value="<?php echo esc($item['email']); ?>" oninvalid="this.setCustomValidity('Please Enter Your Valid Email')" oninput="setCustomValidity('')" placeholder="Email" name="email" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Password</label>
      <input type="text" value="<?php echo esc($item['password']); ?>" oninvalid="this.setCustomValidity('Please Enter Your Password')" oninput="setCustomValidity('')" placeholder="Password" name="password" class="form-control" required>
    </div>
    <div class="mb-3">
      <label class="form-label">Username</label>
      <input type="text" value="<?php echo esc($item['username']); ?>" oninvalid="this.setCustomValidity('Please Enter Your Username')" placeholder="Username" name="username" class="form-control">
    </div>
    <div class="mb-3">
      <label class="form-label">Role</label>
      <select class="form-select" name="rolename">
        <option value="customer" <?php echo ($item['rolename'] == 'customer') ? 'selected' : ''; ?>>Customer</option>
        <option value="admin" <?php echo ($item['rolename'] == 'admin') ? 'selected' : ''; ?>>Admin</option>
      </select>
    </div>
    <div class="mb-3">
      <label class="form-label">Status</label>
      <select class="form-select" name="status">
        <?php foreach ($status as $s) : ?>
          <option value="<?php echo $s['id']; ?>" <?php echo ($item['status'] == $s['id']) ? 'selected' : ''; ?>><?php echo esc($s['status_name']); ?></option>
        <?php endforeach; ?>
      </select>
    </div>
    <div class="mb-3 form-check">
      <input class="form-check-input" type="checkbox" name="send_email" id="send_email_update" checked>
      <label class="form-check-label" for="send_email_update">Send email</label>
    </div>
    <div class="admin-form-actions">
      <input type="submit" name="update" value="Update" class="btn btn-primary">
    </div>
  </div>
  <?php echo form_close(); ?>
<?php } ?>
</main>
