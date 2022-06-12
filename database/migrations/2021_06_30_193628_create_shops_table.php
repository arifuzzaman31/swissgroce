<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateShopsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('shops', function (Blueprint $table) {
            $table->id();
            $table->foreignId('seller_id');
            $table->string('shop_name');
            $table->string('shop_logo')->nullable();
            $table->string('shop_banner')->nullable();
            $table->text('shop_address')->nullable();
            $table->double('total_sold_amount')->nullable()->default(0);
            $table->double('total_withdraw_amount')->nullable()->default(0);
            $table->double('pending_amount')->nullable()->default(0);
            $table->double('current_balance')->nullable()->default(0);
            $table->integer('product_upload_limit')->nullable()->default(0);
            $table->integer('current_uploaded_product')->nullable()->default(0);
            $table->tinyInteger('status')->default(1);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('shops');
    }
}
