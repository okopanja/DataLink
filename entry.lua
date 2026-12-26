local VERSION_INFO = dofile(current_mod_path..'/VersionInfo.lua')
dofile(current_mod_path..'/Cockpit/Scripts/common.lua')
declare_plugin("DataLink", {
	installed    = true,
	dirName      = current_mod_path,
	developerName = _("okopanja"),
	developerLink = _("https://github.com/okopanja"),
	displayName  = _("DataLink Overlay"),
	version      = VERSION_INFO.version,
	state        = "installed",
	info         = _("DataLink overlay panel for Flanker cockpit.\nDisplays a configurable overlay positioned over the cockpit centre display."),
	load_immediately = true,
	Skins	=
	{
		{
			name	= "DataLink",
			dir		= "Theme"
		},
	},	
	Options =
		{
			{
				name		= _("DataLink"),
				nameId		= "DataLink",
				dir			= "Options",
				CLSID		= "{DataLink options}"
			},
		},
	InputProfiles =
		{
			["DataLink"]     = current_mod_path .. '/Input',
		},		
	}
)

local path = current_mod_path..'/Cockpit/Scripts/'

mount_vfs_model_path(current_mod_path.."/Cockpit/Shape")
mount_vfs_sound_path(current_mod_path.."/Sounds")

--  Each entry enables the plugin unconditionally for that aircraft type.
--  Add more types here as needed.
add_plugin_systems('DataLink', '*', path,
	SUPPORTED_AIRCRAFT
)

plugin_done()
