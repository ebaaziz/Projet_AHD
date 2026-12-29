# 2026-12-25T12:17:06.904133500
import vitis

client = vitis.create_client()
client.set_workspace(path="lab2_AHD")

comp = client.get_component(name="cnn")
comp.run(operation="C_SIMULATION")

comp = client.get_component(name="convolution")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp = client.get_component(name="cnn")
comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp = client.get_component(name="convolution")
comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

vitis.dispose()

