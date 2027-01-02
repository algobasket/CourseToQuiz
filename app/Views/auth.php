<?php
$segment = service('uri')->getSegment(2);
$isLogin = $segment === 'login';
$isRegister = $segment === 'register';
if (! $isLogin && ! $isRegister) {
    return;
}
$logoUrl = base_url('assets/img/coursetoquiz-logo.png');
$googleFrom = $isRegister ? 'register' : 'login';
$googleLabel = $isRegister ? 'Sign up with Google' : 'Sign in with Google';
$googleHref = base_url('auth/google') . '?from=' . $googleFrom;
?>
<div class="auth-page">
  <div class="auth-page__scrim" aria-hidden="true"></div>
  <div class="container auth-page__container">
    <div class="auth-card">
      <a class="auth-card__logo-link" href="<?php echo base_url(); ?>">
        <img class="auth-card__logo" src="<?php echo esc($logoUrl); ?>" width="148" height="50" alt="CourseToQuiz">
      </a>

      <?php if ($isLogin) : ?>
        <h1 class="auth-card__title text-center">Welcome back</h1>
        <p class="auth-card__subtitle text-center">Sign in to continue learning.</p>
        <?php echo session()->getFlashdata('alert'); ?>

        <a href="<?php echo esc($googleHref); ?>" class="btn btn-google w-100">
          <svg class="btn-google__icon" width="18" height="18" viewBox="0 0 48 48" aria-hidden="true" focusable="false">
            <path fill="#EA4335" d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z"/>
            <path fill="#4285F4" d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.78 7.18l7.73 6c4.51-4.18 7.09-10.36 7.09-17.65z"/>
            <path fill="#FBBC05" d="M10.53 28.59c-.48-1.45-.76-2.99-.76-4.59s.27-3.14.76-4.59l-7.98-6.19C.92 16.46 0 20.12 0 24c0 3.88.92 7.54 2.56 10.78l7.97-6.19z"/>
            <path fill="#34A853" d="M24 48c6.48 0 11.93-2.13 15.89-5.81l-7.73-6c-2.15 1.45-4.92 2.3-8.16 2.3-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 42.62 14.62 48 24 48z"/>
          </svg>
          <?php echo esc($googleLabel); ?>
        </a>
        <div class="auth-divider"><span>or use email</span></div>

        <?php echo form_open('auth/login', ['class' => 'auth-form']); ?>
          <div class="mb-2">
            <label class="form-label" for="inputEmail">Email or username</label>
            <input type="text" name="usernameOrEmail" id="inputEmail" class="form-control" placeholder="demo@example.com" required autofocus autocomplete="username">
          </div>
          <div class="mb-2">
            <label class="form-label" for="inputPassword">Password</label>
            <input type="password" name="password" id="inputPassword" class="form-control" placeholder="Password" required autocomplete="current-password">
          </div>
          <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
            <div class="form-check mb-0">
              <input class="form-check-input" type="checkbox" id="rememberMe" value="1">
              <label class="form-check-label" for="rememberMe">Remember me</label>
            </div>
            <a class="small auth-card__link" href="<?php echo base_url(); ?>auth/forgot">Forgot password?</a>
          </div>
          <input class="btn btn-primary w-100" type="submit" name="login" value="Sign in">
        <?php echo form_close(); ?>

        <p class="auth-card__footer text-center mb-0">
          New here? <a class="auth-card__link fw-semibold" href="<?php echo base_url(); ?>auth/register">Create an account</a>
        </p>
        <?php if (! empty($facebookConfigured)) : ?>
          <div class="auth-divider"><span>or</span></div>
          <a href="<?php echo base_url(); ?>auth/facebook" class="btn btn-outline-primary w-100">
            <i class="fa fa-facebook" aria-hidden="true"></i> Continue with Facebook
          </a>
        <?php endif; ?>
      <?php endif; ?>

      <?php if ($isRegister) : ?>
        <h1 class="auth-card__title text-center">Create your account</h1>
        <p class="auth-card__subtitle text-center">Courses and quizzes in one account.</p>
        <?php echo session()->getFlashdata('alert'); ?>

        <a href="<?php echo esc($googleHref); ?>" class="btn btn-google w-100">
          <svg class="btn-google__icon" width="18" height="18" viewBox="0 0 48 48" aria-hidden="true" focusable="false">
            <path fill="#EA4335" d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z"/>
            <path fill="#4285F4" d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.78 7.18l7.73 6c4.51-4.18 7.09-10.36 7.09-17.65z"/>
            <path fill="#FBBC05" d="M10.53 28.59c-.48-1.45-.76-2.99-.76-4.59s.27-3.14.76-4.59l-7.98-6.19C.92 16.46 0 20.12 0 24c0 3.88.92 7.54 2.56 10.78l7.97-6.19z"/>
            <path fill="#34A853" d="M24 48c6.48 0 11.93-2.13 15.89-5.81l-7.73-6c-2.15 1.45-4.92 2.3-8.16 2.3-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 42.62 14.62 48 24 48z"/>
          </svg>
          <?php echo esc($googleLabel); ?>
        </a>
        <div class="auth-divider"><span>or use email</span></div>

        <?php echo form_open('auth/register', ['class' => 'auth-form']); ?>
          <div class="row g-2">
            <div class="col-6">
              <label class="form-label" for="inputFirstName">First name</label>
              <input type="text" name="firstName" id="inputFirstName" class="form-control" required autocomplete="given-name">
            </div>
            <div class="col-6">
              <label class="form-label" for="inputLastName">Last name</label>
              <input type="text" name="lastName" id="inputLastName" class="form-control" required autocomplete="family-name">
            </div>
          </div>
          <div class="mb-2 mt-2">
            <label class="form-label" for="inputRegisterEmail">Email</label>
            <input type="email" name="email" id="inputRegisterEmail" class="form-control" required autocomplete="email">
          </div>
          <div class="row g-2">
            <div class="col-6">
              <label class="form-label" for="inputRegisterPassword">Password</label>
              <input type="password" name="password" id="inputRegisterPassword" class="form-control" required autocomplete="new-password">
            </div>
            <div class="col-6">
              <label class="form-label" for="inputRepeatPassword">Confirm</label>
              <input type="password" name="re-password" id="inputRepeatPassword" class="form-control" required autocomplete="new-password">
            </div>
          </div>
          <div class="form-check mt-2 mb-3">
            <input class="form-check-input" type="checkbox" id="agreeTerms" required>
            <label class="form-check-label small" for="agreeTerms">
              I agree to the <a href="<?php echo base_url(); ?>license" class="auth-card__link">content licence</a> and <a href="<?php echo base_url(); ?>privacy-policy" class="auth-card__link">privacy policy</a>
            </label>
          </div>
          <input class="btn btn-primary w-100" type="submit" name="signup" value="Create account">
        <?php echo form_close(); ?>

        <p class="auth-card__footer text-center mb-0">
          Already have an account? <a class="auth-card__link fw-semibold" href="<?php echo base_url(); ?>auth/login">Sign in</a>
        </p>
      <?php endif; ?>
    </div>
  </div>
</div>
