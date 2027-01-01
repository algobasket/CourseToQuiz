<?php
if( ! function_exists('hasSubscription')){
  function hasSubscription($userId,$planId){
    return model(\App\Models\SubscriptionModel::class)->hasSubscription($userId,$planId);
  }
}

if( ! function_exists('quizType')){
   function quizType($typeId){
     return ($typeId == 1) ? "<label class='badge badge-success'>Real</label>" : "<label class='badge badge-warning'>Test</label>";
   }
}


?>
