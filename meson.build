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
  'src/st.c',
  'src/x.c',
  dependencies: [m_dep, x11_dep, xft_dep, fontconfig_dep],
  include_directories: 'include',
  install: true,
)

subdir('contrib')
subdir('doc')

summary(
  {
    'Configuration': get_option('config'),
    'Documentation': scdoc.found(),
    'Build terminfo': tic.found(),
  },
  bool_yn: true,
)
