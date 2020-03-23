    <!-- start Sidebar  -->
    <nav class="sidebar">
        <div class="sidebar-header">
            <h3>Category</h3>
        </div>
        <ul>

            @php
             $category = \App\Model\Category::with('sub_category')->where('status','=',1)->get();
            @endphp

            @foreach($category as $value)
            <li class="{{ request()->is('product/category/'.$value->id.'/'.str_replace(' ', '-', $value->category_name)) ? 'initially_selected' : 'selected' }}">
                <a href="#">
                    <img src="{{ asset('images/category/icon/'.$value->icon) }}" style="max-width: 30px; max-height: 30px; " alt="icon" class="img-fluid">
                    {{ $value->category_name }} <i class="lni-chevron-down"></i></a>
                <ul>
                    @foreach($value->sub_category as $sub_cat)
                    <li class="{{ request()->is('product/sub-category/'.$value->id.'/'.str_replace(' ', '-', $value->sub_category_name)) ? 'sub_category_active' : '' }}"><a href="#">{{ $sub_cat->sub_category_name }}</a></li>
                    @endforeach
                </ul>
            </li>
            @endforeach
        </ul>
    </nav>
    <!-- end Sidebar  -->
