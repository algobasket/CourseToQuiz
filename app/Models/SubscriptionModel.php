<?php

namespace App\Models;

use CodeIgniter\Model;

class SubscriptionModel extends Model
{
    protected $DBGroup = 'default';

    public function hasSubscription($userId, $planId): bool
    {
        $date = date('Y-m-d');
        $query = $this->db->query(
            'SELECT * FROM subscription WHERE valid_upto > ? AND user_id = ? AND plan_id = ?',
            [$date, $userId, $planId]
        );

        return $query->getNumRows() > 0;
    }

    public function hasAnyActiveSubscription($userId): bool
    {
        $date = date('Y-m-d');
        $query = $this->db->query(
            'SELECT * FROM subscription WHERE valid_upto > ? AND user_id = ?',
            [$date, $userId]
        );

        return $query->getNumRows() > 0;
    }

    public function paid_subscribers(): array
    {
        $rows = $this->db->table('subscription')
            ->select('subscription.*, CONCAT(userDetail.first_name," ",userDetail.last_name) as fullName, status.status_name as statusName, subscription_plans.plan_title as plan_title')
            ->join('userDetail', 'userDetail.user_id=subscription.user_id', 'left')
            ->join('subscription_plans', 'subscription_plans.id=subscription.plan_id', 'left')
            ->join('status', 'status.id=subscription.status', 'left')
            ->get()
            ->getResultArray();

        return $rows ?: [];
    }
}