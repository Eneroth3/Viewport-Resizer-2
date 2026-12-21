module Eneroth
  module ViewportResizer2
    Sketchup.require "#{PLUGIN_ROOT}/dialog.rb"

    unless @loaded
      @loaded = true

      cmd = UI::Command.new(EXTENSION.name) { Dialog.toggle }
      cmd.set_validation_proc { Dialog.command_status }

      UI.menu("Plugins").add_item(cmd)
    end
  end
end
