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

    /* =================================
     === header fix          
     =================================== */

    $(window).scroll(function () {
        if ($(this).scrollTop() > 0) {
            $('.header').addClass("sticky");
        } else {
            $('.header').removeClass("sticky");
        }
    });

    /* =================================
     ===  right cart   
     =================================== */
    $(".slide-right_cart").click(function (event) {
        event.preventDefault();
        $("body").toggleClass('sidebar_right_js_open');
    });
    $(".sidebar_right_close").click(function (event) {
        event.preventDefault();
        $("body").toggleClass('sidebar_right_js_open');
    });
    // $(".add_to_cart_button").click(function (event) {
    //     event.preventDefault();
    //     $("body").addClass('sidebar_right_js_open');
    // });

    $(".sidebar_right_cart").click(function (event) {
        event.preventDefault();
        $("body").toggleClass('sidebar_right_js_open');
    });



    /* =================================
     === sidemenu           
     =================================== */
    $('#sidebarCollapse , #menuOpen').on('click', function (e) {
        e.preventDefault();
        $('nav').toggleClass('active');
    });
    $('.sidebar li').on('click', function (e) {
        $(this).toggleClass('selected');
        $(this).find('> ul').slideToggle();
        $(this).siblings('li').children('ul').slideUp();
        // e.preventDefault();
        e.stopPropagation();
    });

    $(function () {
        $('.sidebar li.selected').find('>ul').slideToggle();
        $('.sidebar li.selected').siblings('li').children('ul').slideUp();
        
        $('.sub_category_active').parents('.sub_class').addClass('willDisplay');
        $('.sub_category_active').parents('li').removeClass('selected');
        $('.initially_selected').find('ul').addClass('willDisplay');
    });

    /*----------------------------
     popup
    ------------------------------ */

    $('.common-popoup-js').magnificPopup({
        type: 'inline',

        fixedContentPos: false,
        fixedBgPos: true,

        overflowY: 'auto',

        closeBtnInside: true,
        preloader: false,

        midClick: true,
        removalDelay: 300,
        mainClass: 'my-mfp-zoom-in'
    });

    /* =================================
     ===  checkout payment radio filtering           
     =================================== */
    $("input[name='payment-method']").click(function (e) {
        // var _val = $(this).val();
        $(".payment-method .pay-box").hide();
        $(this).parent(".payment-method").find(".pay-box").slideDown("100");
    });



    /* =================================
     === Product zoom          
     =================================== */
    $("#product_zoom").elevateZoom({
        gallery: 'product_small',
        zoomType: "inner",
        cursor: "crosshair",
        easing: true,
        lensSize: 200,
        galleryActiveClass: "active"

    });
});
