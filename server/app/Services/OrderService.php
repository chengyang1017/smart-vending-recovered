<?php

namespace App\Services;

use App\Models\Machine;
use App\Models\Product;
use App\Models\Order;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class OrderService
{
    public function create(array $data): Order
    {
        return DB::transaction(function () use ($data) {
            $machine = Machine::where(
                'code',
                $data['machine_code']
            )->firstOrFail();

            if ($machine->status !== 'online') {
                throw ValidationException::withMessages([
                    'machine_code' => 'Machine is offline.',
                ]);
            }

            $totalInSen = 0;
            $orderItems = [];

            foreach ($data['items'] as $item) {
                $product = Product::findOrFail(
                    $item['product_id']
                );

                $stock = $machine->slots()
                    ->where('product_id', $product->id)
                    ->where('is_active', true)
                    ->sum('stock');

                $quantity = (int) $item['quantity'];

                if ($quantity > $stock) {
                    throw ValidationException::withMessages([
                        'items' => "Insufficient stock for {$product->name}.",
                    ]);
                }

                $priceInSen = (int) str_replace(
                    '.',
                    '',
                    $product->price
                );

                $subtotalInSen = $priceInSen * $quantity;

                $totalInSen += $subtotalInSen;

                $orderItems[] = [
                    'product_id' => $product->id,
                    'product_name' => $product->name,
                    'quantity' => $quantity,
                    'unit_price' => $product->price,
                    'subtotal' => $this->formatMoney(
                        $subtotalInSen
                    ),
                ];
            }

            $order = Order::create([
                'machine_id' => $machine->id,
                'order_number' => 'ORD-' . Str::uuid(),
                'total_amount' => $this->formatMoney(
                    $totalInSen
                ),
                'status' => 'pending',
                'payment_status' => 'unpaid',
            ]);

            $order->items()->createMany($orderItems);

            return $order->load('items');
        });
    }

    public function simulatePayment(int $orderId): Order
    {
        return DB::transaction(function () use ($orderId) {
            $order = Order::query()
                ->lockForUpdate()
                ->findOrFail($orderId);

            if ($order->payment_status === 'paid') {
                return $order->load('items');
            }

            if ($order->status !== 'pending') {
                throw ValidationException::withMessages([
                    'order' => 'This order cannot be paid.',
                ]);
            }

            $order->update([
                'status' => 'paid',
                'payment_status' => 'paid',
            ]);

            return $order->load('items');
        });
    }

    private function formatMoney(int $sen): string
    {
        return sprintf(
            '%d.%02d',
            intdiv($sen, 100),
            $sen % 100
        );
    }
}