<?php

namespace App\Http\Controllers;

use App\Models\Machine;

class MachineController extends Controller
{
    public function index()
    {
        return response()->json(
            Machine::all()
        );
    }

    public function show(string $code)
    {
        $machine = Machine::where('code', $code)
            ->firstOrFail();

        return response()->json($machine);
    }

    public function slots(string $code)
    {
        $machine = Machine::where('code', $code)
            ->firstOrFail();

        return response()->json(
            $machine->slots()
                ->with('product.category')
                ->get()
        );
    }

    public function products(string $code)
    {
        $machine = Machine::where('code', $code)
            ->firstOrFail();

        $products = $machine->slots()
            ->where('is_active', true)
            ->with('product.category')
            ->get()
            ->groupBy('product_id')
            ->map(function ($slots) {
                $product = $slots->first()->product;

                return [
                    'id' => $product->id,
                    'name' => $product->name,
                    'description' => $product->description,
                    'price' => $product->price,
                    'image_url' => $product->image_url,
                    'category' => $product->category,
                    'stock' => $slots->sum('stock'),
                ];
            })
            ->values();

        return response()->json($products);
    }
}