install_data(
  'st.desktop',
  install_dir: get_option('datadir') / 'applications',
)

tic = find_program('tic', native: true, required: get_option('terminfo'))
if tic.found()
  custom_target(
    'terminfo',
    input: 'st.info',
    output: 's',
    command: [tic, '-x', '-o', '@OUTDIR@', '@INPUT@'],
    install: true,
    install_dir: get_option('datadir') / 'terminfo',
  )
endif
