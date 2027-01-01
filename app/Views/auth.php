<?php if (service('uri')->getSegment(2) === 'login') : ?>
<div class="auth-page">
  <div class="auth-page__overlay w-100">
    <div class="auth-card">
      <h1 class="h4 text-center mb-1">Welcome back</h1>
      <p class="text-muted text-center small mb-3">Sign in with Google or your CourseToQuiz account.</p>
      <?php echo session()->getFlashdata('alert'); ?>

      <?php if (! empty($googleConfigured)) : ?>
        <a href="<?php echo base_url(); ?>auth/google" class="btn btn-google btn-lg w-100">
          <i class="fa fa-google" aria-hidden="true"></i> Sign in with Google
        </a>
      <?php else : ?>
        <button type="button" class="btn btn-google btn-lg w-100" disabled>
          <i class="fa fa-google" aria-hidden="true"></i> Sign in with Google
        </button>
        <p class="small text-muted text-center mt-2 mb-0">Google sign-in is not configured. Set <code>google.clientId</code> and <code>google.clientSecret</code> in your environment to enable it.</p>
      <?php endif; ?>

      <div class="auth-divider"><span>or use email</span></div>

      <?php echo form_open('auth/login'); ?>
        <div class="mb-3">
          <label class="form-label" for="inputEmail">Email or username</label>
          <input type="text" name="usernameOrEmail" id="inputEmail" class="form-control" placeholder="demo@example.com" required autofocus>
        </div>
        <div class="mb-3">
          <label class="form-label" for="inputPassword">Password</label>
          <input type="password" name="password" id="inputPassword" class="form-control" placeholder="Password" required>
        </div>
        <div class="form-check mb-3">
          <input class="form-check-input" type="checkbox" id="rememberMe" value="1">
          <label class="form-check-label" for="rememberMe">Remember me</label>
        </div>
        <input class="btn btn-primary btn-lg w-100" type="submit" name="login" value="Sign in with password">
      <?php echo form_close(); ?>

      <p class="text-center small text-muted mt-3 mb-1">
        <a href="<?php echo base_url(); ?>auth/facebook" class="text-decoration-none">Continue with Facebook</a>
      </p>
      <p class="text-center small mb-0">
        No account? <a href="<?php echo base_url(); ?>auth/register">Sign up</a>
        &nbsp;&middot;&nbsp;
        <a href="<?php echo base_url(); ?>auth/forgot">Forgot password?</a>
      </p>
    </div>
  </div>
</div>
<?php endif ?>

<?php if (service('uri')->getSegment(2) === 'register') : ?>
<div class="bgImageJumbotron">
   <br><br><br>
	 <form class="form-signin" method="POST" action="<?php echo base_url(); ?>auth/register" style="background-color:#fff;padding:40px">
		 <h1 class="h3 mb-3 font-weight-normal text-center">Create Account</h1>
		 <?php echo session()->getFlashdata('alert');?>
      <div class="mb-3">
		 <label for="inputFirstName"  class="sr-only">First Name</label>
		 <input type="text" name="firstName" class="form-control form-control-lg" placeholder="First Name" required autofocus>
	    </div>
			  <div class="mb-3">
		 <label for="inputLastName" class="sr-only">Last Name</label>
 		 <input type="text" id="inputLastName" name="lastName" class="form-control" placeholder="Last Name" required autofocus>
	 </div>
	    <div class="mb-3">
		 <label for="inputEmail" class="sr-only">Email</label>
		 <input type="email" id="inputEmail" name="email" class="form-control" placeholder="Email" required autofocus>
	 </div>
	   <div class="mb-3">
		 <label for="inputPassword" class="sr-only">Create Password</label>
		 <input type="password" id="inputPassword" name="password" class="form-control" placeholder="Password" required>
	 </div>
	   <div class="mb-3">
		 <label for="inputRepeatPassword" class="sr-only">Repeat Password</label>
 		 <input type="password" id="inputRepeatPassword" name="re-password" class="form-control" placeholder="Repeat Password" required>
	 </div>
		 <div class="checkbox mb-3">
			 <label>
				 <input type="checkbox" value="remember-me"> <small>I have read and agree to the Terms of Service</small>
			 </label>
			 <label>
				 <input type="checkbox" value="remember-me"> <small>Send me notifications about new property and news updates</small>
			 </label>
		 </div>
		 <input class="btn btn-lg btn-primary btn-block" style="background-color:#ff5a5e" type="submit" value="SIGN UP" name="signup"/>
    <center>-OR-</center>
		 <button class="btn btn-lg btn-primary btn-block" style="background-color:#2864a5" type="submit">FACEBOOK</button>
     <br>
		 <center>Already have an account? <a href="<?php echo base_url();?>auth/login">Sign in</a></center>
      <br>
		 <center>Forgot your password? <a href="<?php echo base_url();?>auth/forgot">RESET IT</a></center>

	 </form>
 <br><br><br>
 </div>
<?php endif ?>