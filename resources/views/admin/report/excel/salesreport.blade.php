<table>
  <thead>
    <tr>
      <th>P-Code </th>
      <th>Product </th>
      <th>Category</th>
      <th>Sub Category</th>
      <th>Sub Sub Category</th>
      <th>Brand </th>
      <th>Sale Qty</th>
    </tr>
  </thead>
  <tbody>
  @foreach($product as $value)
    <tr>
      <td>{{ $value->product->id }}</td>
      <td>{{ $value->product->product_name }}</td>
      <td>{{ $value->category->category_name }}</td>
      <td>{{ $value->sub_category->sub_category_name }}</td>
      <td>{{ $value->sub_sub_category->sub_sub_category_name }}</td>
      <td>{{ $value->brand->brand_name }}</td>
      <td>{{ $value->sold_qty }}</td>
    </tr>
  @endforeach
  </tbody>
</table>