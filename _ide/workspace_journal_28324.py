# 2026-12-27T18:21:09.259466400
import vitis

client = vitis.create_client()
client.set_workspace(path="lab2_AHD")

comp = client.get_component(name="cnn")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

vitis.dispose()

vitis.dispose()

