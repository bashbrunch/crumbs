const PAGE_DATA = {};

const PAGE_META = {
  currentPage: null,
};

function startPage(pageId, templateId) {
  if (PAGE_DATA[pageId])
    return;

  const $template = document.getElementById(`template-${templateId}`);
  PAGE_DATA[pageId] = $template.cloneNode(true);
}

function clearPage(pageId) {
  if (!PAGE_DATA[pageId])
    return;

  delete PAGE_DATA[pageId];
}

function gotoPage(pageId) {
  if (!PAGE_DATA[pageId])
    return;

  if (PAGE_META.currentPage === pageId)
    return;

  const $main = document.getElementById('main-content');

  if (PAGE_META.currentPage) {
    const $oldPage = $main.firstChild.cloneNode();
    PAGE_DATA[PAGE_META.currentPage] = $oldPage;
    $main.firstChild.remove();
  }

  const $newPage = PAGE_DATA[pageId];
  $main.appendChild($newPage.cloneNode(true));
  PAGE_META.currentPage = pageId;
}

