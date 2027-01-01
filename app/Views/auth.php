<?php
$segment = service('uri')->getSegment(2);
$isLogin = $segment === 'login';
$isRegister = $segment === 'register';
if (! $isLogin && ! $isRegister) {
    return;
}
$logoUrl = base_url('assets/img/coursetoquiz-logo.png');
?>
<div class="auth-page">
  <div class="auth-page__scrim" aria-hidden="true"></div>
  <div class="container auth-page__container">
    <div class="auth-card">
      <a class="auth-card__logo-link" href="<?php echo base_url(); ?>">
        <img class="auth-card__logo" src="<?php echo esc($logoUrl); ?>" width="220" height="75" alt="CourseToQuiz">
      </a>

      <?php if ($isLogin) : ?>
        <h1 class="auth-card__title h4 text-center">Welcome back</h1>
        <p class="auth-card__subtitle text-center">Sign in to continue learning on CourseToQuiz.</p>
        <?php echo session()->getFlashdata('alert'); ?>

        <?php if (! empty($googleConfigured)) : ?>
          <a href="<?php echo base_url(); ?>auth/google" class="btn btn-google btn-lg w-100 mb-3">
            <i class="fa fa-google" aria-hidden="true"></i> Sign in with Google
          </a>
          <div class="auth-divider"><span>or use email</span></div>
        <?php endif; ?>

        <?php echo form_open('auth/login', ['class' => 'auth-form']); ?>
          <div class="mb-3">
            <label class="form-label" for="inputEmail">Email or username</label>
            <input type="text" name="usernameOrEmail" id="inputEmail" class="form-control form-control-lg" placeholder="demo@example.com" required autofocus autocomplete="username">
          </div>
          <div class="mb-3">
            <label class="form-label" for="inputPassword">Password</label>
            <input type="password" name="password" id="inputPassword" class="form-control form-control-lg" placeholder="Password" required autocomplete="current-password">
          </div>
          <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
            <div class="form-check mb-0">
              <input class="form-check-input" type="checkbox" id="rememberMe" value="1">
              <label class="form-check-label" for="rememberMe">Remember me</label>
            </div>
            <a class="small auth-card__link" href="<?php echo base_url(); ?>auth/forgot">Forgot password?</a>
          </div>
          <input class="btn btn-primary btn-lg w-100" type="submit" name="login" value="Sign in">
        <?php echo form_close(); ?>

        <p class="auth-card__footer text-center mb-0 mt-4">
          New here? <a class="auth-card__link fw-semibold" href="<?php echo base_url(); ?>auth/register">Create an account</a>
        </p>
        <?php if (! empty($facebookConfigured)) : ?>
          <div class="auth-divider"><span>or</span></div>
          <a href="<?php echo base_url(); ?>auth/facebook" class="btn btn-outline-primary btn-lg w-100">
            <i class="fa fa-facebook" aria-hidden="true"></i> Continue with Facebook
          </a>
        <?php endif; ?>
      <?php endif; ?>

      <?php if ($isRegister) : ?>
        <h1 class="auth-card__title h4 text-center">Create your account</h1>
        <p class="auth-card__subtitle text-center">Courses and practice quizzes in one account.</p>
        <?php echo session()->getFlashdata('alert'); ?>

        <?php echo form_open('auth/register', ['class' => 'auth-form']); ?>
          <div class="row g-3">
            <div class="col-sm-6">
              <label class="form-label" for="inputFirstName">First name</label>
              <input type="text" name="firstName" id="inputFirstName" class="form-control form-control-lg" required autocomplete="given-name">
            </div>
            <div class="col-sm-6">
              <label class="form-label" for="inputLastName">Last name</label>
              <input type="text" name="lastName" id="inputLastName" class="form-control form-control-lg" required autocomplete="family-name">
            </div>
          </div>
          <div class="mb-3 mt-0">
            <label class="form-label" for="inputRegisterEmail">Email</label>
            <input type="email" name="email" id="inputRegisterEmail" class="form-control form-control-lg" required autocomplete="email">
          </div>
          <div class="row g-3">
            <div class="col-sm-6">
              <label class="form-label" for="inputRegisterPassword">Password</label>
              <input type="password" name="password" id="inputRegisterPassword" class="form-control form-control-lg" required autocomplete="new-password">
            </div>
            <div class="col-sm-6">
              <label class="form-label" for="inputRepeatPassword">Confirm password</label>
              <input type="password" name="re-password" id="inputRepeatPassword" class="form-control form-control-lg" required autocomplete="new-password">
            </div>
          </div>
          <div class="form-check mt-3 mb-3">
            <input class="form-check-input" type="checkbox" id="agreeTerms" required>
            <label class="form-check-label small" for="agreeTerms">
              I agree to the <a href="<?php echo base_url(); ?>license" class="auth-card__link">content licence</a> and <a href="<?php echo base_url(); ?>privacy-policy" class="auth-card__link">privacy policy</a>
            </label>
          </div>
          <input class="btn btn-primary btn-lg w-100" type="submit" name="signup" value="Create account">
        <?php echo form_close(); ?>

        <p class="auth-card__footer text-center mb-0 mt-4">
          Already have an account? <a class="auth-card__link fw-semibold" href="<?php echo base_url(); ?>auth/login">Sign in</a>
        </p>
      <?php endif; ?>
    </div>
  </div>
</div>