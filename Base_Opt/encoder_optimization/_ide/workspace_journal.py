# 2026-07-31T12:45:52.572299400
import vitis

client = vitis.create_client()
client.set_workspace(path="encoder_optimization")

comp = client.create_hls_component(name = "hls_component",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="hls_component")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

status = client.export_projects(components = ["hls_component"], system_projects = [], include_build_dir = False, dest = "C:\Users\USER-PC\Downloads\Base_Opt\Base_Opt\encoder_optimization\archive.zip")

vitis.dispose()

