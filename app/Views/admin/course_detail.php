<?php foreach ($one as $r) {} ?>
<main class="admin-main" role="main">
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Catalog</p>
      <h1><?php echo esc($r['course_title']); ?></h1>
      <p class="admin-page-lead">Chapters and videos for this course.</p>
    </div>
    <div class="admin-form-actions">
      <a href="<?php echo base_url(); ?>admin/courses/update_course_detail/<?php echo service('uri')->getSegment(4); ?>/add_chapter" class="btn btn-primary"><i class="fa fa-plus"></i> Add chapter</a>
      <a href="<?php echo base_url(); ?>admin/courses/update_course_detail/<?php echo service('uri')->getSegment(4); ?>/add_video" class="btn btn-outline-primary"><i class="fa fa-play"></i> Add video</a>
    </div>
  </div>
  <?php echo session()->getFlashdata('alert'); ?>

  <?php if ($section == 'chapter_video') : ?>
    <div class="table-responsive mb-3">
      <table class="table align-middle">
        <thead>
          <tr>
            <th>Chapter title</th>
            <th>Description</th>
            <th>Attachment</th>
            <th>Updated</th>
            <th>Status</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <?php if (empty($chapters)) { ?>
            <tr><td colspan="6" class="admin-empty">No chapters published yet.</td></tr>
          <?php } ?>
          <?php foreach ($chapters as $chapter) { ?>
            <tr>
              <td><?php echo esc($chapter['chapter_title']); ?></td>
              <td><?php echo esc($chapter['description']); ?></td>
              <td><?php echo esc($chapter['attachments']); ?></td>
              <td><?php echo esc($chapter['updated']); ?></td>
              <td class="<?php echo getStatusBgClassName($chapter['status']); ?>"><?php echo getStatusName($chapter['status']); ?></td>
              <td>
                <div class="admin-actions">
                  <a href="<?php echo base_url(); ?>admin/courses/update_course_detail/<?php echo service('uri')->getSegment(4); ?>/edit_chapter/<?php echo $chapter['id']; ?>" class="btn btn-outline-primary btn-sm">Edit</a>
                  <a href="javascript:void(0)" class="btn btn-outline-danger btn-sm chapterDelete" data-delete="<?php echo base_url(); ?>admin/courses/update_course_detail/<?php echo service('uri')->getSegment(4); ?>/delete_chapter/<?php echo $chapter['id']; ?>">Delete</a>
                </div>
              </td>
            </tr>
          <?php } ?>
        </tbody>
      </table>
    </div>
    <div class="table-responsive">
      <table class="table align-middle">
        <thead>
          <tr>
            <th>Video title</th>
            <th>File name</th>
            <th>External link</th>
            <th>Updated</th>
            <th>Status</th>
          </tr>
        </thead>
        <tbody>
          <?php if (empty($videos)) { ?>
            <tr><td colspan="5" class="admin-empty">No videos published yet.</td></tr>
          <?php } ?>
          <?php foreach ($videos as $video) { ?>
            <tr>
              <td><?php echo esc($video['video_title']); ?></td>
              <td><?php echo esc($video['file_name']); ?></td>
              <td><?php echo esc($video['external_link']); ?></td>
              <td><?php echo esc($video['updated']); ?></td>
              <td class="<?php echo getStatusBgClassName($video['status']); ?>"><?php echo getStatusName($video['status']); ?></td>
            </tr>
          <?php } ?>
        </tbody>
      </table>
    </div>
  <?php endif; ?>

  <?php if ($section == 'edit_chapter') : ?>
    <?php echo form_open_multipart('admin/courses/update_course_detail/' . service('uri')->getSegment(4) . '/edit_chapter/' . service('uri')->getSegment(4)); ?>
    <?php foreach ($chapters as $chapter) {} ?>
    <div class="admin-form-card">
      <div class="mb-3">
        <label class="form-label">Chapter title</label>
        <input type="text" class="form-control" value="<?php echo esc($chapter['chapter_title']); ?>" name="title" required>
      </div>
      <div class="mb-3">
        <label class="form-label">Chapter description</label>
        <textarea class="form-control" style="height:220px" name="description" required><?php echo esc($chapter['description']); ?></textarea>
      </div>
      <?php if ($chapter['attachments']) { ?>
        <div class="mb-3">
          <label class="form-label">Chapter attachment</label>
          <p class="admin-help">Recent file: <?php echo esc($chapter['attachments']); ?></p>
          <input type="file" name="attachment" class="form-control">
        </div>
      <?php } ?>
      <div class="mb-3">
        <label class="form-label">Status</label>
        <select class="form-select" name="status">
          <option value="1">Active</option>
          <option value="0">Inactive</option>
        </select>
      </div>
      <input type="submit" name="edit_chapter" value="Edit Chapter" class="btn btn-primary">
    </div>
    <?php echo form_close(); ?>
  <?php endif; ?>

  <?php if ($section == 'add_chapter') : ?>
    <?php echo form_open_multipart('admin/courses/update_course_detail/' . service('uri')->getSegment(4) . '/add_chapter'); ?>
    <div class="admin-form-card">
      <div class="mb-3">
        <label class="form-label">Chapter title</label>
        <input type="text" class="form-control" name="title" required>
      </div>
      <div class="mb-3">
        <label class="form-label">Chapter description</label>
        <textarea class="form-control" style="height:220px" name="description" required></textarea>
      </div>
      <div class="mb-3">
        <label class="form-label">Chapter attachment</label>
        <input type="file" name="attachment" class="form-control">
      </div>
      <div class="mb-3">
        <label class="form-label">Status</label>
        <select class="form-select" name="status">
          <option value="1">Active</option>
          <option value="0">Inactive</option>
        </select>
      </div>
      <input type="submit" name="edit" value="create chapter" class="btn btn-primary">
    </div>
    <?php echo form_close(); ?>
  <?php endif; ?>

  <?php if ($section == 'add_video') : ?>
    <?php echo form_open_multipart('admin/courses/update_course_detail/' . service('uri')->getSegment(4) . '/add_video'); ?>
    <div class="admin-form-card">
      <div class="mb-3">
        <label class="form-label">Video title</label>
        <input type="text" class="form-control" name="title" required>
      </div>
      <div class="mb-3">
        <label class="form-label">Video upload</label>
        <input type="file" name="video_file" class="form-control">
      </div>
      <div class="mb-3">
        <label class="form-label">External video link</label>
        <input type="text" name="video_link_ex" class="form-control" placeholder="External Video Link">
      </div>
      <div class="mb-3">
        <label class="form-label">Status</label>
        <select class="form-select" name="status">
          <option value="1">Active</option>
          <option value="0">Inactive</option>
        </select>
      </div>
      <input type="submit" name="video_upload" value="Upload video" class="btn btn-primary">
    </div>
    <?php echo form_close(); ?>
  <?php endif; ?>
</main>
<div class="modal chapterDeletePop" tabindex="-1" role="dialog">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Delete Confirmation</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <p>Do you want to remove this chapter?</p>
      </div>
      <div class="modal-footer">
        <a href="#" class="btn btn-primary modalDeleteLink">Confirm Delete</a>
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
      </div>
    </div>
  </div>
</div>
