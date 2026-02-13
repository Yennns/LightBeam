local LrApplication = import "LrApplication"
local LrDialogs = import "LrDialogs"
local LrTasks = import "LrTasks"
local LrFileUtils = import "LrFileUtils"
local metadataFields = require "MetadataConfig"

importCustomMetadata = function()
    local catalog = LrApplication.activeCatalog()

    -- specify file to save to
    local src = LrDialogs.runOpenPanel {
        title = "Import Dolphin Metadata from CSV",
        fileTypes = {"csv"},
        allowsMultipleSelection = false,
    }
    if not src or #src == 0 then return end
    local csvPath = src[1]

    local content = LrFileUtils.readFile(csvPath)
    if not content then LrDialogs.message("Could not read file.") return end

    -- read file
    local pluginId = _PLUGIN
    local lines = {}
    for line in content:gmatch("([^\n]+)") do 
        -- Remove carriage return (Windows line endings)
        line = line:gsub("\r", "")
        table.insert(lines, line) 
    end
    
    -- Parse header and build column index map
    local headerLine = table.remove(lines, 1)
    local columnMap = {}  -- columnMap[headerName] = columnIndex
    local columnIndex = 0
    for header in headerLine:gmatch("([^,]+)") do
        columnIndex = columnIndex + 1
        columnMap[header] = columnIndex
    end
    
    -- Find the photoUUID column
    local photoUUIDColumn = columnMap["photoUUID"]
    if not photoUUIDColumn then
        LrDialogs.message("Invalid format", "CSV file must contain a 'photoUUID' column. Import aborted.", "warning")
        return
    end
    
    -- Validate that all CSV headers (except photoUUID and datetime) exist in MetadataConfig.
    -- Else, import is aborted to prevent data loss from typos or format issues.
    local validFields = {}
    for _, field in ipairs(metadataFields) do
        validFields[field.id] = true
    end
    for header, _ in pairs(columnMap) do
        if header ~= "photoUUID" and header ~= "dateTime" and not validFields[header] then
            LrDialogs.message("Invalid column", "Column '" .. header .. "' is not a valid metadata field. Import aborted.", "warning")
            return
        end
    end
    
    -- Start of update loop
    LrTasks.startAsyncTask(function()
        catalog:withWriteAccessDo("Import Dolphin Metadata", function()
            local allPhotos = catalog:getAllPhotos()
            
            -- Iterate through lines in file
            for _, line in ipairs(lines) do
                -- Parse the line - split by commas, preserving empty fields
                local values = {}
                local start = 1
                while true do
                    local commaPos = line:find(",", start)
                    if not commaPos then
                        table.insert(values, line:sub(start))
                        break
                    end
                    local value = line:sub(start, commaPos - 1)
                    table.insert(values, value)
                    start = commaPos + 1
                end

                -- Get the UUID using the photoUUID column index
                local uuid = values[photoUUIDColumn]
                if uuid and uuid ~= "" then
                    local photoToUpdate = nil
                    for _, photo in ipairs(allPhotos) do
                        -- Find the photo with matching filename
                        if photo:getFormattedMetadata('fileName') == uuid then
                            photoToUpdate = photo
                            break
                        end
                    end

                    -- Update metadata for the found photo
                    if photoToUpdate then
                        for headerName, colIdx in pairs(columnMap) do
                            -- Skip photoUUID and dateTime columns
                            if headerName ~= "photoUUID" and headerName ~= "dateTime" then
                                local value = values[colIdx] or ""
                                -- empty values are ignored to prevent data loss
                                -- this also allows partial updates by leaving fields empty in the CSV
                                if value and value ~= "" then
                                    photoToUpdate:setPropertyForPlugin(pluginId, headerName, value)
                                end
                            end
                        end
                    end
                end
            end
        end)
        LrDialogs.message("Import complete")
    end)
end


--LibraryMenuItems require a separate call, this should be removed when the item moves to the File-menu 
importCustomMetadata()