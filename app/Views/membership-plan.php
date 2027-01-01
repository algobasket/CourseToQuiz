<?php
$userId = session()->get('userId');
$isSignedIn = (bool) $userId;
$plans = is_array($membership_plans ?? null) ? $membership_plans : [];
$planCount = count($plans);
$singlePlan = $planCount === 1;

$featureIcons = [
    '10 Real Quiz' => 'fa-check-square-o',
    'Unlimited Test Quiz' => 'fa-refresh',
    'Preparation Notes' => 'fa-file-text-o',
    'Video Notes' => 'fa-play-circle-o',
];
?>
<section class="membership-page">
  <div class="membership-hero">
    <div class="container">
      <p class="membership-hero__eyebrow">Membership</p>
      <h1 class="membership-hero__title">Learn more. Quiz smarter. Get certified.</h1>
      <p class="membership-hero__lead">Compare plans, see what is included, and sign in when you are ready to subscribe.</p>
    </div>
  </div>

  <div class="container membership-page__body">
    <?php if (session()->getFlashdata('alert')) : ?>
      <div class="membership-page__alert"><?php echo session()->getFlashdata('alert'); ?></div>
    <?php endif; ?>

    <?php if ($planCount === 0) : ?>
      <div class="membership-empty">
        <h2 class="h4 mb-2">No membership plans are listed yet</h2>
        <p class="mb-3">You can still browse courses and practice with quizzes while plans are being prepared.</p>
        <a class="btn membership-btn membership-btn--primary" href="<?php echo base_url(); ?>browse-course">Browse courses</a>
      </div>
    <?php else : ?>
      <div class="membership-plans<?php echo $singlePlan ? ' membership-plans--single' : ' membership-plans--multi'; ?>">
        <?php foreach ($plans as $member) : ?>
          <?php
          $json = json_decode($member['json'] ?? '{}', true) ?: [];
          $json = array_merge([
              'monthly'  => (string) ($member['plan_price'] ?? '0'),
              'currency' => 'USD',
              'features' => [],
          ], $json);
          $features = is_array($json['features'] ?? null) ? $json['features'] : [];
          $planId = (int) ($member['id'] ?? 0);
          $checkoutUrl = base_url('membership-plan/?payment=_&planID=' . $planId);
          $hasThisPlan = $isSignedIn && hasSubscription($userId, $planId) === true;
          $price = (string) $json['monthly'];
          $currency = (string) $json['currency'];
          ?>
          <article class="membership-plan<?php echo $singlePlan ? ' membership-plan--featured' : ''; ?>">
            <div class="membership-plan__main">
              <div class="membership-plan__intro">
                <p class="membership-plan__kicker"><?php echo $singlePlan ? 'Available plan' : 'Membership plan'; ?></p>
                <h2 class="membership-plan__name"><?php echo esc($member['plan_title']); ?></h2>
                <p class="membership-plan__summary">
                  <?php if ($features !== []) : ?>
                    This plan includes the features listed below.
                  <?php else : ?>
                    Plan details are shown on this card.
                  <?php endif; ?>
                </p>
              </div>

              <?php if ($features !== []) : ?>
                <ul class="membership-plan__features">
                  <?php foreach ($features as $feature) : ?>
                    <?php $icon = $featureIcons[$feature] ?? 'fa-check'; ?>
                    <li class="membership-plan__feature">
                      <span class="membership-plan__feature-icon" aria-hidden="true">
                        <i class="fa <?php echo esc($icon, 'attr'); ?>"></i>
                      </span>
                      <span><?php echo esc($feature); ?></span>
                    </li>
                  <?php endforeach; ?>
                </ul>
              <?php endif; ?>
            </div>

            <div class="membership-plan__aside">
              <p class="membership-plan__billing">Monthly</p>
              <p class="membership-plan__price">
                <span class="membership-plan__amount"><?php echo esc($price); ?></span>
                <span class="membership-plan__currency"><?php echo esc($currency); ?></span>
              </p>
              <p class="membership-plan__period">per month</p>

              <?php if ($hasThisPlan) : ?>
                <a class="btn membership-btn membership-btn--primary w-100" href="<?php echo esc($checkoutUrl, 'attr'); ?>">View membership status</a>
                <p class="membership-plan__note">This plan is already active on your account.</p>
                <a class="membership-plan__text-link" href="<?php echo base_url(); ?>welcome">Go to dashboard</a>
              <?php elseif ($isSignedIn) : ?>
                <a class="btn membership-btn membership-btn--primary w-100" href="<?php echo esc($checkoutUrl, 'attr'); ?>">Continue</a>
                <p class="membership-plan__note">You are signed in. Checkout appears when billing is enabled for your site.</p>
              <?php else : ?>
                <a class="btn membership-btn membership-btn--primary w-100" href="<?php echo esc($checkoutUrl, 'attr'); ?>">Sign in to subscribe</a>
                <a class="btn membership-btn membership-btn--secondary w-100" href="<?php echo base_url(); ?>auth/register">Create an account</a>
                <p class="membership-plan__note">Sign in required. Checkout appears when billing is enabled for your site.</p>
                <a class="membership-plan__text-link" href="<?php echo base_url(); ?>auth/login">Already have an account? Sign in</a>
              <?php endif; ?>
            </div>
          </article>
        <?php endforeach; ?>
      </div>
    <?php endif; ?>

    <div class="membership-highlights">
      <article class="membership-highlight">
        <span class="membership-highlight__icon" aria-hidden="true"><i class="fa fa-pencil-square-o"></i></span>
        <h3 class="membership-highlight__title">Practice freely</h3>
        <p class="membership-highlight__text">Use test quizzes to build confidence before graded attempts.</p>
      </article>
      <article class="membership-highlight">
        <span class="membership-highlight__icon" aria-hidden="true"><i class="fa fa-line-chart"></i></span>
        <h3 class="membership-highlight__title">Track progress</h3>
        <p class="membership-highlight__text">Your dashboard stores quiz history and course activity.</p>
      </article>
      <article class="membership-highlight">
        <span class="membership-highlight__icon" aria-hidden="true"><i class="fa fa-graduation-cap"></i></span>
        <h3 class="membership-highlight__title">Certification path</h3>
        <p class="membership-highlight__text">Membership features are tuned for learners pursuing certification.</p>
      </article>
    </div>
  </div>
</section>
