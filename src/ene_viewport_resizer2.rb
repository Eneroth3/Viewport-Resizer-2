require "extensions.rb"

# Eneroth Extensions
module Eneroth
  # Eneroth Viewport Resizer 2
  module ViewportResizer2
    path = __FILE__
    path.force_encoding("UTF-8") if path.respond_to?(:force_encoding)

    # Identifier for this extension.
    PLUGIN_ID = File.basename(path, ".*")

    # Root directory of this extension.
    PLUGIN_ROOT = File.join(File.dirname(path), PLUGIN_ID)

    # Extension object for this extension.
    EXTENSION = SketchupExtension.new(
      "Eneroth Viewport Resizer²",
      File.join(PLUGIN_ROOT, "main")
    )

    EXTENSION.creator     = "Christina Eneroth"
    EXTENSION.description =
      "Resize viewport."
    EXTENSION.version     = "1.0.5"
    EXTENSION.copyright   = "Copyright 2019-2026 Christina Eneroth"
    Sketchup.register_extension(EXTENSION, true)
  end
end
