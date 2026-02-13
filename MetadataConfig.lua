--[[
    This file defines the custom metadata fields across the plugin.
    Each field is represented as a table with its id, title, and data type.
    In case of version error after field changes, increment the FIELD_VERSION.
]]

local FIELD_VERSION = 2

return {
    {
        id = 'field1',
        title = "Field 1",
        dataType = 'string',
        searchable = true,
        browsable = true,
        version = FIELD_VERSION,
    },
    {
        id = 'field2',
        title = "Field 2",
        dataType = 'string',
        searchable = true,
        browsable = true,
        version = FIELD_VERSION,
    },
    {
        id = 'field3',
        title = "Field 3",
        dataType = 'string',
        searchable = true,
        browsable = true,
        version = FIELD_VERSION,
    },
}