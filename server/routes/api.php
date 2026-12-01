<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\MachineController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\OrderController;
Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::get('/health', function () {
    return response()->json([
        'status' => 'online',
        'service' => 'Smart Vending API测试测试',
    ]);
});

// Products
Route::get('/products', [ProductController::class, 'index']);

// Categories
Route::get('/categories', [CategoryController::class, 'index']);

// Machines
Route::get('/machines', [MachineController::class, 'index']);

Route::get('/machines/{code}', [MachineController::class, 'show']);

Route::get('/machines/{code}/slots', [MachineController::class, 'slots']);

Route::get('/machines/{code}/products', [MachineController::class, 'products']);

Route::post('/orders', [OrderController::class, 'store']);

Route::post(
    '/orders/{id}/simulate-payment',
    [OrderController::class, 'simulatePayment']
);