<?php
$section = $section ?? 'emailForm';
$logoUrl = base_url('assets/img/coursetoquiz-logo.png');
?>
<div class="auth-page">
  <div class="auth-page__scrim" aria-hidden="true"></div>
  <div class="container auth-page__container">
    <div class="auth-card">
      <a class="auth-card__logo-link" href="<?php echo base_url(); ?>">
        <img class="auth-card__logo" src="<?php echo esc($logoUrl); ?>" width="220" height="75" alt="CourseToQuiz">
      </a>

      <?php if ($section === 'emailForm') : ?>
        <h1 class="auth-card__title h4 text-center">Reset your password</h1>
        <p class="auth-card__subtitle text-center">Enter the email on your account to request a password reset.</p>
        <?php echo session()->getFlashdata('alert'); ?>

        <?php echo form_open('auth/forgot', ['class' => 'auth-form']); ?>
          <div class="mb-3">
            <label class="form-label" for="inputEmail">Email address</label>
            <input type="email" name="email" id="inputEmail" class="form-control form-control-lg" placeholder="you@example.com" required autofocus autocomplete="email">
          </div>
          <input class="btn btn-primary btn-lg w-100" type="submit" name="submit" value="Request reset">
        <?php echo form_close(); ?>

        <p class="auth-card__footer text-center mb-0 mt-4">
          Remembered it? <a class="auth-card__link fw-semibold" href="<?php echo base_url(); ?>auth/login">Sign in</a>
        </p>
        <p class="auth-card__footer text-center mb-0 mt-2">
          New here? <a class="auth-card__link fw-semibold" href="<?php echo base_url(); ?>auth/register">Create an account</a>
        </p>
      <?php endif; ?>

      <?php if ($section === 'passwordForm') : ?>
        <h1 class="auth-card__title h4 text-center">Choose a new password</h1>
        <p class="auth-card__subtitle text-center">Use a password you have not used on this site before.</p>
        <?php echo session()->getFlashdata('alert'); ?>

        <?php echo form_open('auth/newPassword/' . service('uri')->getSegment(3) . '/' . service('uri')->getSegment(4), ['class' => 'auth-form']); ?>
          <div class="mb-3">
            <label class="form-label" for="inputNewPassword">New password</label>
            <input type="password" name="newPassword" id="inputNewPassword" class="form-control form-control-lg" required autofocus autocomplete="new-password">
          </div>
          <div class="mb-3">
            <label class="form-label" for="inputRepeatPassword">Confirm password</label>
            <input type="password" name="re-newPassword" id="inputRepeatPassword" class="form-control form-control-lg" required autocomplete="new-password">
          </div>
          <input class="btn btn-primary btn-lg w-100" type="submit" name="submit" value="Update password">
        <?php echo form_close(); ?>

        <p class="auth-card__footer text-center mb-0 mt-4">
          <a class="auth-card__link fw-semibold" href="<?php echo base_url(); ?>auth/login">Back to sign in</a>
        </p>
      <?php endif; ?>

      <?php if ($section === 'invalidLink') : ?>
        <h1 class="auth-card__title h4 text-center">This reset link is not valid</h1>
        <p class="auth-card__subtitle text-center">The link may have expired or already been used. Request a new one to continue.</p>
        <a class="btn btn-primary btn-lg w-100" href="<?php echo base_url(); ?>auth/forgot">Request a new link</a>
        <p class="auth-card__footer text-center mb-0 mt-4">
          <a class="auth-card__link fw-semibold" href="<?php echo base_url(); ?>auth/login">Back to sign in</a>
        </p>
      <?php endif; ?>
    </div>
  </div>
</div>
