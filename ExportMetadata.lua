local LrApplication = import "LrApplication"
local LrDialogs = import "LrDialogs"
local LrTasks = import "LrTasks"
local metadataFields = require "MetadataConfig"

ExportCustomMetadata = function()
    
    LrTasks.startAsyncTask(function()
        local catalog = LrApplication.activeCatalog()
        local photos = catalog:getTargetPhotos()

        if #photos == 0 then LrDialogs.message("No photos selected.") return end

        --specify file to save to
        local dest = LrDialogs.runSavePanel {
            title = "Export Dolphin Metadata to CSV",
            prompt = "Save CSV",
            fileTypes = {"csv"},
            initialFileName = "DolphinMetadataExport.csv",
        }
        if not dest then return end

        -- build table to write to file
        local pluginId = _PLUGIN
        local headerParts = {"dateTime", "photoUUID"}
        for _, field in ipairs(metadataFields) do
            table.insert(headerParts, field.id)
        end
        local lines = {table.concat(headerParts, ",")}

        -- run through the images and add metadata to table
        for _, photo in ipairs(photos) do
            local uuid = photo:getFormattedMetadata('fileName')
            local datetime = photo:getFormattedMetadata('dateTimeOriginal') or ""
            local rowParts = {datetime, uuid}
            for _, field in ipairs(metadataFields) do
                local value = photo:getPropertyForPlugin(pluginId, field.id) or ""
                -- Remove newlines from the value to keep CSV valid
                value = value:gsub("[\r\n]+", " ")
                table.insert(rowParts, value)
            end
            table.insert(lines, table.concat(rowParts, ","))
        end

        -- write table to file
        local file, err = io.open(dest, "w")
        if not file then
            LrDialogs.message("File error", err, "critical")
            return
        end

        file:write(table.concat(lines, "\n"))
        file:close()
        LrDialogs.message("Export complete")
    end)
end

-- LibraryMenuItems require a separate call, this should be removed when the item moves to the File-menu 
ExportCustomMetadata()