{block name='product_name'}
  {$headingTag = 'h2'}
  {if $page.page_name == 'index'}
    {$headingTag = 'h3'}
  {/if}
  
  <div class="product-miniature__title-wrapper">
    <{$headingTag} class="h5 product-miniature__title">
      <a class="text-reset" href="{$product.url}">{$product.name}</a>
    </{$headingTag}>
    <div class="price-wrapper">
      {if $product.has_discount}
        <span class="price--regular">{$product.regular_price}</span>
      {/if}
      <span class="price price--current">{$product.price}</span>
    </div>
  </div>
{/block}