<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class MachineSlot extends Model
{
    protected $fillable = [
        'machine_id',
        'product_id',
        'slot_code',
        'stock',
        'capacity',
        'is_active',
    ];

    protected $casts = [
        'stock' => 'integer',
        'capacity' => 'integer',
        'is_active' => 'boolean',
    ];

    public function machine(): BelongsTo
    {
        return $this->belongsTo(Machine::class);
    }

    public function product(): BelongsTo
    {
        return $this->belongsTo(Product::class);
    }
}