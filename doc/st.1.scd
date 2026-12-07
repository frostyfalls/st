st(1)

# NAME

st - simple terminal

# SYNOPSIS

*st* [*-aiv*] [*-c* _class_] [*-f* _font_] [*-g* _geometry_] [*-n* _name_]
\[*-o* _iofile_] [*-T* _title_] [*-t* _title_] [*-l* _line_] [*-w* _windowid_]
\[[*-e*] _command_ [_arguments_...]]

*st* [*-aiv*] [*-c* _class_] [*-f* _font_] [*-g* _geometry_] [*-n* _name_]
\[*-o* _iofile_] [*-T* _title_] [*-t* _title_] [*-w* _windowid_] *-l* _line_
\[_stty args_...]

# DESCRIPTION

st is a simple terminal emulator.

# OPTIONS

*-a*
	disable alternate screens in terminal

*-c* _class_
	defines the window class (default $TERM).

*-f* _font_
	defines the font to use when st is run.

*-g* _geometry_
	defines the X11 geometry string.  The form is
	\[=][<cols>{xX}<rows>][{+-}<xoffset>{+-}<yoffset>]. See *XParseGeometry*(3)
	for further details.

*-i*
	will fixate the position given with the -g option.

*-n* _name_
	defines the window instance name (default $TERM).

*-o* _iofile_
	writes all the I/O to _iofile_.  This feature is useful when recording st
	sessions. A value of "-" means standard output.

*-T* _title_
	defines the window title (default 'st').

*-t* _title_
	defines the window title (default 'st').

*-w* _windowid_
	embeds st within the window identified by _windowid_

*-l* _line_
	use a tty _line_ instead of a pseudo terminal.  _line_ should be a
	(pseudo-)serial device (e.g. /dev/ttyS0 on Linux for serial port 0).  When
	this flag is given remaining arguments are used as flags for stty(1).  By
	default st initializes the serial line to 8 bits, no parity, 1 stop bit and
	a 38400 baud rate. The speed is set by appending it as last argument (e.g.
	'st -l /dev/ttyS0 115200'). Arguments before the last one are stty(1) flags.
	If you want to set odd parity on 115200 baud use for example 'st -l
	/dev/ttyS0 parenb parodd 115200'. Set the number of bits by using for
	example 'st -l /dev/ttyS0 cs7 115200'. See stty(1) for more arguments and
	cases.

*-v*
	prints version information to stderr, then exits.

*-e* _command_ *[* _arguments_ *... ]*
	st executes _command_ instead of the shell.  If this is used it *must be the
	last option* on the command line, as in xterm / rxvt. This option is only
	intended for compatibility, and all the remaining arguments are used as a
	command even without it.

# SHORTCUTS

*Break*
	Send a break in the serial line.  Break key is obtained in PC keyboards pressing at the same time control and pause.

*Ctrl-Print Screen*
	Toggle if st should print to the _iofile_.

*Shift-Print Screen*
	Print the full screen to the _iofile_.

*Print Screen*
	Print the selection to the _iofile_.

*Ctrl-Shift-Page Up*
	Increase font size.

*Ctrl-Shift-Page Down*
	Decrease font size.

*Ctrl-Shift-Home*
	Reset to default font size.

*Ctrl-Shift-y*
	Paste from primary selection (middle mouse button).

*Ctrl-Shift-c*
	Copy the selected text to the clipboard selection.

*Ctrl-Shift-v*
	Paste from the clipboard selection.

# CUSTOMIZATION

st can be customized by creating a custom config.h and (re)compiling the source code. This keeps it fast, secure and simple.

# AUTHORS

See the LICENSE file for the authors.

# LICENSE

See the LICENSE file for the terms of redistribution.

# SEE ALSO

*tabbed*(1), *utmp*(1), *stty*(1), *scroll*(1)

# BUGS

See the TODO file in the distribution.
