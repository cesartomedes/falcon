{**
 * Copyright since 2007 PrestaShop SA and Contributors
 * PrestaShop is an International Registered Trademark & Property of PrestaShop SA
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License 3.0 (AFL-3.0)
 * that is bundled with this package in the file LICENSE.md.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/AFL-3.0
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future. If you wish to customize PrestaShop for your
 * needs please refer to https://devdocs.prestashop.com/ for more information.
 *
 * @author    PrestaShop SA and Contributors <contact@prestashop.com>
 * @copyright Since 2007 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 *}
{extends file=$layout}

{block name='head' append}
  {if $product.show_price}
    <meta property="product:pretax_price:amount" content="{$product.price_tax_exc}">
    <meta property="product:pretax_price:currency" content="{$currency.iso_code}">
    <meta property="product:price:amount" content="{$product.price_amount}">
    <meta property="product:price:currency" content="{$currency.iso_code}">
  {/if}
  {if isset($product.weight) && ($product.weight != 0)}
  <meta property="product:weight:value" content="{$product.weight}">
  <meta property="product:weight:units" content="{$product.weight_unit}">
  {/if}
{/block}

{block name='head' prepend}
  {if $product.default_image}
    <link rel="preload" href="{$product.default_image.bySize.large_default.url}" as="image">
  {/if}
{/block}

{block name='content'}

  <section id="main">

    <div class="row product-container js-product-container">
      <!-- Columna izquierda - Imágenes del producto -->
      <div class="col-md-5 mb-4">
        {block name='page_content_container'}
            {block name='page_content'}
              <div class="position-relative">
                {block name='product_flags'}
                  {include file='catalog/_partials/product-flags.tpl'}
                {/block}

                {block name='product_cover_thumbnails'}
                  {include file='catalog/_partials/product-cover-thumbnails.tpl'}
                {/block}
              </div>
            {/block}
        {/block}
      </div>
      
      <!-- Columna derecha - Información del producto -->
      <div class="col-md-7 mb-4">
        {block name='page_header_container'}
          {block name='page_header'}
            <h1 class="h1 product-title">{block name='page_title'}{$product.name}{/block}</h1>
          {/block}
        {/block}
        
        <!-- Descripción corta - MOVIDA AQUÍ (después del título) -->
        {block name='product_description_short'}
          <div id="product-description-short-{$product.id}" class="product-description-short mb-4">
            {$product.description_short nofilter}
          </div>
        {/block}
        
<!-- Cinta horizontal para Marca, Referencia y Disponibilidad -->
<div class="product-info-ribbon mb-4 p-3 border rounded bg-light">
  <div class="row align-items-center">
    
    <!-- Marca -->
    <div class="col-auto">
      {if $product.manufacturer_name}
        <div class="product-brand">
          <strong class="text-muted">MARCA:</strong>
          <span class="ms-2">{$product.manufacturer_name}</span>
        </div>
      {else}
        <div class="product-brand">
          <strong class="text-muted">MARCA:</strong>
          <span class="ms-2">Studio Design</span>
        </div>
      {/if}
    </div>
    
    <!-- Separador -->
    <div class="col-auto">
      <span class="text-muted mx-2">|</span>
    </div>
    
    <!-- Referencia -->
    <div class="col-auto">
      {if $product.reference}
        <div class="product-reference">
          <strong class="text-muted">REFERENCIA:</strong>
          <span class="ms-2">{$product.reference}</span>
        </div>
      {else}
        <div class="product-reference">
          <strong class="text-muted">REFERENCIA:</strong>
          <span class="ms-2">demo_11</span>
        </div>
      {/if}
    </div>
    
    <!-- Separador -->
    <div class="col-auto">
      <span class="text-muted mx-2">|</span>
    </div>
    
    <!-- Disponibilidad - VERSIÓN SIMPLIFICADA Y SEGURA -->
    <div class="col-auto">
      <div class="product-availability">
        {* Opción 1: Siempre mostrar "Inmediata" *}
        <div class="text-success">
          <strong class="text-muted">DISPONIBILIDAD:</strong>
          <span class="ms-2">Inmediata</span>
        </div>
      </div>
    </div>
    
  </div>
</div>  
        
        <!-- Precios -->
        {block name='product_prices'}
          {include file='catalog/_partials/product-prices.tpl'}
        {/block}
   
        <div class="product-information">
          <!-- Detalles del producto (custom fields) -->
          {block name='product_details'}
            <div class="product-details-card mb-4 p-3 border rounded">
              {if isset($product.features) && $product.features}
                {foreach from=$product.features item=feature}
                  {if in_array($feature.name, ['Tipo de piel', 'Tipo de producto', 'Función', 'Presentación'])}
                    <div class="product-detail-item d-flex mb-2">
                      <div class="detail-label font-weight-bold" style="min-width: 150px;">{$feature.name}:</div>
                      <div class="detail-value">{$feature.value}</div>
                    </div>
                  {/if}
                {/foreach}
              {/if}
              
              <!-- Si no hay features, mostramos datos básicos -->
              {if !isset($product.features) || !$product.features}
                <div class="product-detail-item d-flex mb-2">
                  <div class="detail-label font-weight-bold" style="min-width: 150px;">{l s='Product Type' d='Shop.Theme.Catalog'}:</div>
                  <div class="detail-value">{l s='Facial Cream' d='Shop.Theme.Catalog'}</div>
                </div>
                <div class="product-detail-item d-flex mb-2">
                  <div class="detail-label font-weight-bold" style="min-width: 150px;">{l s='Presentation' d='Shop.Theme.Catalog'}:</div>
                  <div class="detail-value">75ml</div>
                </div>
              {/if}
            </div>
          {/block}

          {if $product.is_customizable && count($product.customizations.fields)}
            {block name='product_customization'}
              {include file="catalog/_partials/product-customization.tpl" customizations=$product.customizations}
            {/block}
          {/if}

          <div class="product-actions js-product-actions">
            {block name='product_buy'}
                <form action="{$urls.pages.cart}" method="post" id="add-to-cart-or-refresh">
    <input type="hidden" name="token" value="{$static_token}">
    <input type="hidden" name="id_product" value="{$product.id}" id="product_page_product_id">
    <input type="hidden" name="id_customization" value="{$product.id_customization}" id="product_customization_id" class="js-product-customization-id">
                
                {block name='product_variants'}
                  {include file='catalog/_partials/product-variants.tpl'}
                {/block}

                {block name='product_pack'}
                  {if $packItems}
                    <section class="product-pack">
                      <p class="h4">{l s='This pack contains' d='Shop.Theme.Catalog'}</p>
                      <div class="card-group-vertical mb-4">
                        {foreach from=$packItems item="product_pack"}
                          {block name='product_miniature'}
                            {include file='catalog/_partials/miniatures/pack-product.tpl' product=$product_pack showPackProductsPrice=$product.show_price}
                          {/block}
                        {/foreach}
                      </div>
                    </section>
                  {/if}
                {/block}

               
                {block name='product_discounts'}
                  {include file='catalog/_partials/product-discounts.tpl'}
                {/block}

                {block name='product_add_to_cart'}
                  {include file='catalog/_partials/product-add-to-cart.tpl'}
                {/block}
         
                {block name='product_additional_info'}
                  {include file='catalog/_partials/product-additional-info.tpl'}
                {/block}
                {* Input to refresh product HTML removed, block kept for compatibility with themes *}
                {block name='product_refresh'}{/block}
              </form>
               
            {/block}
          </div>

          {block name='hook_display_reassurance'}
            {hook h='displayReassurance'}
          {/block}
        </div>
            <div class="product-delivery-info mb-3">
            <p class="mb-0 d-flex align-items-center">
              <i class="material-icons mr-2">local_shipping</i>
              <strong>Cómpralo ahora y recíbelo mañana</strong>
            </p>
          </div>
      </div>
    </div>
       <!-- Información del producto - Estilo Figma -->
    {block name='product_information_figma'}
      <div class="product-information-figma mt-5">
        <h2 class="information-title mb-4 pb-3 position-relative">
          Información del producto
          <span class="title-divider"></span>
        </h2>
        
        <div class="information-content cms-content figma-style">
          {$product.description nofilter}
        </div>
      </div>
    {/block}
    
    {include file="catalog/_partials/product-tabs.tpl"}

    {block name='product_footer'}
      {hook h='displayFooterProduct' product=$product category=$category}
    {/block}

    {block name='product_accessories'}
      {if $accessories}
        {include file='catalog/_partials/product-accessories.tpl' products=$accessories}
      {/if}
    {/block}

    {block name='product_images_modal'}
      {include file='catalog/_partials/product-images-modal.tpl'}
    {/block}

    {block name='page_footer_container'}
      <footer class="page-footer">
        {block name='page_footer'}
          <!-- Footer content -->
        {/block}
      </footer>
    {/block}
  </section>

{/block}