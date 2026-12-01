<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Machine extends Model
{
    protected $fillable = [
        'code',
        'name',
        'location',
        'status',
    ];

    public function slots(): HasMany
    {
        return $this->hasMany(MachineSlot::class);
    }
}