project(
  'st',
  'c',
  version: '0.9.3',
  license: 'MIT',
  default_options: [
    'c_std=c99',
    'warning_level=1',
  ],
)

cc = meson.get_compiler('c')

add_project_arguments(
  '-DVERSION="@0@"'.format(meson.project_version()),
  '-D_XOPEN_SOURCE=600',
  language: 'c',
)

configure_file(
  input: get_option('config'),
  output: 'config.h',
  copy: true,
)

m_dep = cc.find_library('m')
x11_dep = dependency('x11')
xft_dep = dependency('xft')
fontconfig_dep = dependency('fontconfig')
freetype2_dep = dependency('freetype2')

executable(
  'st',
  'st.c',
  'x.c',
  dependencies: [m_dep, x11_dep, xft_dep, fontconfig_dep],
  install: true,
)

install_data(
  'st.desktop',
  install_dir: get_option('datadir') / 'applications',
)

scdoc = find_program('scdoc', native: true, required: get_option('docs'))
if scdoc.found()
  install_data(
    'LICENSE',
    'README',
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

summary(
  {
    'Configuration': get_option('config'),
    'Documentation': scdoc.found(),
    'Build terminfo': tic.found(),
  },
  bool_yn: true,
)
