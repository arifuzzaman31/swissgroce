<!-- start Sidebar  -->
@if(Route::is('login') || Route::is('register') || request()->is('password/reset'))

@else
<nav class="sidebar">
    <div class="sidebar-header">
        <h3>Category</h3>
    </div>
    <ul>
      <!-- coming from App\Helpers\helper.php  -->
        @php
         $category = frontCategory();
        @endphp
       @if(count($category) > 0 ) 
        @foreach($category as $value)
        <li class="{{ request()->is('product/category/'.$value->id.'/'.str_replace(' ','-',$value->category_name)) ? 'initially_selected' : 'selected' }}">
            <a class="parent_a" href="#">
                <img src="{{ asset('images/category/icon/'.$value->icon) }}" 
                style="max-width: 30px; max-height: 30px; " alt="icon" class="img-fluid">
                {!! $value->category_name !!} <i class="lni-chevron-down"></i></a>
            <ul class="sub_class">
                @foreach($value->sub_category as $sub_cat)
                <li 
                class="{{ request()->is('product/sub-category/'.$sub_cat->id.'/'.str_replace(' ','-',$sub_cat->sub_category_name))? 'sub_category_active' : '' }}">
                <a href="{{url('product/sub-category/'.$sub_cat->id.'/'.str_replace(' ','-',$sub_cat->sub_category_name))}}">
                {!! $sub_cat->sub_category_name !!}
                </a>
                <!-- third level  -->
                <!-- <ul class="third_level" style="margin-left:10px;">
                  <li><a href="">Hello</a></li>
                  <li><a href="">Hello</a></li>
                  <li><a href="">Hello</a></li>
                </ul> -->
                <!-- third level  -->
                </li>
                @endforeach
            </ul>
        </li>
        @endforeach
        @endif
    </ul>
</nav>
@endif
<!-- end Sidebar  -->