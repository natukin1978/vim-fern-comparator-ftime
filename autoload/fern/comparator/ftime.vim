function! fern#comparator#ftime#new() abort
  return {
        \ 'compare': funcref('s:compare'),
        \ }
endfunction

" index階層における絶対パスを取得するヘルパー関数
function! s:get_path_at_index(node, index, level) abort
  " fernのlocalプロバイダ（fileスキーム）では、a:node._path に絶対パスが格納されています
  let path = get(a:node, '_path', '')
  if empty(path)
    return ''
  endif
  " 現在のノードの階層(level)から、比較対象の階層(index)まで親ディレクトリへ遡る
  let depth = a:level - 1 - a:index
  for i in range(depth)
    let path = fnamemodify(path, ':h')
  endfor
  return path
endfunction

function s:compare_file(n1, n2, index, l1, l2) abort
  " それぞれのノードの、該当階層におけるフルパスを取得
  let p1 = s:get_path_at_index(a:n1, a:index, a:l1)
  let p2 = s:get_path_at_index(a:n2, a:index, a:l2)

  " File time compare
  let t1 = getftime(p1)
  let t2 = getftime(p2)
  if t1 > t2
    return -1
  elseif t1 < t2
    return 1
  else
    " タイムスタンプが同じ、または取得失敗時は名前順
    let name1 = a:n1.__key[a:index]
    let name2 = a:n2.__key[a:index]
    return name1 > name2 ? 1 : -1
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
      " ノードオブジェクトと階層情報を渡す
      return s:compare_file(a:n1, a:n2, index, l1, l2)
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
