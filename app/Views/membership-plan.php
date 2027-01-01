<section class="membership-page">
  <div class="container py-4 py-md-5">
    <div class="text-center mx-auto col-lg-8 mb-4 mb-md-5">
      <h1 class="display-6 fw-bold">Membership &amp; certification</h1>
      <p class="lead text-muted">Unlock practice quizzes, preparation notes, and certification paths with a plan that fits you.</p>
      <?php if (session()->getFlashdata('alert')) : ?>
        <div class="mt-3"><?php echo session()->getFlashdata('alert'); ?></div>
      <?php endif; ?>
    </div>

    <div class="row row-cols-1 row-cols-md-2 row-cols-xl-3 g-4 justify-content-center">
      <?php foreach ($membership_plans as $member) : ?>
        <?php
        $json = json_decode($member['json'] ?? '{}', true) ?: [];
        $json = array_merge([
            'monthly'  => (string) ($member['plan_price'] ?? '0'),
            'currency' => 'USD',
            'features' => [],
        ], $json);
        ?>
        <div class="col d-flex align-items-stretch">
          <div class="card membership-card shadow-sm w-100">
            <div class="card-header bg-dark text-white text-center py-3">
              <h2 class="h4 fw-semibold mb-0"><?php echo esc($member['plan_title']); ?></h2>
            </div>
            <div class="card-body d-flex flex-column text-center p-4">
              <p class="membership-card__price mb-1">
                <span class="display-6 fw-bold"><?php echo esc($json['monthly']); ?></span>
                <span class="text-muted"><?php echo esc($json['currency']); ?> /mo</span>
              </p>
              <ul class="list-unstyled text-start my-4 flex-grow-1">
                <?php foreach (($json['features'] ?? []) as $f) : ?>
                  <li class="membership-card__feature">
                    <i class="fa fa-check text-success" aria-hidden="true"></i>
                    <?php echo esc($f); ?>
                  </li>
                <?php endforeach; ?>
              </ul>
              <a href="<?php echo base_url(); ?>membership-plan/?payment=_&planID=<?php echo (int) $member['id']; ?>"
                class="btn btn-lg btn-primary w-100 mt-auto">Sign up</a>
            </div>
          </div>
        </div>
      <?php endforeach; ?>
    </div>
  </div>
</section>