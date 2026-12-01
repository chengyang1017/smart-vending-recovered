<?php

namespace Database\Seeders;

use App\Models\Product;
use Illuminate\Database\Seeder;

class ProductSeeder extends Seeder
{
    public function run(): void
    {
        Product::create([
            'name' => 'Coca-Cola',
            'price' => 2.50,
        ]);

        Product::create([
            'name' => 'Sprite',
            'price' => 2.50,
        ]);

        Product::create([
            'name' => '100PLUS',
            'price' => 3.00,
        ]);
    }
}