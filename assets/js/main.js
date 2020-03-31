/* ---------------------------------------------------------------------------------------
* 
* Template:		Ecommerce Website
* Author:		abc
* URL:			https://www.abc.com
*
--------------------------------------------------------------------------------------- */

$(document).ready(function($){
    "use strict";
    $.noConflict();

    var method;
    var noop = function () {};
    var methods = [
    'assert', 'clear', 'count', 'debug', 'dir', 'dirxml', 'error',
    'exception', 'group', 'groupCollapsed', 'groupEnd', 'info', 'log',
    'markTimeline', 'profile', 'profileEnd', 'table', 'time', 'timeEnd',
    'timeline', 'timelineEnd', 'timeStamp', 'trace', 'warn'
    ];
    var length = methods.length;
    var console = (window.console = window.console || {});

    while (length--) {
        method = methods[length];

        // Only stub undefined methods.
        if (!console[method]) {
            console[method] = noop;
        }
    }

    /*----------------------------
      heaer fix
      ------------------------------ */

    $(window).scroll(function () {
        if ($(this).scrollTop() > 0) {
            $('.header').addClass("sticky");
        } else {
            $('.header').removeClass("sticky");
        }
    });


    $(".slide-right_cart").click(function (event) {
        event.preventDefault();
        $("body").toggleClass('sidebar_right_js_open');
    });
    $(".sidebar_right_close").click(function (event) {
        event.preventDefault();
        $("body").toggleClass('sidebar_right_js_open');
    });
    $(".add_to_cart_button").click(function (event) {
        event.preventDefault();
        $("body").addClass('sidebar_right_js_open');
    });


    $(".sidebar_right_cart").click(function (event) {
        event.preventDefault();
        $("body").toggleClass('sidebar_right_js_open');
    });

    $('.remove_cart').on('click', function () {
        $(this).closest('tr').remove();
    });


    /* =================================
     === sidemenu           
     =================================== */

    $('#sidebarCollapse').on('click', function () {
        $('nav').toggleClass('active');
    });


    $('.sidebar li').on('click', function (e) {
        e.preventDefault();
        $(this).toggleClass('selected');
        $(this).find('> ul').slideToggle();
        $(this).siblings('li').children('ul').slideUp();
        e.stopPropagation();
    });

    $(function () {
        $('.sidebar li.selected').find('>ul').slideToggle();
        $('.sidebar li.selected').siblings('li').children('ul').slideUp();
    });

    /* =================================
     ===  Quantity Input             
     =================================== */

    // $('.add').click(function () {
    //     $(this).prev().val(+$(this).prev().val() + 1);
    // });
    // $('.sub').click(function () {
    //     if ($(this).next().val() > 0) $(this).next().val(+$(this).next().val() - 1);
    // });


    // $('.minus-btn').click(function (e) {
    //     e.preventDefault();
    //     var input = $(this).parent().find('input');
    //     var currentVal = parseInt(input.val());
    //     if (currentVal > 1) {
    //         input.val(currentVal - 1).change();
    //     }
    // });
    // $('.plus-btn').click(function (e) {
    //     e.preventDefault();
    //     var input = $(this).parent().find('input');
    //     var currentVal = parseInt(input.val());
    //     input.val(currentVal + 1).change();
    // });
    // $('.quantity input').focusin(function () {
    //     $(this).data('oldValue', $(this).val());
    // });


    $(window).scroll(function () {

        if ($(this).scrollTop() > 50) {
            $('#back-top').fadeIn();
        } else {
            $('#back-top').fadeOut();
        }
    });
    // scroll body to 0px on click
    $('#back-top').on('click', function () {
        $('#back-top a').tooltip('hide');
        $('body,html').animate({
            scrollTop: 0
        }, 800);
        return false;
    });

    $('#back-top').tooltip('hide');

    // Product zoom
    $("#product_zoom").elevateZoom({
        gallery: 'product_small',
        zoomType: "inner",
        cursor: "crosshair",
        easing: true,
        lensSize: 200,
        galleryActiveClass: "active"

    });

});
