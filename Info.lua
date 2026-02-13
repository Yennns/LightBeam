return {
    LrToolkitIdentifier = "LightBeam",
    LrPluginName = "LightBeam",
    LrSdkVersion = 12.0,

    LrMetadataProvider = "CustomMetadata.lua",
    
	-- Add the entry for the Plug-in Manager Dialog
	--LrPluginInfoProvider = 'PluginInfoProvider.lua',
	VERSION = { major=1, minor=1, revision=0},

    LrLibraryMenuItems = {
	    {
            title = "Export Metadata to CSV",
            file = "ExportMetadata.lua",
            enabledWhen = "photosSelected",
            ['function'] = "ExportCustomMetadata",
        },
	    {
            title = "Import Metadata from CSV",
            file = "ImportMetadata.lua",
            enabledWhen = "photosSelected",
            ['function'] = "importCustomMetadata",
        },
    }
}