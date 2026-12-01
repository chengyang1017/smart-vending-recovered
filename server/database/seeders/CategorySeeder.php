<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\Product;
use Illuminate\Database\Seeder;

class CategorySeeder extends Seeder
{
    public function run(): void
    {
        $softDrinks = Category::firstOrCreate([
            'name' => 'Soft Drinks',
        ]);

        $sportsDrinks = Category::firstOrCreate([
            'name' => 'Sports Drinks',
        ]);

        Category::firstOrCreate([
            'name' => 'Water',
        ]);

        Category::firstOrCreate([
            'name' => 'Tea',
        ]);

        Product::whereIn('name', [
            'Coca-Cola',
            'Sprite',
        ])->update([
            'category_id' => $softDrinks->id,
        ]);

        Product::where('name', '100PLUS')->update([
            'category_id' => $sportsDrinks->id,
        ]);
    }
}