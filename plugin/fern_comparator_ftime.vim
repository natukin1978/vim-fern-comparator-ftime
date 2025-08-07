if exists('g:fern_comparator_ftime_loaded')
  finish
endif
let g:fern_comparator_ftime_loaded = 1

call extend(g:fern#comparators, {
      \ 'ftime': function('fern#comparator#ftime#new'),
      \})
