import AtNodeController from "./at_node_controller"
import AtInspectorController from "./at_inspector_controller"

export function registerActiveTranslate(application) {
  application.register("at-node", AtNodeController)
  application.register("at-inspector", AtInspectorController)
}
