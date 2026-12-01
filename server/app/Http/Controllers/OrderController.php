<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreOrderRequest;
use App\Services\OrderService;

class OrderController extends Controller
{
    public function __construct(
        private OrderService $orderService
    ) {}

    public function store(StoreOrderRequest $request)
    {
        $order = $this->orderService->create(
            $request->validated()
        );

        return response()->json($order, 201);
    }

    public function simulatePayment(int $id)
    {
        abort_unless(app()->environment('local'), 404);

        $order = $this->orderService
            ->simulatePayment($id);

        return response()->json($order);
    }
}