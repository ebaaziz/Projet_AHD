# 2026-12-14T08:18:34.449846900
import vitis

client = vitis.create_client()
client.set_workspace(path="lab2_AHD")

comp = client.create_hls_component(name = "cnn",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="cnn")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

vitis.dispose()

