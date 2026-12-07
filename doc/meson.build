scdoc = find_program('scdoc', native: true, required: get_option('docs'))
if scdoc.found()
  install_data(
    '../LICENSE',
    '../README.md',
    install_dir: get_option('datadir') / 'doc' / 'st',
  )
  custom_target(
    'st.1',
    input: 'st.1.scd',
    output: 'st.1',
    command: scdoc,
    capture: true,
    feed: true,
    install: true,
    install_dir: get_option('mandir') / 'man1',
  )
endif
