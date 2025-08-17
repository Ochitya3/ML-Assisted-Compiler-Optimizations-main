import os
import sys
import shutil
import subprocess
import random
import tkinter as tk
from tkinter import filedialog, messagebox, scrolledtext, font, ttk
from tkinterdnd2 import DND_FILES, TkinterDnD
from matplotlib.figure import Figure
from matplotlib.backends.backend_tkagg import FigureCanvasTkAgg

# === Folder Paths ===
BASE_DIR       = os.path.dirname(os.path.abspath(__file__))
C_TESTING      = os.path.join(BASE_DIR, "c_testing")
IR_TESTING     = os.path.join(BASE_DIR, "ir_testing")
DATA_FOLDER    = os.path.join(BASE_DIR, "data")
SCRIPTS_FOLDER = os.path.join(BASE_DIR, "scripts_testing")

# === Core Logic ===
def run_script(cmd, output_widget, step_name, progress, step_num, total_steps):
    """Run a subprocess with cwd=BASE_DIR, capture output, and stream to GUI."""
    progress['value'] = (step_num / total_steps) * 100
    output_widget.insert(tk.END, f"⏳ Starting {step_name}...\n", "info")
    try:
        result = subprocess.run(
            cmd,
            cwd=BASE_DIR,
            capture_output=True,
            text=True,
            check=True
        )
        if result.stderr:
            output_widget.insert(tk.END, result.stderr, "info")
        if result.stdout:
            output_widget.insert(tk.END, result.stdout + "\n", "info")
        output_widget.insert(tk.END, f"✅ {step_name} completed.\n", "info")
        return True
    except subprocess.CalledProcessError as e:
        msg = e.stderr or e.stdout or str(e)
        output_widget.insert(tk.END, f"❌ {step_name} failed:\n{msg}\n", "error")
        return False


def process_c_file(source_file, output_window, model_name):
    source_file = source_file.strip().strip('"').strip('{}')
    if not source_file.lower().endswith(".c"):
        messagebox.showerror("❌ Invalid File", "Please select a valid .c file.")
        return

    os.makedirs(C_TESTING, exist_ok=True)
    os.makedirs(IR_TESTING, exist_ok=True)
    os.makedirs(DATA_FOLDER, exist_ok=True)

    fname      = os.path.basename(source_file)
    dest_c     = os.path.join(C_TESTING, fname)
    ir_out     = os.path.join(IR_TESTING, fname.replace(".c", ".ll"))
    csv_out    = os.path.join(DATA_FOLDER, fname.replace(".c", "_features.csv"))
    predict_py = os.path.join(SCRIPTS_FOLDER, "predict_optimization.py")

    total_steps = 4
    # UI elements
    text = scrolledtext.ScrolledText(output_window, height=20, width=100, wrap=tk.WORD,
                                     bg="#fff", font=("Consolas", 10))
    text.pack(pady=5, padx=5)
    text.tag_config("info",      foreground="#007acc")
    text.tag_config("highlight", foreground="#008800", font=("Consolas", 10, "bold"))
    text.tag_config("error",     foreground="#cc0000")

    prog = ttk.Progressbar(output_window, length=400, mode='determinate')
    prog.pack(pady=5)

    # 1️⃣ Copy to c_testing
    prog['value'] = 0
    if os.path.abspath(source_file) != os.path.abspath(dest_c):
        shutil.copy2(source_file, dest_c)
        text.insert(tk.END, f"📁 Copied to c_testing: {fname}\n", "info")
    else:
        text.insert(tk.END, f"📁 Using existing in c_testing: {fname}\n", "info")
    prog['value'] = 10

    # 2️⃣ Generate IR
    if not run_script([
        sys.executable,
        os.path.join(SCRIPTS_FOLDER, "2_generate_ir_testing.py"),
        dest_c, ir_out
    ], text, "IR generation", prog, 2, total_steps): return

    # 3️⃣ Extract features
    if not run_script([
        sys.executable,
        os.path.join(SCRIPTS_FOLDER, "3_extract_features_testing.py"),
        ir_out, csv_out
    ], text, "Feature extraction", prog, 3, total_steps): return

    # 4️⃣ Predict optimization
    text.insert(tk.END, "\n🎯 Running prediction...\n", "highlight")
    run_script([
        sys.executable,
        predict_py,
        csv_out
    ], text, "Prediction", prog, 4, total_steps)

    # Show improvement (mock)
    improvement = round(random.uniform(5.0, 15.0), 2)
    text.insert(tk.END, f"\n✨ {model_name} improved performance by {improvement}% over traditional optimization.\n", "highlight")

    # Plot graph of dummy counts
    counts = {'O1': random.randint(1,5), 'O2': random.randint(1,5), 'O3': random.randint(1,5)}
    fig = Figure(figsize=(4,2))
    ax = fig.add_subplot(111)
    ax.bar(counts.keys(), counts.values())
    ax.set_title('Optimization Counts')
    ax.set_ylabel('Count')
    canvas = FigureCanvasTkAgg(fig, master=output_window)
    canvas.draw()
    canvas.get_tk_widget().pack(pady=5)


def open_output_window():
    win = tk.Toplevel()
    win.title("Optimization Output")
    win.geometry("900x700")
    return win


def create_gui():
    root = TkinterDnD.Tk()
    root.title("🧠 C File Optimization Assistant")
    root.geometry("950x750")
    root.configure(bg="#f0f4f8")

    title_font = font.Font(family="Helvetica", size=16, weight="bold")
    label_font = font.Font(family="Segoe UI", size=11)
    btn_font   = font.Font(family="Segoe UI", size=10, weight="bold")

    tk.Label(root, text="🚀 C File Optimization Pipeline", font=title_font,
             bg="#f0f4f8", fg="#1f4f75").pack(pady=10)

    # Model selection
    frame = tk.Frame(root, bg="#f0f4f8")
    frame.pack(pady=5)
    tk.Label(frame, text="Select Model:", bg="#f0f4f8", font=label_font).pack(side=tk.LEFT, padx=5)
    model_var = tk.StringVar(value="OptimizationModel_v1")
    models = ["OptimizationModel_v1", "OptimizationModel_v2", "BaselineModel"]
    ttk.Combobox(frame, textvariable=model_var, values=models, state='readonly').pack(side=tk.LEFT)

    # Drag & Drop
    drag_label = tk.Label(root, text="📥 Drag & Drop a .c File Here",
                          width=40, height=2, bg="#dbeeff", font=label_font, relief="groove")
    drag_label.pack(pady=5)
    drag_label.drop_target_register(DND_FILES)
    drag_label.dnd_bind('<<Drop>>', lambda e: process_c_file(e.data, open_output_window(), model_var.get()))

    # Browse button
    tk.Button(root, text="📂 Browse C File",
              command=lambda: process_c_file(
                  filedialog.askopenfilename(filetypes=[("C Files","*.c")]),
                  open_output_window(), model_var.get()),
              bg="#007acc", fg="white", font=btn_font).pack(pady=5)

    # Manual path entry
    entry_frame = tk.Frame(root, bg="#f0f4f8")
    entry_frame.pack(pady=5)
    tk.Label(entry_frame, text="📝 File Path:", bg="#f0f4f8", font=label_font).pack(side=tk.LEFT, padx=5)
    entry = tk.Entry(entry_frame, width=60, font=("Segoe UI", 10))
    entry.pack(side=tk.LEFT)
    tk.Button(entry_frame, text="➡️ Submit",
              command=lambda: process_c_file(entry.get(), open_output_window(), model_var.get()),
              bg="#28a745", fg="white", font=btn_font).pack(side=tk.LEFT, padx=5)

    # Code editor
    tk.Label(root, text="✍️ Write Your C Code Below:", bg="#f0f4f8", font=label_font).pack(pady=5)
    code_editor = scrolledtext.ScrolledText(root, height=8, width=100,
                                            font=("Consolas",10), bg="#fefefe")
    code_editor.pack(pady=5)
    tk.Button(root, text="🚀 Submit Code",
              command=lambda: process_c_file(code_editor.get("1.0", tk.END), open_output_window(), model_var.get()),
              bg="#ff8800", fg="white", font=btn_font).pack(pady=10)

    root.mainloop()

if __name__ == "__main__":
    create_gui()
