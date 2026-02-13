# LightBeam

A Lightroom plugin for managing custom metadata with ease. Add custom metadata fields to your catalogs, and export/import them to/from CSV files for bulk editing.

## Features

- **Define Custom Metadata**: Create and manage custom metadata fields tailored to your needs
- **Export Metadata**: Export photos and their custom metadata to CSV format, including capture timestamps
- **Import Metadata**: Bulk import metadata from CSV files back into Lightroom
- **Flexible Configuration**: Simple configuration system for defining metadata fields

**Note**: Custom metadata is stored in catalog-files and is only available within Lightroom. No data is stored in the image-files.

## Installation

1. Place this plugin folder in your Lightroom plugins directory
2. Enable the plugin in Lightroom's Plug-in Manager
3. Select All plug-in Metadata in the Metadata-Panel 
4. Access the plugin features from Library -> Plug-in Extras

## Usage

### Configuring Metadata Fields

Edit `MetadataConfig.lua` to define your custom metadata fields. Each field should include:
- `id`: Unique identifier for the field
- `title`: Display name in Lightroom
- `searchable` and `browsable` need to be enabled for use in smart collections
- `version` needs to be incremented whenever changes are made to the settings of a field

Examples are provided in the file

### Exporting Metadata

1. Select photos in your Lightroom library
2. Go to **Library -> Plug-in Extras ->Export Metadata**
3. Choose a location and filename for the CSV file
4. The export will include the photo filename, capture timestamp, and all custom metadata fields

### Importing Metadata

1. Prepare a CSV file with metadata (can be exported from this plugin or created manually)
2. Select a photo of the catalog with the photos to update. Only files in that catalog will be updated
3. Go to **Library -> Plug-in Extras -> Import Metadata**
4. Select your CSV file
5. The plugin will match photos by filename and update their metadata

**Note**: The import process is flexible and identifies columns by name, so column order doesn't matter. Missing columns are ignored, unexpected columns lead to failure to prevent typos. Blank fields are ignored to prevent data loss. The datetime-column is ignored.

## File Structure

- `MetadataConfig.lua` - Metadata field definitions
- `ExportMetadata.lua` - CSV export functionality
- `ImportMetadata.lua` - CSV import functionality
- `CustomMetadata.lua` - Custom metadata field management
- `Info.lua` - Plugin manifest and metadata

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

MIT License allows you to use, modify, and distribute this plugin freely, both for personal and commercial purposes, with attribution.
