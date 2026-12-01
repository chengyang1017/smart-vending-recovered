<?php

namespace Database\Seeders;

use App\Models\Machine;
use App\Models\MachineSlot;
use App\Models\Product;
use Illuminate\Database\Seeder;

class MachineSeeder extends Seeder
{
    public function run(): void
    {
        $machine = Machine::firstOrCreate(
            ['code' => 'VM-001'],
            [
                'name' => 'Smart Vending 01',
                'location' => 'Kuala Lumpur',
                'status' => 'online',
            ]
        );

        $slots = [
            ['code' => 'A1', 'product' => 'Coca-Cola', 'stock' => 10],
            ['code' => 'A2', 'product' => 'Coca-Cola', 'stock' => 8],
            ['code' => 'A3', 'product' => 'Sprite', 'stock' => 15],
            ['code' => 'B1', 'product' => '100PLUS', 'stock' => 12],
            ['code' => 'B2', 'product' => 'Sprite', 'stock' => 5],
            ['code' => 'B3', 'product' => '100PLUS', 'stock' => 0],
        ];

        foreach ($slots as $slot) {
            $product = Product::where(
                'name',
                $slot['product']
            )->firstOrFail();

            MachineSlot::firstOrCreate(
                [
                    'machine_id' => $machine->id,
                    'slot_code' => $slot['code'],
                ],
                [
                    'product_id' => $product->id,
                    'stock' => $slot['stock'],
                    'capacity' => 15,
                    'is_active' => true,
                ]
            );
        }
    }
}