{**
 * Theme Kit > Shop texts: the short texts the theme shows around the shop, per language.
 * @author iamshoaibktk@gmail.com  @license AFL-3.0
 *}
{function name=hbkLines key='' label='' placeholder='' max=120}
  {foreach $hbk_languages as $lang}
    <input type="hidden" class="hbk-l js-k-lines-value" data-lang="{$lang.id_lang}" name="txt_{$key}_{$lang.id_lang}" value="{$hbk_texts[$key][$lang.id_lang]|escape:'html':'UTF-8'}">
    <ul class="k-items js-k-lines-list hbk-l" data-lang="{$lang.id_lang}"{if $lang.id_lang != $hbk_id_lang} hidden{/if}>
      {foreach $hbk_text_lines[$key][$lang.id_lang] as $line}
        <li class="k-it k-msg-row js-k-lines-row"><span class="k-grip" aria-hidden="true"><span class="material-icons">drag_indicator</span></span>
          <input class="k-inp js-k-lines-input" type="text" value="{$line|escape:'html':'UTF-8'}" aria-label="{$label|escape:'html':'UTF-8'}" placeholder="{$placeholder|escape:'html':'UTF-8'}" maxlength="{$max}">
          <button type="button" class="hbbo-icon js-k-lines-remove" aria-label="{l s='Remove' d='Modules.Hbkit.Admin'}"><span class="material-icons">close</span></button></li>
      {/foreach}
    </ul>
  {/foreach}
{/function}
{function name=hbkNotShown key=''}
  {if empty($hbk_text_shown[$key])}<span class="k-notshown">{l s='Not shown by this theme' d='Modules.Hbkit.Admin'}</span>{/if}
{/function}
<form method="post" action="{$hbk_urls.texts}" class="js-k-form" data-msg-unsaved="{l s='You have unsaved changes. Leave anyway?' d='Modules.Hbkit.Admin'}">
  <input type="hidden" name="hbkit_action" value="save_texts">
  <div class="hbbo-main__head">
    <div><h2 class="hbbo-main__title">{l s='Shop texts' d='Modules.Hbkit.Admin'}</h2><p class="hbbo-main__intro">{l s='Short texts the theme shows around the shop: under Add to cart, in the search, on category pages and in the newsletter block. Each has a version per language. Leave one empty to hide it.' d='Modules.Hbkit.Admin'}</p></div>
  </div>

  <section class="hbbo-card" style="margin-top:20px">
    {if $hbk_languages|count > 1}{include file='./_langbar.tpl'}{/if}

    {foreach $hbk_text_copy as $idTo => $c}
      <div class="k-textcopy hbk-l" data-lang="{$idTo}"{if $idTo != $hbk_id_lang} hidden{/if}>
        <p><b>{l s='%lang% has no texts yet.' sprintf=['%lang%' => $c.lang] d='Modules.Hbkit.Admin'}</b> {l s='The shop shows nothing here in this language. Start from the %base% texts and adjust them.' sprintf=['%base%' => $c.name] d='Modules.Hbkit.Admin'}</p>
        <button type="button" class="hbbo-btn hbbo-btn--small js-k-copy-from" data-from="{$c.id}" data-to="{$idTo}">{l s='Copy from %base%' sprintf=['%base%' => $c.name] d='Modules.Hbkit.Admin'}</button>
      </div>
    {/foreach}

    <div class="k-card__body k-texts">
      <div class="k-texts__row">
        <div class="k-texts__col">
          <h3 class="k-texts__title">{l s='Product page' d='Modules.Hbkit.Admin'}</h3>
          <div class="k-f js-k-lines" data-sep="|" data-preview=".js-k-pnote-preview">
            <span class="k-lbl">{l s='Points under Add to cart' d='Modules.Hbkit.Admin'} <span class="k-lang js-k-lang-tag"></span></span>
            {capture name=hbkLbl}{l s='Point' d='Modules.Hbkit.Admin'}{/capture}{capture name=hbkPh}{l s='For example: Free delivery over €100' d='Modules.Hbkit.Admin'}{/capture}
            {call hbkLines key='product_note' label=$smarty.capture.hbkLbl placeholder=$smarty.capture.hbkPh}
            <div class="k-addrow"><button type="button" class="hbbo-btn hbbo-btn--small js-k-lines-add"><span class="material-icons" aria-hidden="true">add</span>{l s='Add a point' d='Modules.Hbkit.Admin'}</button></div>
            <p class="k-help">{l s='One short line each: delivery, returns, a guarantee. Two or more show as a list; one shows as a plain line.' d='Modules.Hbkit.Admin'}</p>
          </div>
          <div class="k-f">
            <label class="k-lbl" for="k-txt-size-{$hbk_id_lang}">{l s='Size tip' d='Modules.Hbkit.Admin'} <span class="k-opt">({l s='optional' d='Modules.Hbkit.Admin'})</span></label>
            {foreach $hbk_languages as $lang}
              <input type="text" class="k-inp hbk-l" data-lang="{$lang.id_lang}" id="k-txt-size-{$lang.id_lang}" name="txt_size_hint_{$lang.id_lang}" value="{$hbk_texts.size_hint[$lang.id_lang]|escape:'html':'UTF-8'}" maxlength="160"{if $lang.id_lang != $hbk_id_lang} hidden{/if}>
            {/foreach}
            <p class="k-help">{l s='Shown under the size buttons.' d='Modules.Hbkit.Admin'}</p>
          </div>
          <div class="k-f">
            <label class="k-lbl" for="k-txt-del-{$hbk_id_lang}">{l s='Delivery and returns' d='Modules.Hbkit.Admin'} {call hbkNotShown key='delivery'}</label>
            {foreach $hbk_languages as $lang}
              <textarea class="k-ta hbk-l" data-lang="{$lang.id_lang}" id="k-txt-del-{$lang.id_lang}" name="txt_delivery_{$lang.id_lang}" rows="3"{if $lang.id_lang != $hbk_id_lang} hidden{/if}>{$hbk_texts.delivery[$lang.id_lang]|escape:'html':'UTF-8'}</textarea>
            {/foreach}
            <p class="k-help">{l s='A Delivery tab on the product page, in themes that have one.' d='Modules.Hbkit.Admin'}</p>
          </div>
        </div>
        <div class="k-texts__col">
          <p class="k-texts__eyebrow">{l s='Preview on the product page' d='Modules.Hbkit.Admin'}</p>
          <div class="k-pnote-pv" style="--pv-bg:{$hbk_tokens.bg|escape:'html':'UTF-8'};--pv-text:{$hbk_tokens.text|escape:'html':'UTF-8'};--pv-accent:{$hbk_tokens.accent|escape:'html':'UTF-8'};--pv-line:{$hbk_tokens.border|escape:'html':'UTF-8'};--pv-primary:{$hbk_tokens.primary|escape:'html':'UTF-8'};--pv-primary-text:{$hbk_tokens.primary_contrast|escape:'html':'UTF-8'}">
            <div class="k-pnote-pv__btn">{l s='Add to cart' d='Modules.Hbkit.Admin'}</div>
            <ul class="k-pnote-pv__list js-k-pnote-preview"></ul>
            <p class="k-pnote-pv__empty js-k-pnote-empty" hidden>{l s='Nothing shows here in this language.' d='Modules.Hbkit.Admin'}</p>
          </div>
        </div>
      </div>

      <div class="k-texts__row">
        <div class="k-texts__col">
          <h3 class="k-texts__title">{l s='Search' d='Modules.Hbkit.Admin'}</h3>
          <div class="k-f">
            <label class="k-lbl" for="k-txt-ph-{$hbk_id_lang}">{l s='Text in the search box' d='Modules.Hbkit.Admin'} {call hbkNotShown key='search_placeholder'}</label>
            {foreach $hbk_languages as $lang}
              <input type="text" class="k-inp hbk-l" data-lang="{$lang.id_lang}" id="k-txt-ph-{$lang.id_lang}" name="txt_search_placeholder_{$lang.id_lang}" value="{$hbk_texts.search_placeholder[$lang.id_lang]|escape:'html':'UTF-8'}" maxlength="80" placeholder="{l s='Search products' d='Modules.Hbkit.Admin'}"{if $lang.id_lang != $hbk_id_lang} hidden{/if}>
            {/foreach}
          </div>
          <div class="k-f js-k-lines" data-sep="|">
            <span class="k-lbl">{l s='Popular searches' d='Modules.Hbkit.Admin'} {call hbkNotShown key='search_popular'}</span>
            {capture name=hbkLbl}{l s='Search term' d='Modules.Hbkit.Admin'}{/capture}
            {call hbkLines key='search_popular' label=$smarty.capture.hbkLbl placeholder='' max=40}
            <div class="k-addrow"><button type="button" class="hbbo-btn hbbo-btn--small js-k-lines-add"><span class="material-icons" aria-hidden="true">add</span>{l s='Add a search' d='Modules.Hbkit.Admin'}</button></div>
            <p class="k-help">{l s='Shown as quick links when the search opens, before anything is typed.' d='Modules.Hbkit.Admin'}</p>
          </div>
        </div>
        <div class="k-texts__col">
          <h3 class="k-texts__title">{l s='Category pages' d='Modules.Hbkit.Admin'}</h3>
          <div class="k-f">
            <label class="k-lbl" for="k-txt-next-{$hbk_id_lang}">{l s='Next category button' d='Modules.Hbkit.Admin'} <span class="k-opt">({l s='optional' d='Modules.Hbkit.Admin'})</span></label>
            {foreach $hbk_languages as $lang}
              <input type="text" class="k-inp hbk-l" data-lang="{$lang.id_lang}" id="k-txt-next-{$lang.id_lang}" name="txt_next_category_{$lang.id_lang}" value="{$hbk_texts.next_category[$lang.id_lang]|escape:'html':'UTF-8'}" maxlength="60" placeholder="{l s='Next category' d='Modules.Hbkit.Admin'}"{if $lang.id_lang != $hbk_id_lang} hidden{/if}>
            {/foreach}
            <p class="k-help">{l s='At the end of a category, the button to the next one. Empty uses “Next category”.' d='Modules.Hbkit.Admin'}</p>
          </div>
        </div>
      </div>

      <div class="k-texts__row">
        <div class="k-texts__col">
          <h3 class="k-texts__title">{l s='Newsletter block' d='Modules.Hbkit.Admin'} {call hbkNotShown key='news_title'}</h3>
          <div class="k-f">
            <label class="k-lbl" for="k-txt-nt-{$hbk_id_lang}">{l s='Title' d='Modules.Hbkit.Admin'}</label>
            {foreach $hbk_languages as $lang}
              <input type="text" class="k-inp hbk-l" data-lang="{$lang.id_lang}" id="k-txt-nt-{$lang.id_lang}" name="txt_news_title_{$lang.id_lang}" value="{$hbk_texts.news_title[$lang.id_lang]|escape:'html':'UTF-8'}" maxlength="120"{if $lang.id_lang != $hbk_id_lang} hidden{/if}>
            {/foreach}
          </div>
          <div class="k-f">
            <label class="k-lbl" for="k-txt-nx-{$hbk_id_lang}">{l s='Text' d='Modules.Hbkit.Admin'}</label>
            {foreach $hbk_languages as $lang}
              <textarea class="k-ta hbk-l" data-lang="{$lang.id_lang}" id="k-txt-nx-{$lang.id_lang}" name="txt_news_text_{$lang.id_lang}" rows="2"{if $lang.id_lang != $hbk_id_lang} hidden{/if}>{$hbk_texts.news_text[$lang.id_lang]|escape:'html':'UTF-8'}</textarea>
            {/foreach}
            <p class="k-help">{l s='Shown in the newsletter sign-up block, above the email field.' d='Modules.Hbkit.Admin'}</p>
          </div>
        </div>
      </div>
    </div>
  </section>
  <div class="k-savebar"><span class="k-savebar__state js-k-dirty" hidden>{l s='Unsaved changes' d='Modules.Hbkit.Admin'}</span><button type="submit" class="hbbo-btn hbbo-btn--primary">{l s='Save' d='Modules.Hbkit.Admin'}</button></div>
</form>
