from PIL import Image
import os

def eps_to_png(eps_input_path, png_output_path, width=300):
    """将EPS转换为PNG（简单稳定）"""
    try:
        # 打开EPS文件（需要系统安装Ghostscript，Windows/Mac自动兼容）
        with Image.open(eps_input_path) as img:
            # 按宽度等比缩放
            ratio = width / img.width
            height = int(img.height * ratio)
            img = img.resize((width, height), Image.Resampling.LANCZOS)
            # 保存为PNG
            img.save(png_output_path, "PNG")
        print(f"转换成功：{eps_input_path} → {png_output_path}")
    except Exception as e:
        print(f"转换失败：{e}")

if __name__ == "__main__":
    # 配置路径（请根据你的实际路径修改）
    EPS_INPUT = "assets/eps/draw_eps.eps"  # 你的本地EPS路径
    PNG_OUTPUT = "assets/png/draw_eps.png"  # 输出PNG路径

    # 创建输出目录（如果不存在）
    os.makedirs(os.path.dirname(PNG_OUTPUT), exist_ok=True)

    # 执行转换
    eps_to_png(EPS_INPUT, PNG_OUTPUT, width=300)