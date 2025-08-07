# vim-fern-comparator-ftime

[![fern plugin](https://img.shields.io/badge/🌿%20fern-plugin-yellowgreen)](https://github.com/lambdalisue/fern.vim)

Files and folders are displayed in descending order of update date and time.

## Usage

```vim
Plug 'natukin1978/vim-fern-comparator-ftime'
let g:fern#comparator = 'ftime'
```

If you're using dein,

dein_lazy.toml
```toml
[[plugins]]
repo = 'natukin1978/vim-fern-comparator-ftime'
on_source = 'fern.vim'
hook_source = '''
	let g:fern#comparator = 'ftime'
'''
```
