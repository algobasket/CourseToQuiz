<?php
if (! function_exists('hasSubscription')) {
  /**
   * @param int|string|null $userId
   * @param int|string|null $planId When omitted (legacy show-quiz check), any active plan counts.
   */
  function hasSubscription($userId, $planId = null)
  {
    $model = model(\App\Models\SubscriptionModel::class);
    if ($planId === null || $planId === '') {
      return $model->hasAnyActiveSubscription($userId);
    }

    return $model->hasSubscription($userId, $planId);
  }
}

if( ! function_exists('quizType')){
   function quizType($typeId){
     return ($typeId == 1) ? "<label class='badge badge-success'>Real</label>" : "<label class='badge badge-warning'>Test</label>";
   }
}


?>
