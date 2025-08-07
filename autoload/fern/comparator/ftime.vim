function! fern#comparator#ftime#new() abort
  return {
        \ 'compare': funcref('s:compare'),
        \}
endfunction

function s:compare_file(str1, str2)
  " File time compare
  let t1 = getftime(a:str1)
  let t2 = getftime(a:str2)
  if t1 > t2
    return -1
  elseif t1 < t2
    return 1
  else
    " Lexical compare
    return a:str1 > a:str2 ? 1 : -1
  endif
endfunction

function! s:compare(n1, n2) abort
  let k1 = a:n1.__key
  let k2 = a:n2.__key
  let t1 = a:n1.status > 0
  let t2 = a:n2.status > 0
  let l1 = len(k1)
  let l2 = len(k2)
  for index in range(0, min([l1, l2]) - 1)
    if k1[index] ==# k2[index]
      continue
    endif
    let _t1 = index + 1 is# l1 ? t1 : 1
    let _t2 = index + 1 is# l2 ? t2 : 1
    if _t1 is# _t2
      " File compare
      return s:compare_file(k1[index], k2[index])
    else
      " Directory first
      return _t1 ? -1 : 1
    endif
  endfor
  " Shorter first
  let r = fern#util#compare(l1, l2)
  if r isnot# 0
    return r
  endif
  " Leaf first
  return fern#util#compare(!a:n1.status, !a:n2.status)
endfunction
