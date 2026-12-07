# 2026-12-07T10:31:45.612022400
import vitis

client = vitis.create_client()
client.set_workspace(path="Projet_AHD")

comp = client.create_hls_component(name = "convolution",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="convolution")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="CO_SIMULATION")

comp.run(operation="PACKAGE")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

