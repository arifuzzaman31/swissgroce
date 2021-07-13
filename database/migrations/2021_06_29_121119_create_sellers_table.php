<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSellersTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('sellers', function (Blueprint $table) {
            $table->id();
            $table->string('seller_name', 100);
            $table->string('shop_name', 100);
            $table->string('mobile_no', 100);
            $table->string('email', 100)->nullable();
            $table->text('address')->nullable();
            $table->string('nid', 100)->nullable();
            $table->string('shop_logo')->nullable();
            $table->string('avatar')->nullable();
            $table->string('password')->nullable();
            $table->double('commision_percentage')->nullable()->default(0);
            $table->double('maximum_commision')->nullable()->default(0);
            $table->string('last_logged_in_at')->nullable();
            $table->tinyInteger('seller_level')->nullable()->default(1);
            $table->tinyInteger('is_verified')->nullable()->default(0);
            $table->tinyInteger('status')->nullable()->default(1);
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
        Schema::dropIfExists('sellers');
    }
}
